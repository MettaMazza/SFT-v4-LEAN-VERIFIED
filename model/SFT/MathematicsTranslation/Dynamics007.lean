import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-SYMBOLIC-SHIFT-007"
  title := "Symbolic dynamics and shift correspondence"
  statement := "Symbolic dynamics is exact transition over generated Fold words; shift correspondence retains symbol identity, word support and return depth."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-BIFURCATION-DISTINCTION-006"]
  generationRule := "Generate the complete eight-axis DYN-007 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-007 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "exact-word-shift-orbit"
  exactResult := "DYN-007 uniquely retains exact-word-shift-orbit, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Symbolic dynamics is exact transition over generated Fold words; shift correspondence retains symbol identity, word support and return depth.", "left shift of a four-label word preserves the complete label multiset and returns after four shifts"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","left shift of a four-label word preserves the complete label multiset and returns after four shifts",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns symbolic dynamics and shift correspondence."
  derivation := "Symbolic dynamics is exact transition over generated Fold words; shift correspondence retains symbol identity, word support and return depth."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["symbolic dynamics and shift correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry007
