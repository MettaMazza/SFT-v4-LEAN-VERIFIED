import SFT.MathematicsTranslation.DistributedFormsCommon
import SFT.MathematicsTranslation.DistributedObservations
namespace SFT.MathematicsTranslation.DistributedForms.Entry012
def group := "DISTX"
def slug := "crash-fault-consensus-boundary"
def observed : Bool := DistributedObservations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-DISTX-CRASH-CONSENSUS-BOUNDARY-012"
  title := "Crash-fault consensus boundary"
  statement := "Crash-fault consensus requires an explicit failure and timing model; whenever a crash erases the only distinguishing message, processes with identical retained views cannot be required to decide differently, and any stronger guarantee needs an added lawful detector or synchrony record."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-SEMX-COMPLETENESS-025", "SFT-COMP-DIST-AGREEMENT-IMPOSSIBILITY-001", "SFT-COMP-DISTX-FAILURE-FREE-CONSENSUS-011"]
  generationRule := "Generate the complete eight-axis DISTX-012 product before observation access."
  grammarBoundary := "Every positive finite DISTX-012 process, event, message, schedule, fault, topology, observation and registered correspondence boundary."
  dimensions := dimensions "crash-indistinguishability-boundary"
  exactResult := "DISTX-012 uniquely retains crash-indistinguishability-boundary, complete distributed trace custody, root forcing, post-registry execution and no extra rule."
  laws := ["Crash-fault consensus requires an explicit failure and timing model; whenever a crash erases the only distinguishing message, processes with identical retained views cannot be required to decide differently, and any stronger guarantee needs an added lawful detector or synchrony record.", "crash_fault_boundary"]
  inductionBase := "The least distributed process has one event, one local state and one retained observation."
  inductionStep := "Adding one process, event, message, edge, schedule or fault preserves every prior identity and generates all new lawful trace relations exactly once."
  boundaryExclusions := ["no axiom, imported distributed theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden message, process state, scheduler choice, timing bound, detector or failure", "no platform implementation or favorable execution substitutes for the complete distributed law", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-distributed-execution","crash_fault_boundary",observed⟩, ⟨"complete-distributed-census","Every declared event, message, schedule, fault, state and observation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns crash-fault consensus boundary and forbids omission or duplicate ownership."
  derivation := "Crash-fault consensus requires an explicit failure and timing model; whenever a crash erases the only distinguishing message, processes with identical retained views cannot be required to decide differently, and any stronger guarantee needs an added lawful detector or synchrony record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact distributed execution and reject four adverse controls."
  limitations := "The claim closes its declared finite process, fault, timing and topology grammar; broader implementations require explicit transport."
  correspondenceTerms := ["crash-fault consensus boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DistributedForms.Entry012
