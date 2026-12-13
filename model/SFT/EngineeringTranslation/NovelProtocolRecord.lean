import SFT.Chemistry.SourceExtraction
namespace SFT.EngineeringTranslation.NovelProtocolRecord
open SFT.Host SFT.Host.Canonical
def commonFields : List String := ["protocol-identity-and-version", "upstream-claim-identities-and-receipts", "declared-purpose-and-operating-boundary", "apparatus-and-configuration-identities", "measurands-units-instruments-and-calibration", "preregistered-acceptance-and-rejection-conditions", "favourable-adverse-absent-and-unresolved-results", "uncertainty-confounds-failures-and-anomalies", "hazards-stop-conditions-and-safe-state", "complete-source-transfer-loss-and-restoration-ledger", "raw-record-custody-environment-commands-and-hashes", "independent-reconstruction-and-repetition-record"]
def resultClasses : List String := ["favourable", "adverse", "absent", "unresolved"]
def outcomeStatus : String := "unperformed-until-a-source-custodied-apparatus-run-is-attached"
set_option genInjectivity false in
structure Record where
 protocol : String
 upstreamReceiptSlots : List String
 requiredFields : List String
 controls : List String
 stopConditions : List String
 resultClasses : List String
 outcomeStatus : String
 lawSelectionByOutcome : Bool

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def protocolRecord (name : String) (upstream domain controls stops : List String) : Record :=
 ⟨name,upstream,commonFields ++ domain,controls,stops,resultClasses,outcomeStatus,false⟩
def asValue (r : Record) : Value := .object [
 ("protocol",.text r.protocol),
 ("upstream_receipt_slots",.array (r.upstreamReceiptSlots.map Value.text)),
 ("required_fields",.array (r.requiredFields.map Value.text)),
 ("controls",.array (r.controls.map Value.text)),
 ("stop_conditions",.array (r.stopConditions.map Value.text)),
 ("result_classes",.array (r.resultClasses.map Value.text)),
 ("outcome_status",.text r.outcomeStatus),
 ("law_selection_by_outcome",.boolean r.lawSelectionByOutcome)]
theorem commonFieldCount : commonFields.length = 12 := rfl
theorem commonFieldsDistinct : SFT.Chemistry.SourceExtraction.unique commonFields = true := rfl
theorem protocolPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).protocol = name := rfl
theorem upstreamReceiptSlotsPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).upstreamReceiptSlots = upstream := rfl
theorem requiredFieldsPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).requiredFields = commonFields ++ domain := rfl
theorem controlsPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).controls = controls := rfl
theorem stopConditionsPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).stopConditions = stops := rfl
theorem resultClassesPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).resultClasses = resultClasses := rfl
theorem outcomeStatusPreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).outcomeStatus = outcomeStatus := rfl
theorem lawSelectionByOutcomePreserved (name : String) (upstream domain controls stops : List String) :
 (protocolRecord name upstream domain controls stops).lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.NovelProtocolRecord
