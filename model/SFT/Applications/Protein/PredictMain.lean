import SFT.Applications.Protein.Anneal
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open SFT.Applications.Protein
def main (args : List String) : IO UInt32 := do
 if args.length < 2 then
  SFT.Applications.Discovery.Display.line "Usage: python3 tools/predict_structure.py <sequence> [experimental.pdb] <output.pdb>"
  return 1
 let sequence := ((SFT.Host.Text.chars (args.headD "")).map (fun c => if 97 ≤ c.toNat && c.toNat ≤ 122 then Char.ofNat (c.toNat-32) else c)).toArray
 let (atoms,output) ← if args.length == 3 then do
  let target := ((args.drop 1).headD ""); let output := ((args.drop 2).headD "")
  SFT.Applications.Discovery.Display.line ("Projecting empirical data from "++target++" onto SFT rational constraints...")
  let (atoms,_) ← generateFromEmpirical sequence target (← systemGenerator)
  pure (atoms,output)
 else do
  let output := ((args.drop 1).headD "")
  SFT.Applications.Discovery.Display.line s!"Predicting 3D structure for sequence ({sequence.size} residues):"
  let ss := predictSecondaryStructure sequence
  let atoms ← IO.ofExcept (optimizeTertiaryPacking sequence ss)
  pure (atoms,output)
 IO.FS.writeFile output (pdbText atoms)
 SFT.Applications.Discovery.Display.line ("Saved predicted 3D structure to: "++output)
 return 0
