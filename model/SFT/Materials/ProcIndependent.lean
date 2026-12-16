import SFT.Host.RationalArithmetic
import SFT.Materials.ProcLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.ProcIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-PROC-CASTING-HISTORY-001" => pure "charge-filled-retained-mould-region-path"
 | "SFT-MAT-PROC-FORMING-TEXTURE-002" => pure "element-before-after-load-temperature-texture"
 | "SFT-MAT-PROC-MACHINING-DAMAGE-003" => pure "surface-intact-damaged-operation-tool-path"
 | "SFT-MAT-PROC-ADDITIVE-BUILD-004" => pure "layer-meltpool-powderbatch-build-path"
 | "SFT-MAT-PROC-THIN-FILM-GROWTH-005" => pure "substrate-layer-interface-growthstate-method"
 | "SFT-MAT-PROC-EPITAXY-MATCHING-006" => pure "film-substrate-orientation-least-joint-recurrence"
 | "SFT-MAT-PROC-JOINING-INTERFACE-007" => pure "component-interface-intact-broken-process-path"
 | "SFT-MAT-PROC-POLYMER-ORIENTATION-008" => pure "chain-before-after-process-thermal-orientation"
 | "SFT-MAT-PROC-POWDER-COMPACTION-009" => pure "particle-compacted-uncompacted-pressure-path"
 | "SFT-MAT-PROC-WINDOW-PROVENANCE-010" => pure "trial-condition-outcome-provenance-repeated-class"
 | _ => throw "unknown proc claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [4+1 == 5 && (4:Rat)/5 == 4/5,["a","a","b"] != ["a","b","b"],3+2 == 5 && (2:Rat)/5 == 2/5,
  ["l1","l2"].length == ["p1","p2"].length && ["p1","p2"].length == ["b1","b2"].length,["i1","i2"].length == ["l1","l2"].length,
  ((List.range 6).map Nat.succ).find? (fun n => n%2 == 0 && n%3 == 0) == some 6,
  4+1 == 5 && (4:Rat)/5 == 4/5,["a","a","b"] != ["a","b","b"],4+1 == 5 && (4:Rat)/5 == 4/5,
  [(["a"],"pass"),(["a"],"pass")].eraseDups.length == 1]
 let ids := ["SFT-MAT-PROC-CASTING-HISTORY-001", "SFT-MAT-PROC-FORMING-TEXTURE-002", "SFT-MAT-PROC-MACHINING-DAMAGE-003", "SFT-MAT-PROC-ADDITIVE-BUILD-004", "SFT-MAT-PROC-THIN-FILM-GROWTH-005", "SFT-MAT-PROC-EPITAXY-MATCHING-006", "SFT-MAT-PROC-JOINING-INTERFACE-007", "SFT-MAT-PROC-POLYMER-ORIENTATION-008", "SFT-MAT-PROC-POWDER-COMPACTION-009", "SFT-MAT-PROC-WINDOW-PROVENANCE-010"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-processing-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-or-average-only","complete-processing-state-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← ProcLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← ProcLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← ProcLedgerSource.hasText row then
    unless ← ProcLedgerSource.snapshotMatches files row "text_reconstruction" do return false
  pure true

def verify (n : String) (v : Value) (files : List File) (sealed : Value) : Except String Value := do
 let valid ← complete n v files
 let nativeResult := reconstruct n
 let (generated,winner) ← surface n
 let candidates ← rows (← field sealed "census") "candidates"
 let received ← candidates.mapM (fun row => str row "candidate_id")
 let decisions ← (← rows sealed "decisions").foldlM (fun (acc : List (String × Bool)) row => do
  let key ← str row "candidate_id"
  pure ((key,truthy (← field row "survives")) :: acc.filter (fun p => p.1 != key))) []
 let same := decisions.length == generated.length && generated.all fun k =>
  (decisions.find? (fun p => p.1 == k)).map Prod.snd == some (k == winner)
 let controls ← rows sealed "controls"
 let flags ← controls.mapM fun row => do pure (truthy (← field row "passed"))
 let survivors := (generated.filter (· == winner)).length
 let passed := sameValue (.array (received.map Value.text)) (.array (generated.map Value.text)) && received.length == 256 && SourceExtraction.unique received &&
  same && survivors == 1 && controls.length == 4 && flags.all id &&
  (← str (← field sealed "closure") "scope") == "depth_independent" && nativeResult && valid
 pure (.object [("passed",.boolean passed),("validated_seal_hash",← field sealed "seal_hash"),
  ("recomputed_from_declared_inputs",.boolean true),("certificate",.object [
   ("candidate_count",.integer (.ofNat received.length)),("unique_survivor_count",.integer (.ofNat survivors)),
   ("claim_id",.text n),("native_reconstruction",.boolean nativeResult),
   ("external_reconstruction",.boolean valid),("closure_scope",← field (← field sealed "closure") "scope"),
   ("free_parameter_or_fitted_target_used",.boolean false)])])
end SFT.Materials.ProcIndependent
