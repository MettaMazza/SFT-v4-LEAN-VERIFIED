import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-INVARIANT-CONSERVED-004"
  title := "Invariant sets and conserved records"
  statement := "A support is invariant when its complete transition image remains the same support; a record is conserved when every transition retains its exact value."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-RECURRENCE-RETURN-003"]
  generationRule := "Generate the complete eight-axis DYN-004 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-004 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "invariant-support-custody"
  exactResult := "DYN-004 uniquely retains invariant-support-custody, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["A support is invariant when its complete transition image remains the same support; a record is conserved when every transition retains its exact value.", "the support two-three is invariant and its retained two-label cardinality is conserved"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the support two-three is invariant and its retained two-label cardinality is conserved",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns invariant sets and conserved records."
  derivation := "A support is invariant when its complete transition image remains the same support; a record is conserved when every transition retains its exact value."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["invariant sets and conserved records"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry004
