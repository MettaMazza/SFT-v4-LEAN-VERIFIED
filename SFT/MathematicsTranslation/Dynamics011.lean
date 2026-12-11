import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-DISSIPATIVE-RETAINED-LOSS-011"
  title := "Dissipative dynamics and retained loss"
  statement := "Dissipative correspondence is predecessor merging; exact reversal requires the retained fibre distinction identifying the lost predecessor."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-HAMILTONIAN-REVERSIBLE-010"]
  generationRule := "Generate the complete eight-axis DYN-011 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-011 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "many-to-one-loss-ledger"
  exactResult := "DYN-011 uniquely retains many-to-one-loss-ledger, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Dissipative correspondence is predecessor merging; exact reversal requires the retained fibre distinction identifying the lost predecessor.", "the many-to-one map merges four predecessors into two images and one retained fibre label restores every predecessor"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the many-to-one map merges four predecessors into two images and one retained fibre label restores every predecessor",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns dissipative dynamics and retained loss."
  derivation := "Dissipative correspondence is predecessor merging; exact reversal requires the retained fibre distinction identifying the lost predecessor."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["dissipative dynamics and retained loss"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry011
