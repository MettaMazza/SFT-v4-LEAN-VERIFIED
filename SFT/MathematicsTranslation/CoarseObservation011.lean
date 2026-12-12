import SFT.MathematicsTranslation.CoarseObservationCommon
namespace SFT.MathematicsTranslation.CoarseObservation.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-COARSE-REVERSIBILITY-011"
  title := "Coarse-graining reversibility condition"
  statement := "A coarse-graining is reversible from its output alone exactly when every image fibre is singleton; non-singleton fibres require retained source labels."
  dependencies := ["SFT-INFO-REL-COMPLETENESS-014", "SFT-INFO-COARSE-COMPOSITION-010"]
  generationRule := "Generate the complete eight-axis COARSE-011 product before observation access."
  grammarBoundary := "Every positive finite COARSE-011 source, partition, target class, loss row, reconstruction fibre and registered successor boundary."
  dimensions := dimensions "singleton-fibre-reversibility"
  exactResult := "COARSE-011 uniquely retains singleton-fibre-reversibility, complete coarsening custody, root forcing, post-registry observation and no extra rule."
  laws := ["A coarse-graining is reversible from its output alone exactly when every image fibre is singleton; non-singleton fibres require retained source labels.", "identity coarse-graining has singleton fibres and an exact inverse while the pair map has two-member fibres and cannot invert alone"]
  inductionBase := "The least summary has one source, one singleton fibre, identity observation and structural empty-One loss ledger."
  inductionStep := "Appending one source, summary label, observation class or stage preserves prior fibres and generates every new partition and loss row exactly once."
  boundaryExclusions := ["no axiom, imported statistic, stochastic distribution or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden source, chosen feature score, fitted bottleneck weight or unrecorded closed pair", "no semantic, learning or physical criterion imported into this information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","identity coarse-graining has singleton fibres and an exact inverse while the pair map has two-member fibres and cannot invert alone",observed⟩, ⟨"complete-coarsening-census","Every source, partition cell, target distinction, closed pair and reconstruction fibre is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns coarse-graining reversibility condition and forbids omission or duplicate ownership."
  derivation := "A coarse-graining is reversible from its output alone exactly when every image fibre is singleton; non-singleton fibres require retained source labels."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coarse-graining witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite partition grammar; semantic, stochastic and unregistered infinite-support criteria remain explicit boundaries."
  correspondenceTerms := ["coarse-graining reversibility condition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CoarseObservation.Entry011
