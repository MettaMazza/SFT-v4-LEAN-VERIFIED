import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-EXACT-SENSITIVITY-008"
  title := "Chaos through exact sensitivity witnesses"
  statement := "Sensitivity is witnessed when one retained distinction outside the current observation class becomes observable after a counted transition depth."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-SYMBOLIC-SHIFT-007"]
  generationRule := "Generate the complete eight-axis DYN-008 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-008 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "finite-shift-sensitivity"
  exactResult := "DYN-008 uniquely retains finite-shift-sensitivity, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sensitivity is witnessed when one retained distinction outside the current observation class becomes observable after a counted transition depth.", "two words differing only at the last label become distinguished at the first observed coordinate after three exact shifts"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two words differing only at the last label become distinguished at the first observed coordinate after three exact shifts",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns chaos through exact sensitivity witnesses."
  derivation := "Sensitivity is witnessed when one retained distinction outside the current observation class becomes observable after a counted transition depth."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["chaos through exact sensitivity witnesses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry008
