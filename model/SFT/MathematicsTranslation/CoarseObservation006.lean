import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-LOSS-LEDGER-006"
  title := "Loss ledger for aggregation"
  statement := "The loss ledger is the complete set of previously distinguishable source pairs mapped into one aggregate, retaining their source identities rather than reporting only a scalar loss."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-REFINEMENT-ORDER-005"]
  generationRule := "Generate the complete eight-axis COARSE-006 product before observation access."
  grammarBoundary := "Every positive finite COARSE-006 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "complete-closed-pair-ledger"
  exactResult := "COARSE-006 uniquely retains complete-closed-pair-ledger, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["The loss ledger is the complete set of previously distinguishable source pairs mapped into one aggregate, retaining their source identities rather than reporting only a scalar loss.", "aggregation closes exactly the two within-pair source distinctions and retains every closed pair in the loss ledger"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","aggregation closes exactly the two within-pair source distinctions and retains every closed pair in the loss ledger",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns loss ledger for aggregation and forbids omission or duplicate ownership."
  derivation := "The loss ledger is the complete set of previously distinguishable source pairs mapped into one aggregate, retaining their source identities rather than reporting only a scalar loss."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["loss ledger for aggregation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry006
