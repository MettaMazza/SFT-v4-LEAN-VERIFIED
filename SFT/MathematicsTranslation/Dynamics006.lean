import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-BIFURCATION-DISTINCTION-006"
  title := "Bifurcation as finite distinction change"
  statement := "Bifurcation is a forced change in the number or relation of invariant distinctions between generated transition labels, not an imported continuum parameter."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-STABILITY-ATTRACTION-005"]
  generationRule := "Generate the complete eight-axis DYN-006 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-006 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "finite-invariant-count-change"
  exactResult := "DYN-006 uniquely retains finite-invariant-count-change, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Bifurcation is a forced change in the number or relation of invariant distinctions between generated transition labels, not an imported continuum parameter.", "one transition label has one attractor while the second has two, forcing a finite distinction-count change"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","one transition label has one attractor while the second has two, forcing a finite distinction-count change",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns bifurcation as finite distinction change."
  derivation := "Bifurcation is a forced change in the number or relation of invariant distinctions between generated transition labels, not an imported continuum parameter."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["bifurcation as finite distinction change"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry006
