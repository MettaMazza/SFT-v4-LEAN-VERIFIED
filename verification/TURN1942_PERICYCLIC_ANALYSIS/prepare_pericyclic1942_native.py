from pathlib import Path
import ast
w=Path('work');s=(w/'PericyclicSourceChecks1941.lean').read_text();s=s[:s.index('def replace')].replace('import SFT.Chemistry.PericyclicSource','import SFT.Chemistry.PericyclicAnalysis').replace('open SFT.Chemistry PericyclicSource','open SFT.Chemistry PericyclicAnalysis')
s+='''def cell (j : Lean.Json) : Except String Cell := do
 let image ← field j "image"
 let image ← match image with
  | .null => pure none
  | _ => image.getStr? >>= fun s => pure (some s)
 return ⟨← text j "text",image⟩
def resultValue (result : Except String (CJ × List (String × Bool))) : CJ := match result with
 | .error e => .object [("error",.text e)]
 | .ok result => .object [("summary",result.1),("checks",.array (result.2.map fun p => .array [.text p.1,.boolean p.2]))]
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/pericyclic1942_analysis_input.json"
 let j ← IO.ofExcept (Lean.Json.parse raw)
 let cv (key : String) := IO.ofExcept (field j key >>= convert (raw.utf8ByteSize+1))
 let files ← (← IO.ofExcept (items j "files")).mapM fun row => do
  let path ← IO.ofExcept (text row "path")
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_pericyclic1942" / path)
  return ({ path := path, present := true, bytes := bytes.size, hash := SFT.Host.Text.append "sha256:" (SFT.Host.SHA256Streaming.digest bytes) } : AdditionAnalysis.FileReceipt)
 let table ← IO.ofExcept (field j "table_rows")
 let table ← IO.ofExcept (match table with
  | .null => pure none
  | _ => do
   let rows ← table.getArr?
   let cells ← rows.toList.mapM fun row => do return (← row.getArr?).toList
   return some (← cells.mapM fun row => row.mapM cell))
 let strings (key : String) := IO.ofExcept (do return (← items j key).mapM Lean.Json.getStr?)
 let article ← (strings "article_pages") >>= IO.ofExcept
 let supplement ← (strings "supplement_pages") >>= IO.ofExcept
 let input : Input := {
  source := ⟨files,← cv "preseal",← cv "analysis"⟩
  inventory := ← cv "inventory"
  tableRows := table
  articlePages := article
  supplementPages := supplement
  pericyclicDefinition := ← cv "pericyclic_definition"
  cycloadditionDefinition := ← cv "cycloaddition_definition"
  analysisHash := ← IO.ofExcept (text j "analysis_hash")
  inventoryHash := ← IO.ofExcept (text j "inventory_hash") }
 let sourceCheck := PericyclicSource.authority input.source
 match sourceCheck with
 | .error e => throw (IO.userError e)
 | .ok _ => pure ()
 let rows ← IO.ofExcept (JointCorrelationTargets.field input.source.analysisDocument "primary_table_rows_in_source_order" >>= ConformerAnalysis.array)
 IO.println (SFT.Host.Canonical.render (.object [
  ("original",resultValue (exactAnalysis input)),
  ("omitted_row",resultValue (exactAnalysis input (some (rows.take (rows.length-1)))))]))
'''
(w/'PericyclicAnalysis1942.lean').write_text(s)
s=(w/'prepare_rearrangement1504_validation_native.py').read_text().replace('rearrangement1504_validation','pericyclic1942_analysis').replace('RearrangementValidation1504','PericyclicAnalysis1942').replace("visit('SFT.Chemistry.RearrangementValidation')","visit('SFT.Chemistry.PericyclicAnalysis')")
needle="'rearrangement1504_program_native_build.json']";assert needle in s;s=s.replace(needle,"'rearrangement1504_program_native_build.json', 'rearrangement1504_validation_native_build.json']")
(w/'build_pericyclic1942_native.py').write_text(s)
