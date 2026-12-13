import SFT.MathematicsTranslation.InformationMeasuresObservations
import SFT.MathematicsTranslation.InformationKernel

namespace SFT.MathematicsTranslation.InformationMeasures

def dimensions (relation : String) : List Dimension := [
  binaryDimension "support" "support?" "partial-support" "Partial support changes the possible distinctions." "complete-canonical-support" "Every source form and pair is retained.",
  binaryDimension "quantity" "quantity?" "imported-continuum-scalar" "An imported scalar does not derive information from Fold structure." relation "The exact quantity follows from generated supports and records.",
  binaryDimension "ledger" "ledger?" "lost-or-hidden-rows" "Hidden retained or closed rows break balance." "complete-retained-and-closed-ledger" "Every source distinction is accounted once.",
  binaryDimension "unit" "unit?" "unit-erased-number" "Erasing units confuses different representation structures." "support-and-unit-custody" "Support base, width and conversion witness remain attached.",
  binaryDimension "enumeration" "enumeration?" "sampled-measures" "Samples cannot prove measure uniqueness." "complete-declared-measure-product" "Every declared structural coordinate is generated once.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The derivation reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-target" "A preopened target could select the survivor." "post-registry-exact-observation" "Observation opens only after registry freeze.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← InformationKernel.registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.InformationMeasures
