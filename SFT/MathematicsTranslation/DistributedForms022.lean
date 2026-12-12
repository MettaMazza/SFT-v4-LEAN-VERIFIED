import SFT.MathematicsTranslation.DistributedFormsCommon
import SFT.MathematicsTranslation.DistributedObservations
namespace SFT.MathematicsTranslation.DistributedForms.Entry022
def group := "DISTX"
def slug := "locality-radius-and-information-propagation-lower-bound"
def observed : Bool := DistributedObservations.observation 22
def spec : LawSpec where
  claimId := "SFT-COMP-DISTX-LOCALITY-RADIUS-022"
  title := "Locality radius and information-propagation lower bound"
  statement := "After a finite number of local communication rounds, a process can depend only on states within that exact graph radius; any function distinguishing equal-radius views has a propagation lower bound beyond those rounds."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SEMX-COMPLETENESS-025", "SFT-COMP-DIST-LOCALITY-001", "SFT-COMP-DISTX-DISTRIBUTED-KNOWLEDGE-021"]
  generationRule := "Generate the complete eight-axis DISTX-022 product before observation access."
  grammarBoundary := "Every positive finite DISTX-022 process, event, message, schedule, fault, topology, observation and registered correspondence boundary."
  dimensions := dimensions "radius-bounded-information-propagation"
  exactResult := "DISTX-022 uniquely retains radius-bounded-information-propagation, complete distributed trace custody, root forcing, post-registry execution and no extra rule."
  laws := ["After a finite number of local communication rounds, a process can depend only on states within that exact graph radius; any function distinguishing equal-radius views has a propagation lower bound beyond those rounds.", "locality_radius"]
  inductionBase := "The least distributed process has one event, one local state and one retained observation."
  inductionStep := "Adding one process, event, message, edge, schedule or fault preserves every prior identity and generates all new lawful trace relations exactly once."
  boundaryExclusions := ["no axiom, imported distributed theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden message, process state, scheduler choice, timing bound, detector or failure", "no platform implementation or favorable execution substitutes for the complete distributed law", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-distributed-execution","locality_radius",observed⟩, ⟨"complete-distributed-census","Every declared event, message, schedule, fault, state and observation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns locality radius and information-propagation lower bound and forbids omission or duplicate ownership."
  derivation := "After a finite number of local communication rounds, a process can depend only on states within that exact graph radius; any function distinguishing equal-radius views has a propagation lower bound beyond those rounds."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact distributed execution and reject four adverse controls."
  limitations := "The claim closes its declared finite process, fault, timing and topology grammar; broader implementations require explicit transport."
  correspondenceTerms := ["locality radius and information-propagation lower bound"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DistributedForms.Entry022
