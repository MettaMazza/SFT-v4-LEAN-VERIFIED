import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-STABILITY-ATTRACTION-005"
  title := "Stability and attraction correspondence"
  statement := "Stability and attraction correspondence is an exact successor bound on held state separation throughout the generated orbit family."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-INVARIANT-CONSERVED-004"]
  generationRule := "Generate the complete eight-axis DYN-005 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-005 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "exact-distance-contraction"
  exactResult := "DYN-005 uniquely retains exact-distance-contraction, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Stability and attraction correspondence is an exact successor bound on held state separation throughout the generated orbit family.", "the attraction map x-to-x-plus-one over two halves every exact held distance to fixed carrier one"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the attraction map x-to-x-plus-one over two halves every exact held distance to fixed carrier one",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns stability and attraction correspondence."
  derivation := "Stability and attraction correspondence is an exact successor bound on held state separation throughout the generated orbit family."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["stability and attraction correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry005
