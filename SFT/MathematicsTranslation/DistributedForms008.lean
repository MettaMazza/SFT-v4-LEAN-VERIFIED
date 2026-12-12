import SFT.MathematicsTranslation.DistributedFormsCommon
import SFT.MathematicsTranslation.DistributedObservations
namespace SFT.MathematicsTranslation.DistributedForms.Entry008
def group := "DISTX"
def slug := "barrier,-semaphore-and-rendezvous-correspondence"
def observed : Bool := DistributedObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-DISTX-COORDINATION-PRIMITIVES-008"
  title := "Barrier, semaphore and rendezvous correspondence"
  statement := "Barriers, semaphores and rendezvous are distinct token-and-event organizations: a barrier releases after every registered arrival, a semaphore transfers bounded permits, and a rendezvous joins one matching send and receipt."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SEMX-COMPLETENESS-025", "SFT-COMP-DIST-SYNCHRONIZATION-001", "SFT-COMP-DISTX-PROGRESS-CLASSES-007"]
  generationRule := "Generate the complete eight-axis DISTX-008 product before observation access."
  grammarBoundary := "Every positive finite DISTX-008 process, event, message, schedule, fault, topology, observation and registered correspondence boundary."
  dimensions := dimensions "coordination-token-correspondence"
  exactResult := "DISTX-008 uniquely retains coordination-token-correspondence, complete distributed trace custody, root forcing, post-registry execution and no extra rule."
  laws := ["Barriers, semaphores and rendezvous are distinct token-and-event organizations: a barrier releases after every registered arrival, a semaphore transfers bounded permits, and a rendezvous joins one matching send and receipt.", "coordination_primitives"]
  inductionBase := "The least distributed process has one event, one local state and one retained observation."
  inductionStep := "Adding one process, event, message, edge, schedule or fault preserves every prior identity and generates all new lawful trace relations exactly once."
  boundaryExclusions := ["no axiom, imported distributed theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden message, process state, scheduler choice, timing bound, detector or failure", "no platform implementation or favorable execution substitutes for the complete distributed law", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-distributed-execution","coordination_primitives",observed⟩, ⟨"complete-distributed-census","Every declared event, message, schedule, fault, state and observation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns barrier, semaphore and rendezvous correspondence and forbids omission or duplicate ownership."
  derivation := "Barriers, semaphores and rendezvous are distinct token-and-event organizations: a barrier releases after every registered arrival, a semaphore transfers bounded permits, and a rendezvous joins one matching send and receipt."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact distributed execution and reject four adverse controls."
  limitations := "The claim closes its declared finite process, fault, timing and topology grammar; broader implementations require explicit transport."
  correspondenceTerms := ["barrier, semaphore and rendezvous correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DistributedForms.Entry008
