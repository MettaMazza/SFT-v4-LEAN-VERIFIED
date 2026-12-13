import SFT.MathematicsTranslation.ValidationTotalsObservations
import SFT.MathematicsTranslation.FormalKernel

namespace SFT.MathematicsTranslation.ComputationValidation

def dimensions (relation : String) : List Dimension := [
  binaryDimension "census" "frozen obligation membership complete?" "missing-or-duplicate-obligation" "An incomplete census cannot close validation." "complete-frozen-obligation-map" "Every obligation is owned once.",
  binaryDimension "receipts" "current engine receipts replay?" "stale-or-unreproduced-receipt" "A stale receipt cannot establish current admission." "exact-current-receipt-replay" "Every receipt identity reproduces.",
  binaryDimension "relation" "forced validation relation?" "summary-only-assertion" "A summary cannot replace evidence." relation "The validation vector is evidence-bound.",
  binaryDimension "controls" "controls and independent reconstruction complete?" "missing-control-or-trusted-producer" "Trust cannot replace adverse checks." "all-controls-and-independent-certificates" "Every claim has both.",
  binaryDimension "enumeration" "complete evidence product?" "sampled-evidence" "Sampling cannot close validation." "literal-complete-product" "Every evidence coordinate occurs once.",
  binaryDimension "provenance" "root lineage complete?" "broken-or-outcome-selected-lineage" "Broken lineage halts closure." "there-is-no-nothing-lineage" "Every dependency reaches the root.",
  binaryDimension "observation" "post-registry observations retained?" "preopened-or-suppressed-row" "Selection violates custody." "complete-post-registry-observation-ledger" "All rows remain.",
  binaryDimension "boundary" "scope and handoffs exact?" "silent-unrestricted-export" "Scope inflation invalidates validation." "explicit-theorem-census-handoff-boundary" "Every boundary is retained."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← FormalKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ComputationValidation
