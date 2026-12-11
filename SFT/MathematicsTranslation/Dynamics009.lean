import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-ERGODIC-AVERAGE-009"
  title := "Ergodic-average finite correspondence"
  statement := "Finite ergodic-average correspondence is equality of exact full-orbit averages across every starting state in the same generated cycle."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-EXACT-SENSITIVITY-008"]
  generationRule := "Generate the complete eight-axis DYN-009 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-009 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "complete-orbit-average"
  exactResult := "DYN-009 uniquely retains complete-orbit-average, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite ergodic-average correspondence is equality of exact full-orbit averages across every starting state in the same generated cycle.", "every initial position on the exact one-three cycle has full-cycle average two"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","every initial position on the exact one-three cycle has full-cycle average two",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns ergodic-average finite correspondence."
  derivation := "Finite ergodic-average correspondence is equality of exact full-orbit averages across every starting state in the same generated cycle."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["ergodic-average finite correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry009
