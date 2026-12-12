import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-STATE-LUMPING-008"
  title := "State aggregation and exact lumping"
  statement := "State aggregation is exactly lumpable when all states in each aggregate have identical successor-aggregate support, forcing a well-defined quotient transition."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-FEATURE-SELECTION-007"]
  generationRule := "Generate the complete eight-axis COARSE-008 product before observation access."
  grammarBoundary := "Every positive finite COARSE-008 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "transition-consistent-state-lumping"
  exactResult := "COARSE-008 uniquely retains transition-consistent-state-lumping, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["State aggregation is exactly lumpable when all states in each aggregate have identical successor-aggregate support, forcing a well-defined quotient transition.", "each state in a declared aggregate transitions into the same aggregate, forcing an exact two-state quotient"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","each state in a declared aggregate transitions into the same aggregate, forcing an exact two-state quotient",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns state aggregation and exact lumping and forbids omission or duplicate ownership."
  derivation := "State aggregation is exactly lumpable when all states in each aggregate have identical successor-aggregate support, forcing a well-defined quotient transition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["state aggregation and exact lumping"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry008
