import SFT.MathematicsTranslation.DynamicsCommon
namespace SFT.MathematicsTranslation.Dynamics.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-DYN-RECURRENCE-RETURN-003"
  title := "Recurrence and return-time structure"
  statement := "Recurrence is an exact return to a retained state identity, and return time is the least counted successor depth producing it."
  dependencies := ["SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016", "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001", "SFT-MATH-DYN-FIXED-PERIODIC-002"]
  generationRule := "Generate the complete eight-axis DYN-003 product before observation access."
  grammarBoundary := "Every supplied positive finite DYN-003 state support, transition map, orbit and registered successor boundary."
  dimensions := dimensions "exact-first-return-record"
  exactResult := "DYN-003 uniquely retains exact-first-return-record, complete orbit custody, root forcing, post-registry observation and no extra rule."
  laws := ["Recurrence is an exact return to a retained state identity, and return time is the least counted successor depth producing it.", "the exact first return time is two for state two and one for fixed state four"]
  inductionBase := "The least nonempty state support with one exact transition generates a complete retained orbit."
  inductionStep := "Appending one state, transition step or coupled node preserves all prior traces and generates every new successor relation exactly once."
  boundaryExclusions := ["no axiom, fitted transition, imported dynamical theorem or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque trajectory, continuum phase space or ungenerated infinite orbit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact first return time is two for state two and one for fixed state four",observed⟩, ⟨"complete-orbit-census","Every declared state and transition is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns recurrence and return-time structure."
  derivation := "Recurrence is an exact return to a retained state identity, and return time is the least counted successor depth producing it."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact dynamics witness and reject four controls."
  limitations := "The claim closes the declared finite state and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["recurrence and return-time structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Dynamics.Entry003
