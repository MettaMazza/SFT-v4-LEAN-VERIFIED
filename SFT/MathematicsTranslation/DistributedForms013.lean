import SFT.MathematicsTranslation.DistributedFormsCommon
import SFT.MathematicsTranslation.DistributedObservations
namespace SFT.MathematicsTranslation.DistributedForms.Entry013
def group := "DISTX"
def slug := "byzantine-fault-agreement-boundary"
def observed : Bool := DistributedObservations.observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-DISTX-BYZANTINE-AGREEMENT-BOUNDARY-013"
  title := "Byzantine-fault agreement boundary"
  statement := "Byzantine agreement requires quorums whose every pair retains enough intersection to include a nonadversarial witness under the declared fault support; the exact participant, fault and quorum counts remain part of the theorem boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SEMX-COMPLETENESS-025", "SFT-COMP-DIST-FAULT-MODEL-001", "SFT-COMP-DISTX-CRASH-CONSENSUS-BOUNDARY-012"]
  generationRule := "Generate the complete eight-axis DISTX-013 product before observation access."
  grammarBoundary := "Every positive finite DISTX-013 process, event, message, schedule, fault, topology, observation and registered correspondence boundary."
  dimensions := dimensions "adversarial-quorum-intersection-boundary"
  exactResult := "DISTX-013 uniquely retains adversarial-quorum-intersection-boundary, complete distributed trace custody, root forcing, post-registry execution and no extra rule."
  laws := ["Byzantine agreement requires quorums whose every pair retains enough intersection to include a nonadversarial witness under the declared fault support; the exact participant, fault and quorum counts remain part of the theorem boundary.", "byzantine_quorum"]
  inductionBase := "The least distributed process has one event, one local state and one retained observation."
  inductionStep := "Adding one process, event, message, edge, schedule or fault preserves every prior identity and generates all new lawful trace relations exactly once."
  boundaryExclusions := ["no axiom, imported distributed theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden message, process state, scheduler choice, timing bound, detector or failure", "no platform implementation or favorable execution substitutes for the complete distributed law", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-distributed-execution","byzantine_quorum",observed⟩, ⟨"complete-distributed-census","Every declared event, message, schedule, fault, state and observation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns byzantine-fault agreement boundary and forbids omission or duplicate ownership."
  derivation := "Byzantine agreement requires quorums whose every pair retains enough intersection to include a nonadversarial witness under the declared fault support; the exact participant, fault and quorum counts remain part of the theorem boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact distributed execution and reject four adverse controls."
  limitations := "The claim closes its declared finite process, fault, timing and topology grammar; broader implementations require explicit transport."
  correspondenceTerms := ["byzantine-fault agreement boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DistributedForms.Entry013
