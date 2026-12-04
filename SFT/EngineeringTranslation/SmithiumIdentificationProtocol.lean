import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.Chemistry.SmithiumSynthesisConservation
import SFT.Chemistry.SmithiumJointDetection
namespace SFT.EngineeringTranslation.SmithiumIdentificationProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
def upstream : List String := ["SFT-CHEM-SMITHIUM-SYNTHESIS-CONSERVATION-001", "SFT-CHEM-SMITHIUM-JOINT-DETECTION-001", "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001"]
def domainFields : List String := ["sealed-126-184-310-coordinate", "target-projectile-and-beam-ledger", "production-cross-section-and-yield", "mass-and-nuclear-coordinate", "genetically-linked-decay-chain", "ion-oxidation-and-spectroscopic-record", "official-discovery-criterion-distinction"]
def controls : List String := ["blank-target", "neighboring-isotope", "known-decay-chain", "mass-calibration", "chemistry-separation-control", "independent-laboratory-reconstruction"]
def stops : List String := ["carrier-conservation-failed", "decay-linkage-broken", "mass-or-charge-identity-ambiguous", "calibration-expired", "single-channel-discovery-claim"]
def protocol : Record := protocolRecord "Smithium-126-synthesis-and-joint-identification" upstream domainFields controls stops
def record : Value := asValue protocol
def coordinateCheck : Bool := protocol.requiredFields.any (Text.equal "sealed-126-184-310-coordinate")
def identityCheck : Bool := ["mass-and-nuclear-coordinate", "genetically-linked-decay-chain", "ion-oxidation-and-spectroscopic-record"].all (fun x => protocol.requiredFields.any (Text.equal x))
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem coordinateRetained : coordinateCheck = true := rfl
theorem jointChannelsRetained : identityCheck = true := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 19 := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 3 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
theorem priorJointEvidenceComplete : SFT.Chemistry.SmithiumJointDetection.Complete
 SFT.Chemistry.SmithiumJointDetection.requiredClasses :=
 SFT.Chemistry.SmithiumJointDetection.originalRecordComplete
theorem priorCoordinate : SFT.Chemistry.Smithium.smithiumRecord =
 .ok ⟨126,184,310,[(8,1,2),(5,5,6)],8,[2,3,4,5,6,7,8]⟩ :=
 SFT.Chemistry.SmithiumSynthesisConservation.predecessorCoordinate
end SFT.EngineeringTranslation.SmithiumIdentificationProtocol
