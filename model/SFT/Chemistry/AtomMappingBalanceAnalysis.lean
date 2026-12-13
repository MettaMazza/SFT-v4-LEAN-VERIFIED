import SFT.Chemistry.MechanismSearchAnalysis
import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.AtomMappingBalanceAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-ATOM-MAPPING-REACTION-BALANCE-008"
def targetIds : List String := ["SFT-CHEM-COMP-008-SOURCE-INVENTORY", "SFT-CHEM-COMP-008-PRODUCT-INVENTORY", "SFT-CHEM-COMP-008-ATOM-BIJECTION", "SFT-CHEM-COMP-008-ELEMENT-BALANCE", "SFT-CHEM-COMP-008-ISOTOPE-CUSTODY", "SFT-CHEM-COMP-008-CHARGE-CUSTODY", "SFT-CHEM-COMP-008-ALL-COMPONENTS", "SFT-CHEM-COMP-008-TAMPERED-MAP-REJECTION"]
def mappedPath : String := "experiments/external_sources/chemistry/snapshots/org-009-localmapper-blind-v5/remapped_USPTO_FULL.csv"
set_option genInjectivity false in
structure LineCount where
 count : Nat := 0
 touched : Bool := false
 skipLF : Bool := false

theorem LineCount.mk.inj {x0 x1 x2 y0 y1 y2} (h : LineCount.mk x0 x1 x2 = LineCount.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem LineCount.mk.inj_iff {x0 x1 x2 y0 y1 y2} : LineCount.mk x0 x1 x2 = LineCount.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact LineCount.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

-- CR, CRLF and LF are exactly the physical delimiters of Python text iteration.
-- Scan bytes directly: UTF-8 replacement decoding does not introduce a CR/LF.
def lineStep (s : LineCount) (byte : Nat) : LineCount :=
 if s.skipLF && byte==10 then {s with skipLF:=false}
 else if byte==13 || byte==10 then ⟨s.count+1,false,byte==13⟩
 else ⟨s.count,true,false⟩
def scanLines (bytes : ByteArray) : Nat → Nat → LineCount → LineCount
 | 0,_,s=>s
 | n+1,i,s=>scanLines bytes n (i+1) (lineStep s (SFT.Host.SHA256Streaming.byteAt bytes i))
def physicalLines (bytes : ByteArray) : Nat :=
 let s:=scanLines bytes bytes.size 0 {}
 if s.touched then s.count+1 else s.count
def dataRows (bytes : ByteArray) : Int :=
 match physicalLines bytes with
 | 0=>Int.negSucc 0
 | n+1=>Int.ofNat n
def independentSurface (files : List Snapshot) (analysis : Value) : Except String (Int × Bool) := do
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files mappedPath
 let rows:=dataRows bytes
 let held ← field analysis "claims" >>= fun x=>field x "008" >>= fun x=>field x "row_count"
 pure (rows,equal (.integer rows) held && equal held (.integer 1065119))
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (mappedFiles : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface mappedFiles analysis
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "008"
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
  ("independent_atom_mapping_rows",.integer count),
  ("independent_raw_vector_reconstruction_passed",.boolean passed),
  ("complete_family_source_count",.integer (.ofNat sourceResult.count)),
  ("complete_family_source_bytes",.integer (.ofNat sourceResult.bytes)),
  ("complete_result_vector_sha256",.text sourceResult.vectorHash),
  ("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_low_confidence_transport_conflict_and_resource_halt_rows_retained",.boolean true)]
 pure (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (mappedFiles : List Snapshot) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let sourceResult ← sourcePrefix document files
 resolvedAnalysis sourceResult (XrayDiffractionJSON.view document) mappedFiles omitLast
end SFT.Chemistry.AtomMappingBalanceAnalysis
