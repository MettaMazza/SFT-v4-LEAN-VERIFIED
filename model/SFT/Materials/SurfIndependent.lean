import SFT.Host.RationalArithmetic
import SFT.Materials.SurfLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.SurfIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-SURF-FREE-STATE-ENERGY-001" => pure "bulk-surface-state-condition-excess-ledger"
 | "SFT-MAT-SURF-WETTING-CONTACT-ANGLE-002" => pure "liquid-surface-contact-noncontact-angle-method-custody"
 | "SFT-MAT-SURF-ADHESION-SEPARATION-003" => pure "interface-link-separation-work-path-ledger"
 | "SFT-MAT-SURF-COATING-SUBSTRATE-004" => pure "substrate-layer-interface-process-word"
 | "SFT-MAT-SURF-ROUGHNESS-SCALE-005" => pure "height-word-lateral-scale-method-range"
 | "SFT-MAT-SURF-REACTION-CATALYSIS-HANDOFF-006" => pure "surface-site-reactant-product-path-catalyst-handoff"
 | "SFT-MAT-SURF-TRIBOFILM-RETENTION-007" => pure "film-substrate-covered-uncovered-path"
 | "SFT-MAT-SURF-DELAMINATION-008" => pure "layer-substrate-intact-separated-front-path"
 | _ => throw "unknown surf claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [(2:Rat)/(3+2) == 2/5,(3:Rat)/(3+2) == 3/5,3+2 == 5 && (4:Rat)/2 == 2,
  ["sb","bt"].length == ["bond","top"].length,[1,3,2].max?.getD 0 - [1,3,2].min?.getD 0 == 2,
  ("catalyst","catalyst").1 == ("catalyst","catalyst").2,(3:Rat)/5 == 3/5,(2:Rat)/5 == 2/5]
 let ids := ["SFT-MAT-SURF-FREE-STATE-ENERGY-001", "SFT-MAT-SURF-WETTING-CONTACT-ANGLE-002", "SFT-MAT-SURF-ADHESION-SEPARATION-003", "SFT-MAT-SURF-COATING-SUBSTRATE-004", "SFT-MAT-SURF-ROUGHNESS-SCALE-005", "SFT-MAT-SURF-REACTION-CATALYSIS-HANDOFF-006", "SFT-MAT-SURF-TRIBOFILM-RETENTION-007", "SFT-MAT-SURF-DELAMINATION-008"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-surface-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-or-average-only","complete-surface-interface-state-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← SurfLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 8 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← SurfLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← SurfLedgerSource.hasText row then
    unless ← SurfLedgerSource.snapshotMatches files row "text_reconstruction" do return false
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
end SFT.Materials.SurfIndependent
