import SFT.MathematicsTranslation.InformationHandoffObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.InformationHandoff

def dimensions (relation : String) : List Dimension := [
  binaryDimension "subject" "subject?" "anonymous-cross-branch-result" "An anonymous result loses its derivation owner." "complete-owned-information-law" "The exported Information Science law is explicit.",
  binaryDimension "ownership" "ownership?" "overlapping-or-ownerless" "Duplicate or absent ownership destroys provenance." "exactly-one-derivation-owner" "Every law has one declared branch owner.",
  binaryDimension "relation" "relation?" "branch-name-association" "A label alone is not a handoff." relation "The complete directed handoff relation supplies the law.",
  binaryDimension "dependency" "dependency?" "copied-or-silent-law" "Copying or silently importing a law duplicates ownership." "directed-consumer-dependency" "The consumer names the source dependency.",
  binaryDimension "records" "records?" "selected-handoff-summary" "A summary can hide one side of a boundary." "complete-paired-record-custody" "Source, consumer, evidence and dispositions remain explicit.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the handoff." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "permanent-branch-lock" "A dated census cannot bar discovery." "dated-complete-versioned-extension" "New lawful claims append without rewriting history."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.InformationHandoff
