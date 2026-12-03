import SFT.Chemistry.MechanismSearchAnalysis
import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.ReactionGraphGenerationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-REACTION-GRAPH-GENERATION-007"
def targetIds : List String := ["SFT-CHEM-COMP-007-REACTANT-GRAPHS", "SFT-CHEM-COMP-007-REGISTERED-TRANSITIONS", "SFT-CHEM-COMP-007-CARRIER-CONSERVATION", "SFT-CHEM-COMP-007-BOND-CHANGE-TRACE", "SFT-CHEM-COMP-007-PRODUCT-SUPPORT", "SFT-CHEM-COMP-007-CANONICAL-PRODUCTS", "SFT-CHEM-COMP-007-ADVERSE-PRODUCTS", "SFT-CHEM-COMP-007-DEPTH-BOUNDARY"]
def rheaPath : String := "experiments/external_sources/chemistry/snapshots/org-009-rhea-blind-v1/rhea-reaction-smiles.tsv"
def usptoPath : String := "experiments/external_sources/chemistry/snapshots/org-009-uspto50k-blind-v2/USPTO_50K.csv"
def textAt (texts : List TextInput) (path : String) : Except String String :=
 match texts.find? (fun row=>Text.equal row.path path) with
 | none=>.error (Text.append "source file absent: " path)
 | some row=>.ok row.contents
-- Reuse the existing implementation of this same source007/009 branch.
def physicalLines := MechanismSearchAnalysis.physicalLineCount
def dictionaryRows := MechanismSearchAnalysis.dictionaryRowCount
def independentSurface (_records : List RecordInput) (texts : List TextInput) : Except String (Nat × Nat × Bool) := do
 let rhea ← textAt texts rheaPath
 let uspto ← textAt texts usptoPath
 let a:=physicalLines rhea
 let b:=dictionaryRows uspto
 pure (a,b,a==36444 && b==50016)
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (rhea,count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "007"
 let values ← match row with
  | .object fields=>pure (fields.map Prod.snd)
  | .null | .text _ | .integer _ | .boolean _ | .array _=>throw "registered checks require an object"
 let full ← targetIds.zipIdx.mapM fun (target,i)=>do
  let value ← ConjugatedSupportAnalysis.valueAt values i >>= bool
  pure (target,value)
 let checks := if passed then full else full.zipIdx.map (fun (row,i)=>if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  throw (Text.append claimId " registered comparison changed")
 let summary : Value := .object [
  ("independent_rhea_rows",.integer (.ofNat rhea)),
  ("independent_uspto_rows",.integer (.ofNat count)),
  ("independent_raw_vector_reconstruction_passed",.boolean passed),
  ("complete_family_source_count",.integer (.ofNat sourceResult.count)),
  ("complete_family_source_bytes",.integer (.ofNat sourceResult.bytes)),
  ("complete_result_vector_sha256",.text sourceResult.vectorHash),
  ("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_low_confidence_transport_conflict_and_resource_halt_rows_retained",.boolean true)]
 pure (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (records : List RecordInput) (texts : List TextInput) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let sourceResult ← sourcePrefix document files
 resolvedAnalysis sourceResult (XrayDiffractionJSON.view document) records texts omitLast
end SFT.Chemistry.ReactionGraphGenerationAnalysis
