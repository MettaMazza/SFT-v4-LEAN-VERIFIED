import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-MEASUREMENT-SUPPORT-009"
  title := "Measurement support and record correspondence"
  statement := "Measurement-support correspondence is a declared partition of state support into observation classes plus an exact retained outcome record."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-PHASE-HANDOFF-008"]
  generationRule := "Generate the complete eight-axis CORR-009 product before observation access."
  grammarBoundary := "Every positive finite CORR-009 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "support-partition-outcome-record"
  exactResult := "CORR-009 uniquely retains support-partition-outcome-record, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["Measurement-support correspondence is a declared partition of state support into observation classes plus an exact retained outcome record.", "measurement maps four support words into two observation classes and retains one exact outcome record per observed word"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","measurement maps four support words into two observation classes and retains one exact outcome record per observed word",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns measurement support and record correspondence and forbids omission or duplicate ownership."
  derivation := "Measurement-support correspondence is a declared partition of state support into observation classes plus an exact retained outcome record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["measurement support and record correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry009
