import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.EngineeringTranslation.PositiveProtocolLedger
namespace SFT.EngineeringTranslation.VacuumBeatProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord PositiveProtocolLedger
open SFT.Physics.LeptonIntervals
def upstream : List String := ["SFT-PHYS-VACUUM-ASYMMETRIC-BEAT-EXTRACTION-003", "SFT-PHYS-VACUUM-COMPLETE-CYCLE-LEDGER-003", "SFT-PHYS-VALIDATION-VACUUM-EXTRACTION-003"]
def domainFields : List String := ["initial-half-One-carrier", "generator-three-unit-carrier", "outward-one-sixth-transfer", "retained-one-third-carrier", "returned-one-sixth-transfer", "pump-boundary-and-final-state-identity"]
def controls : List String := ["pump-absent", "boundary-unchanged", "load-disconnected", "restoration-omitted", "calorimetric-and-electrical-independent-ledgers"]
def stops : List String := ["source-or-pump-unmeasured", "outward-or-return-carrier-missing", "final-state-not-identical", "net-gain-claim-with-open-ledger", "unsafe-state"]
def protocol : Record := protocolRecord "positive-vacuum-beat-transfer-and-complete-restoration" upstream domainFields controls stops
def record : Value := asValue protocol
def third : Rat := ⟨1,3,by decide,by decide⟩
def sixth : Rat := ⟨1,6,by decide,by decide⟩
def outwardCheck : Bool := exactLedger (.fraction half) [.fraction third,.fraction sixth]
def restorationCheck : Bool := exactLedger (.fraction half) [.fraction third,.fraction sixth]
def stopCheck : Bool := protocol.stopConditions.any (Text.equal "net-gain-claim-with-open-ledger")
theorem sourceRecomposition : add third sixth = half := SFT.Physics.VacuumBeat.sourceRecomposition
theorem returnedCycle : SFT.Physics.VacuumCycle.completeReturnedCycle = .ok
 ⟨⟨half,third,sixth⟩,sixth,half,[]⟩ := SFT.Physics.VacuumCycle.sourceAssembly
theorem outwardLedger : outwardCheck = true := rfl
theorem restorationLedger : restorationCheck = true := rfl
theorem openLedgerStop : stopCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 5 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 3 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.VacuumBeatProtocol
