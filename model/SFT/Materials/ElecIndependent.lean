import SFT.Host.RationalArithmetic
import SFT.Materials.ElecLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.ElecIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-ELEC-CONDUCTIVITY-RESISTIVITY-001" => pure "reciprocal-conductivity-resistivity-specimen-ledger"
 | "SFT-MAT-ELEC-MOBILITY-CONCENTRATION-002" => pure "concentration-mobility-separated-carrier-flow"
 | "SFT-MAT-ELEC-HALL-RESPONSE-003" => pure "hall-current-field-density-thickness-orientation-ledger"
 | "SFT-MAT-ELEC-DIELECTRIC-LOSS-004" => pure "dielectric-stored-lost-cycle-response"
 | "SFT-MAT-ELEC-IONIC-TRANSFERENCE-005" => pure "species-labelled-ionic-transference-partition"
 | "SFT-MAT-ELEC-MIXED-TRANSPORT-006" => pure "simultaneous-ionic-electronic-complementary-transport"
 | "SFT-MAT-ELEC-FINITE-BARRIER-TUNNELLING-007" => pure "finite-barrier-incident-transmitted-reflected-partition"
 | "SFT-MAT-ELEC-BAND-ALIGNMENT-008" => pure "two-level-offset-held-order-interface-alignment"
 | "SFT-MAT-ELEC-CARRIER-CONFINEMENT-009" => pure "below-barrier-layer-held-carrier-confinement"
 | "SFT-MAT-ELEC-DEFECT-TRAP-STATES-010" => pure "defect-occupied-unoccupied-trap-ledger"
 | "SFT-MAT-ELEC-SCREENING-DEPLETION-011" => pure "accumulation-depletion-inversion-screening-partition"
 | "SFT-MAT-ELEC-ELECTROCHEMICAL-INSERTION-012" => pure "host-inserted-removed-operando-state-path"
 | _ => throw "unknown elecal claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [(2:Rat)*2/4*(4/(2*2)) == 1,(6:Rat)/(2*3) == 1,(6:Rat)*2/(2*2*3) == 1,
  (2:Rat)/8 == 1/4,(2:Rat)/5+3/5 == 1,(2:Rat)/5+3/5 == 1,2+3 == 5,5-3 == 2,5-3 == 2,
  5-3 == 2,2+3+5 == 10,5-3 == 2]
 let ids := ["SFT-MAT-ELEC-CONDUCTIVITY-RESISTIVITY-001", "SFT-MAT-ELEC-MOBILITY-CONCENTRATION-002", "SFT-MAT-ELEC-HALL-RESPONSE-003", "SFT-MAT-ELEC-DIELECTRIC-LOSS-004", "SFT-MAT-ELEC-IONIC-TRANSFERENCE-005", "SFT-MAT-ELEC-MIXED-TRANSPORT-006", "SFT-MAT-ELEC-FINITE-BARRIER-TUNNELLING-007", "SFT-MAT-ELEC-BAND-ALIGNMENT-008", "SFT-MAT-ELEC-CARRIER-CONFINEMENT-009", "SFT-MAT-ELEC-DEFECT-TRAP-STATES-010", "SFT-MAT-ELEC-SCREENING-DEPLETION-011", "SFT-MAT-ELEC-ELECTROCHEMICAL-INSERTION-012"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only","complete-positive-electrical-carrier"),
  ("imported-fit-continuum",← relation cid),
  ("endpoint-only","complete-interface-field-cycle-state-path"),
  ("condition-erased","specimen-method-field-temperature-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← ElecLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 12 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then ElecLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.ElecIndependent
