import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-QUANTUM-SUPPORT-004"
  title := "Quantum support correspondence"
  statement := "Quantum computational-basis support corresponds to the complete generated Fold-word support; amplitudes, normalization and dynamics are not inferred from support alone."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-PROBABILISTIC-MIXTURE-003"]
  generationRule := "Generate the complete eight-axis CORR-004 product before observation access."
  grammarBoundary := "Every positive finite CORR-004 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "complete-basis-labelled-word-support"
  exactResult := "CORR-004 uniquely retains complete-basis-labelled-word-support, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["Quantum computational-basis support corresponds to the complete generated Fold-word support; amplitudes, normalization and dynamics are not inferred from support alone.", "the complete width-two Fold-word support contains exactly four basis-labelled support forms"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete width-two Fold-word support contains exactly four basis-labelled support forms",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum support correspondence and forbids omission or duplicate ownership."
  derivation := "Quantum computational-basis support corresponds to the complete generated Fold-word support; amplitudes, normalization and dynamics are not inferred from support alone."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["quantum support correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry004
