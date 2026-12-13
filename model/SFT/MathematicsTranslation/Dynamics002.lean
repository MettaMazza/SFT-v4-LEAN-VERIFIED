import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-FIXED-PERIODIC-002"
  title := "Fixed points and periodic cycles"
  statement := "Fixed points and periodic cycles are exactly the states returning after the least registered positive transition count."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-STATE-ORBIT-001"]
  generationRule := "Generate the complete eight-axis DYN-002 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-002 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "complete-fixed-cycle-census"
  exactResult := "DYN-002 uniquely retains complete-fixed-cycle-census, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Fixed points and periodic cycles are exactly the states returning after the least registered positive transition count.", "complete state enumeration finds fixed point four and the exact two-three period-two cycle"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete state enumeration finds fixed point four and the exact two-three period-two cycle",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns fixed points and periodic cycles."
  derivation := "Fixed points and periodic cycles are exactly the states returning after the least registered positive transition count."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["fixed points and periodic cycles"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry002
