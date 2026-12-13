import SFT.Applications.Protein.Score
import SFT.Applications.Protein.Witness
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar)
private def check (label : String) (ok : Bool) : IO Unit := do
 if !ok then throw (IO.userError label)
 SFT.Applications.Discovery.Display.line ("PASS "++label)
private def near (a b : Scalar) : Bool := (a-b).abs < 1e-12
private def same (a b : Vec) : Bool := near a.x b.x && near a.y b.y && near a.z b.z
set_option backward.match.sparseCases false in
def main : IO Unit := do
 check "zero normalization" (same (Vec.normalize {}) {})
 check "cross product orientation" (same (Vec.cross ⟨1,0,0⟩ ⟨0,1,0⟩) ⟨0,0,1⟩)
 let p := placeNextAtom ⟨0,0,0⟩ ⟨1,0,0⟩ ⟨1,1,0⟩ 1 (radians 90) 0
 check "NeRF planar placement" (same p ⟨0,1,0⟩)
 check "degenerate dihedral" (near (computeDihedral {} {} {} {}) 0)
 check "entire576-state ordering and range" ((List.range 576).all fun s =>
  decide (s/24<24 && s%24<24 && s/24*24+s%24=s))
 check "76 receipt states in lattice" (Witness.states.size==76 && Witness.states.toList.all (· < 576))
 let a := buildBackboneCoordinates #['A'] #[] #[] #[]
 check "unused first-residue angle inputs" (match a with | .ok atoms => atoms.size==3 | _ => false)
 check "empty sequence source error" (match buildBackboneCoordinates #[] #[] #[] #[] with | .error _ => true | _ => false)
 check "missing accessed angle source error" (match buildBackboneCoordinates #['A','A'] #[] #[] #[] with | .error _ => true | _ => false)
 check "decimal rounding and fallback residue" (residueName 'X'=="ALA" && SFT.Applications.Discovery.FloatText.fixedBits (-0.0001 : Scalar).bits 3=="-0.000")
 let p : Array Vec := #[⟨1,0,0⟩,⟨0,2,0⟩,⟨0,0,3⟩,⟨-1,-2,-3⟩]
 let q := mapArray p fun v => Vec.mk (-v.y+10) (v.x-5) (v.z+7)
 check "rigid rotation/translation TM" (near ((computeTM p q)) 1)
 check "rigid rotation/translation dRMSD" (near ((caDRMSD p q)) 0)
 let c := covariance p p
 let (u,s,vt) := svd c
 let us := mapArray u fun row => mapArray (List.range 3).toArray fun j => row[j]!*s[j]!
 let reconstructed := multiply us vt
 check "SVD covariance reconstruction" ((List.range 3).all fun i => (List.range 3).all fun j => ((entry reconstructed i j-entry c i j)).abs < 1e-10)
 check "Kabsch proper rotation" (near ((determinant (kabsch p p))) 1)
