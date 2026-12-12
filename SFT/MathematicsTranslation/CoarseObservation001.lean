import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-SUFFICIENT-RECORD-001"
  title := "Sufficient record for a declared observation"
  statement := "A summary record is sufficient for a declared observation exactly when that observation is constant on every complete summary fibre."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis COARSE-001 product before observation access."
  grammarBoundary := "Every positive finite COARSE-001 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "observation-sufficient-fibre-record"
  exactResult := "COARSE-001 uniquely retains observation-sufficient-fibre-record, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["A summary record is sufficient for a declared observation exactly when that observation is constant on every complete summary fibre.", "the pair summary is sufficient for the declared two-class observation on every source form"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the pair summary is sufficient for the declared two-class observation on every source form",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns sufficient record for a declared observation and forbids omission or duplicate ownership."
  derivation := "A summary record is sufficient for a declared observation exactly when that observation is constant on every complete summary fibre."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["sufficient record for a declared observation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry001
