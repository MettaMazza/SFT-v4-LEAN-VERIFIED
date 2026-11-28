import SFT.Applications.Protein.Anneal
open SFT.Applications.Protein
def main (args : List String) : IO UInt32 := do
 if args.length < 2 then
  IO.println "Usage: python3 tools/predict_structure.py <sequence> [experimental.pdb] <output.pdb>"
  return 1
 let sequence := args[0]!.toUpper.toList.toArray
 let (atoms,output) ← if args.length == 3 then do
  let target := args[1]!; let output := args[2]!
  IO.println ("Projecting empirical data from "++target++" onto SFT rational constraints...")
  let (atoms,_) ← generateFromEmpirical sequence target (← systemGenerator)
  pure (atoms,output)
 else do
  let output := args[1]!
  IO.println s!"Predicting 3D structure for sequence ({sequence.size} residues):"
  let ss := predictSecondaryStructure sequence
  let atoms ← IO.ofExcept (optimizeTertiaryPacking sequence ss)
  pure (atoms,output)
 IO.FS.writeFile output (pdbText atoms)
 IO.println ("Saved predicted 3D structure to: "++output)
 return 0
