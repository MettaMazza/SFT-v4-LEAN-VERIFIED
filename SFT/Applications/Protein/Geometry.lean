import Lean
import SFT.Applications.Discovery.FloatText
namespace SFT.Applications.Protein
structure Vec where
 x : Float := 0
 y : Float := 0
 z : Float := 0
 deriving Inhabited, Repr
namespace Vec
def add (a b : Vec) : Vec := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sub (a b : Vec) : Vec := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def scale (s : Float) (a : Vec) : Vec := ⟨s*a.x,s*a.y,s*a.z⟩
def dot (a b : Vec) : Float := (a.x*b.x+a.y*b.y)+a.z*b.z
def norm (a : Vec) : Float := (dot a a).sqrt
def cross (a b : Vec) : Vec := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def normalize (v : Vec) : Vec := let l := norm v; if l == 0 then {} else ⟨v.x/l,v.y/l,v.z/l⟩
def distance (a b : Vec) : Float := norm (sub a b)
def get (v : Vec) (i : Nat) : Float := if i=0 then v.x else if i=1 then v.y else v.z
end Vec
def pi : Float := 3.141592653589793
-- CPython math.radians multiplies by the precomputed pi/180 constant.
def radians (x : Float) : Float := x*(pi/180)
def degrees (x : Float) : Float := x*(180/pi)
def placeNextAtom (p1 p2 p3 : Vec) (bondLength bondAngle dihedral : Float) : Vec :=
 let u1 := Vec.normalize (p3.sub p2)
 let u2 := Vec.normalize (p2.sub p1)
 let un := Vec.normalize (u2.cross u1)
 let yAxis := Vec.normalize (un.cross u1)
 let dx := -bondAngle.cos
 let dy := bondAngle.sin*dihedral.cos
 let dz := bondAngle.sin*dihedral.sin
 let global := (u1.scale dx).add (yAxis.scale dy) |>.add (un.scale dz)
 p3.add (global.scale bondLength)
structure Atom where
 name : String
 resnum : Nat
 resname : Char
 coord : Vec
 deriving Inhabited, Repr

def buildBackboneCoordinates (sequence : Array Char) (_secondary : Array Char) (phi psi : Array Float) : Except String (Array Atom) := do
 if sequence.isEmpty then throw "string index out of range"
 let ca : Vec := ⟨1.46,0,0⟩
 let c : Vec := ⟨ca.x+1.52*(pi-radians 111).cos,ca.y+1.52*(pi-radians 111).sin,0⟩
 let mut atoms : Array Atom := #[⟨"N",1,sequence[0]!,{}⟩,⟨"CA",1,sequence[0]!,ca⟩,⟨"C",1,sequence[0]!,c⟩]
 for i in [1:sequence.size] do
  if i ≥ phi.size || i-1 ≥ psi.size then throw "list index out of range"
  let p1 := atoms[atoms.size-3]!.coord
  let p2 := atoms[atoms.size-2]!.coord
  let p3 := atoms[atoms.size-1]!.coord
  let n := placeNextAtom p1 p2 p3 1.33 (radians 116) psi[i-1]!
  let ca := placeNextAtom p2 p3 n 1.46 (radians 121) (radians 180)
  let c := placeNextAtom p3 n ca 1.52 (radians 111) phi[i]!
  atoms := atoms ++ #[⟨"N",i+1,sequence[i]!,n⟩,⟨"CA",i+1,sequence[i]!,ca⟩,⟨"C",i+1,sequence[i]!,c⟩]
 return atoms

def residueName (c : Char) : String := match c with
 | 'A' => "ALA" | 'R' => "ARG" | 'N' => "ASN" | 'D' => "ASP" | 'C' => "CYS"
 | 'Q' => "GLN" | 'E' => "GLU" | 'G' => "GLY" | 'H' => "HIS" | 'I' => "ILE"
 | 'L' => "LEU" | 'K' => "LYS" | 'M' => "MET" | 'F' => "PHE" | 'P' => "PRO"
 | 'S' => "SER" | 'T' => "THR" | 'W' => "TRP" | 'Y' => "TYR" | 'V' => "VAL"
 | _ => "ALA"
def padLeft (width : Nat) (s : String) : String := String.ofList (List.replicate (width-s.length) ' ') ++ s
def padRight (width : Nat) (s : String) : String := s ++ String.ofList (List.replicate (width-s.length) ' ')
def pdbText (atoms : Array Atom) : String := Id.run do
 let mut s := "HEADER    SFT PREDICTED STRUCTURE\n"
 for i in [:atoms.size] do
  let a := atoms[i]!
  s := s ++ "ATOM  " ++ padLeft 5 (toString (i+1)) ++ "  " ++ padRight 4 a.name ++ residueName a.resname ++ " A" ++ padLeft 4 (toString a.resnum) ++ "    "
   ++ padLeft 8 (Discovery.FloatText.fixed a.coord.x 3) ++ padLeft 8 (Discovery.FloatText.fixed a.coord.y 3) ++ padLeft 8 (Discovery.FloatText.fixed a.coord.z 3)
   ++ "  1.00  0.00           " ++ String.ofList (a.name.toList.take 1) ++ "\n"
 return s ++ "END\n"
def slice (s : String) (lo hi : Nat) : String := String.ofList (s.toList.drop lo |>.take (hi-lo))
def readFloat (s : String) : Except String Float := do
 let j ← Lean.Json.parse s
 let n ← j.getNum?
 return n.toFloat
def parseCA (content : String) : Except String (Array Vec) := do
 let mut out := #[]
 for line in content.splitOn "\n" do
  if line.startsWith "ATOM" && (slice line 12 16).trimAscii.toString == "CA" then
   let x ← readFloat (slice line 30 38).trimAscii.toString
   let y ← readFloat (slice line 38 46).trimAscii.toString
   let z ← readFloat (slice line 46 54).trimAscii.toString
   out := out.push ⟨x,y,z⟩
 return out

def computeDihedral (p1 p2 p3 p4 : Vec) : Float :=
 let b1 := p2.sub p1; let b2 := p3.sub p2; let b3 := p4.sub p3
 let n1 := b1.cross b2; let n2 := b2.cross b3
 if n1.norm == 0 || n2.norm == 0 then 0 else
 let n1 := n1.normalize; let n2 := n2.normalize
 degrees (Float.atan2 ((n1.cross n2).dot b2.normalize) (n1.dot n2))
end SFT.Applications.Protein
