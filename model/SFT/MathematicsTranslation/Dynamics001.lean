import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-STATE-ORBIT-001"
  title := "State maps and exact orbit structure"
  statement := "A dynamical system is a generated state support with one fixed transition relation; its orbit is the exact successor trace from a retained initial record."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001"]
  generationRule := "Generate the complete eight-axis DYN-001 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-001 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "exact-state-orbit-generation"
  exactResult := "DYN-001 uniquely retains exact-state-orbit-generation, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["A dynamical system is a generated state support with one fixed transition relation; its orbit is the exact successor trace from a retained initial record.", "the exact state map generates orbit one-two-three-two-three from initial one"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact state map generates orbit one-two-three-two-three from initial one",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns state maps and exact orbit structure."
  derivation := "A dynamical system is a generated state support with one fixed transition relation; its orbit is the exact successor trace from a retained initial record."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["state maps and exact orbit structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry001
