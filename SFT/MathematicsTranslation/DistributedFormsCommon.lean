import SFT.MathematicsTranslation.DistributedObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.DistributedForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "events" "complete event identity and local order?" "anonymous-or-missing-event" "Missing event identity prevents causal reconstruction." "complete-process-bound-events" "Every event and local successor is retained.",
  binaryDimension "communication" "complete message and synchronization custody?" "hidden-message-or-schedule" "A hidden communication cannot support a distributed conclusion." "complete-message-synchronization-ledger" "Every message, queue and synchronization edge is retained.",
  binaryDimension "relation" "forced distributed relation?" "imported-distributed-answer" "An imported theorem cannot select the law." relation "The relation follows from exact generated event structure.",
  binaryDimension "correctness" "complete safety, progress or agreement certificate?" "favorable-execution" "One favorable schedule cannot establish distributed correctness." "complete-adversarial-trace-certificate" "Every registered trace and adverse case is retained.",
  binaryDimension "enumeration" "complete declared grammar?" "sampled-schedules" "Sampled schedules cannot close a distributed family." "literal-complete-product" "Every registered coordinate combination occurs once.",
  binaryDimension "provenance" "root-bound forcing?" "outcome-selected" "Outcome feedback violates forward forcing." "there-is-no-nothing-lineage" "Every dependency traces to the root theorem.",
  binaryDimension "observation" "post-registry execution?" "preopened-target" "A preopened target could choose the survivor." "post-registry-exact-distributed-execution" "Execution opens only after registry freeze.",
  binaryDimension "boundary" "fault, timing and topology boundary explicit?" "unrestricted-network-export" "A finite distributed result cannot silently export beyond its model." "declared-fault-time-topology-boundary" "Every participant, fault, timing and topology condition is explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.DistributedForms
