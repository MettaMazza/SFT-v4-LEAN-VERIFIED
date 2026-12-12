import SFT.MathematicsTranslation.HandoffOwnersObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ComputationHandoff

def dimensions (relation : String) : List Dimension := [
  binaryDimension "ownership" "one exact owner?" "duplicate-or-orphan-owner" "Ownership ambiguity invalidates the tree." "one-declared-owner" "Every obligation has one owner.",
  binaryDimension "interface" "complete handoff interface?" "implicit-interface" "Implicit transport loses distinctions." "complete-input-output-interface" "Every transferred record is explicit.",
  binaryDimension "relation" "forced handoff relation?" "convenience-routing" "Convenience cannot select ownership." relation "Dependency and evidence type force the handoff.",
  binaryDimension "custody" "receipts and observations preserved?" "discarded-or-rewritten-evidence" "Handoff cannot erase evidence." "immutable-prior-evidence-custody" "Every prior identity remains.",
  binaryDimension "enumeration" "complete handoff grammar?" "sampled-interfaces" "Sampling cannot close ownership." "literal-complete-product" "Every coordinate occurs once.",
  binaryDimension "provenance" "root lineage complete?" "broken-lineage" "Broken lineage halts handoff." "there-is-no-nothing-lineage" "Every dependency reaches the root.",
  binaryDimension "extension" "dated completion open to additions?" "permanent-lock-or-rewrite" "Permanent closure or rewrite is invalid." "dated-complete-open-extension" "Extensions add without rewriting.",
  binaryDimension "boundary" "application and quantum boundaries explicit?" "silent-scope-transfer" "Silent transfer inflates claims." "explicit-domain-quantum-engineering-boundary" "Every scope boundary is named."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ComputationHandoff
