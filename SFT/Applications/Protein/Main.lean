import Lean
import SFT.Applications.Protein.Score
import SFT.Applications.Protein.Witness
open SFT.Applications.Protein
private def get (x : Except String α) : IO α := match x with
 | .ok x => pure x
 | .error e => throw (IO.userError e)
def main (args : List String) : IO UInt32 := do
 let root := args[0]?.getD "reference/applications/protein-lattice-c82cca4"
 let output := args[1]?.getD "applications/fold_protein/recreated.pdb"
 let phi := Witness.states.map fun s => radians ((Int.ofNat (s/24)*15-180).toFloat)
 let psi := Witness.states.map fun s => radians ((Int.ofNat (s%24)*15-180).toFloat)
 let atoms ← get (buildBackboneCoordinates Witness.sequence.toList.toArray (Array.replicate 76 'C') phi psi)
 let text := pdbText atoms
 IO.FS.writeFile output text
 let expected ← IO.FS.readFile (root++"/verify/1ubq_test_24_lattice.pdb")
 if text != expected then throw (IO.userError "native PDB bytes differ from source receipt")
 let p ← get (parseCA text)
 let q ← get (parseCA (← IO.FS.readFile (root++"/verify/1ubq.pdb")))
 if p.size != 76 || q.size != 76 then throw (IO.userError "expected 76 CA atoms")
 let tm := computeTM p q
 let drmsd := caDRMSD p q
 IO.println s!"residues={p.size} atoms={atoms.size} states=576"
 IO.println ("tm_score="++SFT.Applications.Discovery.FloatText.repr tm)
 IO.println ("ca_drmsd_angstrom="++SFT.Applications.Discovery.FloatText.repr drmsd)
 if (tm-0.9891211351471241).abs > 1e-12 then throw (IO.userError "TM differs from receipt tolerance")
 if (drmsd-0.2608575407959516).abs > 1e-12 then throw (IO.userError "dRMSD differs from receipt tolerance")
 IO.println "PROTEIN_NATIVE_RECREATION PASS"
 return 0
