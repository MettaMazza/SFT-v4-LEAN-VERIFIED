import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-MINIMAL-SUFFICIENT-002"
  title := "Minimal sufficient record"
  statement := "A minimal sufficient record is a sufficient partition for which every strictly coarser generated partition closes at least one declared observation distinction."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-SUFFICIENT-RECORD-001"]
  generationRule := "Generate the complete eight-axis COARSE-002 product before observation access."
  grammarBoundary := "Every positive finite COARSE-002 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "least-sufficient-partition"
  exactResult := "COARSE-002 uniquely retains least-sufficient-partition, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["A minimal sufficient record is a sufficient partition for which every strictly coarser generated partition closes at least one declared observation distinction.", "the two-class pair summary is sufficient while the one-class summary is not, fixing the least admissible class count"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two-class pair summary is sufficient while the one-class summary is not, fixing the least admissible class count",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns minimal sufficient record and forbids omission or duplicate ownership."
  derivation := "A minimal sufficient record is a sufficient partition for which every strictly coarser generated partition closes at least one declared observation distinction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["minimal sufficient record"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry002
