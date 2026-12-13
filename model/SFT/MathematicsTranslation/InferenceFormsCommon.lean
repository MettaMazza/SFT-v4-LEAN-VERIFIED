import SFT.MathematicsTranslation.InferenceFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.InferenceForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "hypothesis" "hypothesis?" "partial-hypothesis-support" "Omitted hypotheses falsify inference closure." "complete-registered-hypothesis-support" "Every hypothesis is retained.",
  binaryDimension "relation" "relation?" "imported-probabilistic-rule" "An imported rule cannot be forced." relation "The complete compatibility relation supplies the law.",
  binaryDimension "evidence" "evidence?" "unregistered-evidence-choice" "Chosen evidence can select a result." "source-bound-evidence-record" "Every evidence item is preregistered and retained.",
  binaryDimension "decision" "decision?" "fitted-score-threshold" "A fitted scalar adds a parameter." "structural-support-decision" "The complete class forces decision or nondecision.",
  binaryDimension "enumeration" "enumeration?" "sampled-inference-cases" "Examples cannot close inference." "complete-declared-inference-product" "Every hypothesis/evidence/decision cell is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.InferenceForms
