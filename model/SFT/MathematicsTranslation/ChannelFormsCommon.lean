import SFT.MathematicsTranslation.ChannelFormsObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.ChannelForms

def dimensions (relation : String) : List Dimension := [
  binaryDimension "carrier" "carrier?" "partial-channel-carrier" "Partial carriers change transport support." "complete-input-output-carriers" "Every input and output form is retained.",
  binaryDimension "relation" "relation?" "missing-or-imported-channel-row" "A missing or imported row cannot force transport." relation "The complete generated relation supplies the law.",
  binaryDimension "observation" "observation?" "unregistered-output-equivalence" "An unregistered observation hides distinguishability." "declared-output-observation-custody" "Every output class and source microform is retained.",
  binaryDimension "resource" "resource?" "unitless-asymptotic-capacity" "A unitless asymptote is outside the finite claim." "exact-code-forms-per-registered-use" "Capacity retains code forms and use/resource units.",
  binaryDimension "enumeration" "enumeration?" "sampled-channel-forms" "Examples cannot close a channel law." "complete-declared-channel-product" "Every declared relation and codebook is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "target" "target?" "preopened-target" "A preopened result could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.ChannelForms
