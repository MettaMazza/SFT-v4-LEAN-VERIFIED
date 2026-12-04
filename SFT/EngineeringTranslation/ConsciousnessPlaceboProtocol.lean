import SFT.EngineeringTranslation.NovelProtocolRecord
namespace SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
def upstream : List String := ["SFT-CONSC-CROSS-MODAL-QUALIA-001", "SFT-CONSC-SYNAESTHESIA-DIRECTIONAL-LOCK-002", "SFT-CONSC-VALIDATION-NONORDINARY-COMPLETE-FAMILY-002", "SFT-MED-PLACEBO-AVAILABLE-STATE-BOUNDARY-002", "SFT-MED-PLACEBO-OBJECTIVE-REPORT-SEPARATION-002", "SFT-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002"]
def domainFields : List String := ["preregistered-interior-report-and-objective-channel-separation", "modality-source-and-directional-binding-record", "expectation-context-and-blinding-record", "physiological-behavioural-and-report-measurands", "available-state-and-unavailable-state-boundary", "participant-consent-withdrawal-privacy-and-adverse-event-record"]
def controls : List String := ["expectation-neutral", "expectation-reversed", "modality-unbound", "direction-reversed", "objective-report-disagreement", "blinded-comparator", "independent-analysis-and-replication"]
def stops : List String := ["consent-or-withdrawal-violation", "blinding-broken", "objective-and-report-channels-collapsed", "unavailable-state-reported-as-created", "adverse-event-or-privacy-boundary-crossed", "raw-record-custody-broken"]
def protocol : Record := protocolRecord "open-consciousness-placebo-cross-binding-test" upstream domainFields controls stops
def record : Value := asValue protocol
def fieldsCheck : Bool := commonFields.all (fun x => protocol.requiredFields.any (Text.equal x)) &&
 protocol.requiredFields.any (Text.equal "participant-consent-withdrawal-privacy-and-adverse-event-record")
def separationCheck : Bool := protocol.stopConditions.any (Text.equal "objective-and-report-channels-collapsed")
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem commonAndParticipantFieldsRetained : fieldsCheck = true := rfl
theorem channelCollapseHalts : separationCheck = true := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 7 := rfl
theorem stopsCount : protocol.stopConditions.length = 6 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 6 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
