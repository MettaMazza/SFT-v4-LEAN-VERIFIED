import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-PROBABILISTIC-MIXTURE-003"
  title := "Probabilistic mixture as hidden-support description"
  statement := "A mixture description retains a complete source-labelled alternative support while its declared public observation closes the source label; weights require a separately registered measure."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-DETERMINISTIC-PROBABILITY-002"]
  generationRule := "Generate the complete eight-axis CORR-003 product before observation access."
  grammarBoundary := "Every positive finite CORR-003 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "hidden-source-support-mixture"
  exactResult := "CORR-003 uniquely retains hidden-source-support-mixture, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["A mixture description retains a complete source-labelled alternative support while its declared public observation closes the source label; weights require a separately registered measure.", "a hidden two-source mixture retains both exact source alternatives while the public observation closes their source label"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a hidden two-source mixture retains both exact source alternatives while the public observation closes their source label",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns probabilistic mixture as hidden-support description and forbids omission or duplicate ownership."
  derivation := "A mixture description retains a complete source-labelled alternative support while its declared public observation closes the source label; weights require a separately registered measure."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["probabilistic mixture as hidden-support description"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry003
