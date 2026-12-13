import SFT.MathematicsTranslation.DynamicsObservations
import SFT.MathematicsTranslation.GeneratedEvidence

namespace SFT.MathematicsTranslation.Dynamics

def dimensions (relation : String) : List Dimension := [
  binaryDimension "state" "state?" "imported-phase-space" "An imported phase space assumes the carrier." "generated-exact-state-support" "Every state is generated.",
  binaryDimension "transition" "transition?" "imported-dynamics-answer" "An imported answer cannot select the law." relation "The orbit relation follows from exact transitions.",
  binaryDimension "orientation" "orientation?" "negative-state-change-scalar" "Negative proof scalars violate the domain." "held-opposed-transition-label" "Direction is structural.",
  binaryDimension "enumeration" "enumeration?" "sampled-trajectories" "Samples cannot close an orbit claim." "complete-declared-orbit-census" "Every declared state and transition is tested.",
  binaryDimension "provenance" "provenance?" "outcome-selected" "Outcome feedback invalidates forcing." "root-bound-forward-forcing" "The law reaches the premise-free root.",
  binaryDimension "observation" "observation?" "preopened-result" "A preopened result may choose the law." "post-registry-exact-observation" "Observation opens after freeze.",
  binaryDimension "generality" "generality?" "fixed-depth-only" "One orbit depth lacks a successor boundary." "finite-successor-or-explicit-boundary" "Extension and its limit are explicit.",
  binaryDimension "extension" "extension?" "fit-exception-extra-rule" "An exception adds a parameter." "dated-complete-no-extra-rule" "Only lawful versioned extension is admitted."]

def empiricalRegistration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  let r ← registration s hash
  return { r with evidenceMode := .empirical }

end SFT.MathematicsTranslation.Dynamics
