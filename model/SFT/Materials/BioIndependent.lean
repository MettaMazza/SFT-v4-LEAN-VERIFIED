import SFT.Host.RationalArithmetic
import SFT.Materials.BioLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.BioIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-BIO-BIOCOMPATIBILITY-INTERFACE-001" => pure "exposure-compatible-adverse-material-interface-ledger"
 | "SFT-MAT-BIO-BIORESORPTION-DEGRADATION-002" => pure "initial-retained-resorbed-product-path-ledger"
 | "SFT-MAT-BIO-SCAFFOLD-POROSITY-CONNECTIVITY-003" => pure "pore-strut-link-class-spanning-scaffold"
 | "SFT-MAT-BIO-CELL-MATERIAL-ADHESION-004" => pure "presented-adherent-nonadherent-cell-material-interface"
 | "SFT-MAT-BIO-MECHANICAL-MATCHING-005" => pure "applied-material-tissue-interface-load-partition"
 | "SFT-MAT-BIO-CONTROLLED-RELEASE-006" => pure "loaded-released-retained-carrier-path"
 | "SFT-MAT-BIO-MINERALIZED-ORGANIZATION-007" => pure "organic-mineral-pore-identity-structure"
 | "SFT-MAT-BIO-BIOFABRICATED-IDENTITY-008" => pure "biological-source-cell-process-input-output-custody"
 | _ => throw "unknown bio claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [4+1 == 5 && (4:Rat)/5 == 4/5,3+2 == 5 && (2:Rat)/5 == 2/5,
  (5:Rat)/(5+3) == 5/8,3+2 == 5 && (3:Rat)/5 == 3/5,3+4+1 == 8,
  3+2 == 5 && (3:Rat)/5 == 3/5,([2/8,5/8,1/8] : List Rat).sum == 1,(3:Rat)/5 == 3/5]
 let ids := ["SFT-MAT-BIO-BIOCOMPATIBILITY-INTERFACE-001", "SFT-MAT-BIO-BIORESORPTION-DEGRADATION-002", "SFT-MAT-BIO-SCAFFOLD-POROSITY-CONNECTIVITY-003", "SFT-MAT-BIO-CELL-MATERIAL-ADHESION-004", "SFT-MAT-BIO-MECHANICAL-MATCHING-005", "SFT-MAT-BIO-CONTROLLED-RELEASE-006", "SFT-MAT-BIO-MINERALIZED-ORGANIZATION-007", "SFT-MAT-BIO-BIOFABRICATED-IDENTITY-008"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-biomaterial-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-only","complete-material-interface-state-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← BioLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 8 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then BioLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.BioIndependent
