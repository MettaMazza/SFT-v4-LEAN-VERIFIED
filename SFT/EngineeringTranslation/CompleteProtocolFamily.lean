import SFT.EngineeringTranslation.TeslaResonantProtocol
import SFT.EngineeringTranslation.VacuumInertiaProtocol
import SFT.EngineeringTranslation.VacuumBeatProtocol
import SFT.EngineeringTranslation.SectorDetectionProtocol
import SFT.EngineeringTranslation.SmithiumIdentificationProtocol
namespace SFT.EngineeringTranslation.CompleteProtocolFamily
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
def records : List Record := [TeslaResonantProtocol.protocol,VacuumInertiaProtocol.protocol,
 VacuumBeatProtocol.protocol,SectorDetectionProtocol.protocol,SmithiumIdentificationProtocol.protocol]
def protocolCount : Nat := records.length
def protocols : List String := records.map Record.protocol
def distinctProtocols : List String := protocols.foldl
 (fun seen name => if seen.any (Text.equal name) then seen else seen ++ [name]) []
def allCommonFields : Bool := records.all (fun r => commonFields.all (fun f => r.requiredFields.any (Text.equal f)))
def allResultClasses : Bool := records.all (fun r => Text.equal
 (render (.array (r.resultClasses.map Value.text))) (render (.array (resultClasses.map Value.text))))
def allUnperformed : Bool := records.all (fun r => Text.isPrefix "unperformed".toUTF8.data.toList r.outcomeStatus.toUTF8.data.toList)
def allForbidOutcomeSelection : Bool := records.all (fun r => !r.lawSelectionByOutcome)
def record : Value := .object [
 ("protocol_count",.integer (.ofNat protocolCount)),("protocols",.array (protocols.map Value.text)),
 ("all_common_fields",.boolean allCommonFields),("all_result_classes",.boolean allResultClasses),
 ("all_unperformed",.boolean allUnperformed),("all_forbid_outcome_selection",.boolean allForbidOutcomeSelection)]
def countCheck : Bool := protocolCount == 5 && distinctProtocols.length == 5
def commonCheck : Bool := allCommonFields
def outcomesCheck : Bool := allResultClasses
def boundaryCheck : Bool := allUnperformed && allForbidOutcomeSelection
theorem exactFamilyCount : protocolCount = 5 := rfl
theorem exactDistinctCount : distinctProtocols.length = 5 := rfl
theorem originalCountWitness : countCheck = true := rfl
theorem everyCommonFieldRetained : allCommonFields = true := rfl
theorem everyOutcomeClassRetained : allResultClasses = true := rfl
theorem everyStatusUnperformed : allUnperformed = true := rfl
theorem noOutcomeSelectsLaw : allForbidOutcomeSelection = true := rfl
theorem originalBoundaryWitness : boundaryCheck = true := rfl
end SFT.EngineeringTranslation.CompleteProtocolFamily
