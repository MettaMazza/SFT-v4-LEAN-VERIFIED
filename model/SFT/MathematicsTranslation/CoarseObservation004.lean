import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-PARTITION-004"
  title := "Coarse-graining partition structure"
  statement := "Every coarse map forces a disjoint exhaustive partition of the source support by equal images, with no source omitted or duplicated."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-BOTTLENECK-003"]
  generationRule := "Generate the complete eight-axis COARSE-004 product before observation access."
  grammarBoundary := "Every positive finite COARSE-004 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "complete-disjoint-exhaustive-partition"
  exactResult := "COARSE-004 uniquely retains complete-disjoint-exhaustive-partition, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["Every coarse map forces a disjoint exhaustive partition of the source support by equal images, with no source omitted or duplicated.", "the coarse map induces exactly two disjoint exhaustive partition cells"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the coarse map induces exactly two disjoint exhaustive partition cells",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns coarse-graining partition structure and forbids omission or duplicate ownership."
  derivation := "Every coarse map forces a disjoint exhaustive partition of the source support by equal images, with no source omitted or duplicated."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["coarse-graining partition structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry004
