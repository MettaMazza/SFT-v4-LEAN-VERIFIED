import SFT.Host.Utf8Read
import Lean
import SFT.Applications.Protein.Score
import SFT.Applications.Protein.Witness
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar)
private def get (x : Except String α) : IO α := match x with
 | .ok x => pure x
 | .error e => throw (IO.userError e)
def main (args : List String) : IO UInt32 := do
 let root := (args.drop 0).head?.getD "reference/applications/protein-lattice-c82cca4"
 let output := (args.drop 1).head?.getD "applications/fold_protein/recreated.pdb"
 let phi := mapArray Witness.states fun s => radians (Scalar.ofInt (Int.ofNat (s/24)*15-180))
 let psi := mapArray Witness.states fun s => radians (Scalar.ofInt (Int.ofNat (s%24)*15-180))
 let atoms ← get (buildBackboneCoordinates (SFT.Host.Text.chars Witness.sequence).toArray (Array.replicate 76 'C') phi psi)
 let text := pdbText atoms
 IO.FS.writeFile output text
 let expected ← SFT.Host.Utf8Read.readFile (root++"/verify/1ubq_test_24_lattice.pdb")
 if text != expected then throw (IO.userError "native PDB bytes differ from source receipt")
 let p ← get (parseCA text)
 let q ← get (parseCA (← SFT.Host.Utf8Read.readFile (root++"/verify/1ubq.pdb")))
 if p.size != 76 || q.size != 76 then throw (IO.userError "expected 76 CA atoms")
 let tm := (computeTM p q)
 let drmsd := (caDRMSD p q)
 SFT.Applications.Discovery.Display.line s!"residues={p.size} atoms={atoms.size} states=576"
 SFT.Applications.Discovery.Display.line ("tm_score="++SFT.Applications.Discovery.FloatText.reprBits tm.bits)
 SFT.Applications.Discovery.Display.line ("ca_drmsd_angstrom="++SFT.Applications.Discovery.FloatText.reprBits drmsd.bits)
 if (tm-0.9891211351471241).abs > 1e-12 then throw (IO.userError "TM differs from receipt tolerance")
 if (drmsd-0.2608575407959516).abs > 1e-12 then throw (IO.userError "dRMSD differs from receipt tolerance")
 SFT.Applications.Discovery.Display.line "PROTEIN_NATIVE_RECREATION PASS"
 return 0
