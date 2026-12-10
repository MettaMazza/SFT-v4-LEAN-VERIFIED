import Lean
open Lean

namespace ParentValidator

def field := Json.getObjValD

-- Domains and survivor come from the independent validator's declarations.
-- Build the Cartesian product in source order, independently of the census.
def candidates (domains : Json) : Except String (List String) := do
 let mut rows : List (List String) := [[]]
 for axis in ← domains.getArr? do
  let values ← (← axis.getArr?).mapM Json.getStr?
  rows := rows.flatMap fun row => values.toList.map fun value => row ++ [value]
 return rows.map (String.intercalate "__")

def validate (spec input : Json) : Except String Json := do
 let names ← candidates (field spec "DOMAINS")
 let survivor ← (field spec "SURVIVOR").getStr?
 let claim := field spec "CLAIM_ID"
 let census := field input "census"
 let received ← (← (field census "candidates").getArr?).mapM fun row =>
  (field row "candidate_id").getStr?
 let mut decisions : Std.TreeMap String Bool := {}
 for row in ← (field input "decisions").getArr? do
  decisions := decisions.insert (← (field row "candidate_id").getStr?) (← (field row "survives").getBool?)
 let closure := field input "closure"
 let controls ← (field input "controls").getArr?
 let kinds := ["false_premise","tampered_source","tampered_artifact","boundary"]
 let passed := field input "claim_id" == claim && received.toList == names &&
  field census "expected_cardinality" == toJson names.length &&
  names.length == 256 && names.eraseDups.length == 256 &&
  decisions.size == names.length && names.contains survivor &&
  names.all (fun name => decisions.get? name == some (name == survivor)) &&
  field closure "scope" == .str "depth_independent" &&
  field closure "minimality_passed" == .bool true &&
  field closure "named_shape_uniqueness_passed" == .bool true &&
  controls.all (fun row => field row "passed" == .bool true &&
    kinds.any (fun kind => field row "kind" == .str kind)) &&
  kinds.all (fun kind => controls.any (fun row => field row "kind" == .str kind))
 let certificate := Json.mkObj [("claim_id",claim),("candidate_count",toJson names.length),
   ("survivor",if passed then Json.str survivor else Json.null)]
 return Json.mkObj [("validated_seal_hash",field input "seal_hash"),
   ("recomputed_from_declared_inputs",.bool true),("passed",.bool passed),("certificate",certificate)]

end ParentValidator

def main (args : List String) : IO Unit := do
 let request ← IO.ofExcept (Json.parse (← IO.FS.readFile args.head!))
 let cases ← IO.ofExcept ((request.getObjValD "cases").getArr?)
 for input in cases do
  let result ← IO.ofExcept (ParentValidator.validate (request.getObjValD "spec") input)
  IO.println result.compress
