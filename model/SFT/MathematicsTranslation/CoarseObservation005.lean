import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-REFINEMENT-ORDER-005"
  title := "Refinement and abstraction order"
  statement := "One information organization refines another exactly when each fine cell lies wholly inside one coarse cell; composition preserves this abstraction order."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-PARTITION-004"]
  generationRule := "Generate the complete eight-axis COARSE-005 product before observation access."
  grammarBoundary := "Every positive finite COARSE-005 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "partition-refinement-order"
  exactResult := "COARSE-005 uniquely retains partition-refinement-order, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["One information organization refines another exactly when each fine cell lies wholly inside one coarse cell; composition preserves this abstraction order.", "the four-cell identity partition refines the two-cell pair partition, which refines the one-cell terminal partition"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-cell identity partition refines the two-cell pair partition, which refines the one-cell terminal partition",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns refinement and abstraction order and forbids omission or duplicate ownership."
  derivation := "One information organization refines another exactly when each fine cell lies wholly inside one coarse cell; composition preserves this abstraction order."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["refinement and abstraction order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry005
