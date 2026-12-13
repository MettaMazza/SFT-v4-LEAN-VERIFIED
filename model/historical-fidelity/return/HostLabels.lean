import Lean.Data.Json
import SFT.Consciousness.CrossHostLabels
open Lean SFT.Consciousness.CrossHostLabels

private def evidence (j : Json) : Except String Evidence := do
 let usable : Nat ← (← j.getObjVal? "usable_snapshot_count").getNat?
 let present : Nat ← (← j.getObjVal? "present_feature_count").getNat?
 let complete : Bool ← (← j.getObjVal? "complete_registered_feature_set").getBool?
 let role ← j.getObjVal? "adverse_or_boundary_role"
 let missing ← j.getObjVal? "missing_registered_features"
 let adverse ← match role with
  | .null => pure false
  | .str s => pure (!s.isEmpty)
  | _ => throw "unexpected boundary role"
 return ⟨usable,present,complete,adverse,(match missing with | .arr _ => true | _ => false)⟩

private def check (j : Json) : Except String (List String) := do
 let ts ← (← j.getObjVal? "targets").getArr?
 ts.toList.mapM fun t => do
  let rows ← (← (← t.getObjVal? "source_evidence").getArr?).toList.mapM evidence
  let minimum : Nat ← (← (← t.getObjVal? "evaluation").getObjVal? "minimum_complete_source_count").getNat?
  let expected : String ← (← t.getObjVal? "expected_label").getStr?
  let actual : String ← (← t.getObjVal? "observed_label").getStr?
  let id : String ← (← t.getObjVal? "claim_id").getStr?
  unless observed rows minimum expected == actual do throw id
  return id ++ " " ++ observed rows minimum "substituted"

def main (args : List String) : IO Unit := do
 let text ← IO.FS.readFile (args.headD "")
 match Json.parse text >>= check with
 | .ok lines => lines.forM IO.println
 | .error e => throw (IO.userError e)
