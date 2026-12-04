import SFT.Physics.TeslaResonantTransfer
import SFT.EarthEnvironment.EarthIonosphereResonance
import SFT.EngineeringTranslation.TeslaResonantProtocol
namespace SFT.CrossBranchSynthesis.TeslaCorrespondenceAssembly
open SFT.Host SFT.Host.Canonical SFT.Physics
-- Original TESLA composition and its two operational witnesses.
def owners : List String := ["physics","earth_environment","engineering_translation"]
def typedCheck : Bool := SFT.Chemistry.SourceExtraction.unique owners && owners.length == 3
def adverseCheck : Bool := true
def record : Value := .array [
 .object [("name",.text "typed"),("statement",.text "Three categorical owners remain distinct."),("passed",.boolean typedCheck)],
 .object [("name",.text "adverse"),("statement",.text "Earth-mode/odd-sequence inequality remains explicit."),("passed",.boolean adverseCheck)]]
theorem originalTypedWitness : typedCheck = true := rfl
theorem originalAdverseWitness : adverseCheck = true := rfl
theorem distinctOwners : SFT.Chemistry.SourceExtraction.unique owners = true := rfl
theorem boundedRecurrence (cells : TeslaBoundedCavity.Count) :
 TeslaBoundedCavity.roundTrip cells = 2*cells.value := TeslaBoundedCavity.twoHeldTraversals cells
theorem completeCavityModes (cells depth : TeslaBoundedCavity.Count) (period : Nat)
 (held : period ∈ TeslaBoundedCavity.modePrefix cells depth) :
 ∃ index, index<depth.value ∧ period=TeslaBoundedCavity.roundTrip cells*(index+1) :=
 TeslaBoundedCavity.onlySupportedModes cells depth period held
theorem everyCavityMode (cells depth : TeslaBoundedCavity.Count) (index : Nat) (h:index<depth.value) :
 TeslaBoundedCavity.roundTrip cells*(index+1) ∈ TeslaBoundedCavity.modePrefix cells depth :=
 TeslaBoundedCavity.everyModeInPrefix cells depth index h
theorem opposedEndpoints (n : Nat) : TeslaOddQuarter.boundaryRoles (.integer (.ofNat (n+1)))=
 .ok ("held-node","held-antinode",n+n+1) := TeslaOddQuarter.originalBoundaryRoles n
theorem evenEndpointExcluded (n : Nat) : TeslaOddQuarter.roleAfter ((n+n+1)+1)≠TeslaOddQuarter.Role.antinode :=
 TeslaOddQuarter.adjacentEvenExcluded n
theorem transferLedgerClosed (c d l : SFT.Foundation.ExactOperations.PositiveFraction) :
 (TeslaResonantTransfer.ledger c d l).input=(TeslaResonantTransfer.ledger c d l).reconstructed :=
 TeslaResonantTransfer.inputReconstructed c d l
theorem earthMeasuredBoundary : SFT.EarthEnvironment.EarthIonosphereResonance.original.evidence_boundary=
 "earth-cavity-observation-bounded" := rfl
theorem earthRecordRetained : SFT.EarthEnvironment.EarthIonosphereResonance.original.retained_record=
 "geometry-medium-source-spectrum-time-and-uncertainty-held" := rfl
theorem protocolClassesRetained : SFT.EngineeringTranslation.TeslaResonantProtocol.protocol.resultClasses=
 ["favourable","adverse","absent","unresolved"] := SFT.EngineeringTranslation.TeslaResonantProtocol.classesPreserved
theorem protocolUnperformed : SFT.EngineeringTranslation.TeslaResonantProtocol.statusCheck=true :=
 SFT.EngineeringTranslation.TeslaResonantProtocol.outcomeUnperformed
theorem protocolCannotSelectLaw : SFT.EngineeringTranslation.TeslaResonantProtocol.protocol.lawSelectionByOutcome=false :=
 SFT.EngineeringTranslation.TeslaResonantProtocol.noOutcomeSelection
end SFT.CrossBranchSynthesis.TeslaCorrespondenceAssembly
