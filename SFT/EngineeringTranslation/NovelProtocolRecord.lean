import SFT.Chemistry.SourceExtraction
namespace SFT.EngineeringTranslation.NovelProtocolRecord
open SFT.Host SFT.Host.Canonical
def commonFields : List String := ["protocol-identity-and-version", "upstream-claim-identities-and-receipts", "declared-purpose-and-operating-boundary", "apparatus-and-configuration-identities", "measurands-units-instruments-and-calibration", "preregistered-acceptance-and-rejection-conditions", "favourable-adverse-absent-and-unresolved-results", "uncertainty-confounds-failures-and-anomalies", "hazards-stop-conditions-and-safe-state", "complete-source-transfer-loss-and-restoration-ledger", "raw-record-custody-environment-commands-and-hashes", "independent-reconstruction-and-repetition-record"]
def resultClasses : List String := ["favourable", "adverse", "absent", "unresolved"]
def outcomeStatus : String := "unperformed-until-a-source-custodied-apparatus-run-is-attached"
structure Record where
 protocol : String
 upstreamReceiptSlots : List String
 requiredFields : List String
 controls : List String
 stopConditions : List String
 resultClasses : List String
 outcomeStatus : String
 lawSelectionByOutcome : Bool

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
