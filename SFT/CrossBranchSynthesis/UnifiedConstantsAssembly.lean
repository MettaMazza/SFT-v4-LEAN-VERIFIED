import SFT.CrossBranchSynthesis.PriorInput
import SFT.Physics.UnifiedConstantsCertificate
namespace SFT.CrossBranchSynthesis.UnifiedConstantsAssembly
open SFT.Host SFT.Host.Canonical SFT.Physics
-- Original CONSTANTS reads these fields from the frozen, identity-bound prior input.
def rootCheck : Bool := Text.equal PriorInput.registeredSummary.root "SFT-ROOT-THERE-IS-NO-NOTHING"
def traceCheck : Bool := PriorInput.registeredSummary.traced
def record : Value := .array [
 .object [("name",.text "root"),("statement",.text "The frozen model has one dependency root."),("passed",.boolean rootCheck)],
 .object [("name",.text "trace"),("statement",.text "Every pre-Synthesis claim reaches that root."),("passed",.boolean traceCheck)]]
theorem originalRootWitness : rootCheck=true := rfl
theorem originalTraceWitness : traceCheck=true := rfl
theorem allSevenSectorsRooted : UnifiedConstantsGraph.allSectorsReachOne=.ok true :=
 UnifiedConstantsGraph.allSevenReachable
theorem sharedCarrierIncidence : UnifiedConstantsGraph.sharedGeometry=true :=
 UnifiedConstantsGraph.everySectorHasIncoming
theorem originalCompleteObjectChecks :
 UnifiedConstantsCertificate.theoremCertificate.map UnifiedConstantsCertificate.fiveChecks=
 .ok (true,true,true,true,true) := UnifiedConstantsCertificate.allOriginalChecks
end SFT.CrossBranchSynthesis.UnifiedConstantsAssembly
