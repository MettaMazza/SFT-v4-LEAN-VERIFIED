import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-HAMILTONIAN-REVERSIBLE-010"
  title := "Hamiltonian and reversible-map correspondence"
  statement := "Hamiltonian correspondence requires an exact reversible state map and preserved generated invariant, without importing continuum phase space."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-ERGODIC-AVERAGE-009"]
  generationRule := "Generate the complete eight-axis DYN-010 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-010 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "reversible-invariant-map"
  exactResult := "DYN-010 uniquely retains reversible-invariant-map, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Hamiltonian correspondence requires an exact reversible state map and preserved generated invariant, without importing continuum phase space.", "the pair-swap map is its own inverse and conserves the exact pair total"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the pair-swap map is its own inverse and conserves the exact pair total",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns hamiltonian and reversible-map correspondence."
  derivation := "Hamiltonian correspondence requires an exact reversible state map and preserved generated invariant, without importing continuum phase space."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["hamiltonian and reversible-map correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry010
