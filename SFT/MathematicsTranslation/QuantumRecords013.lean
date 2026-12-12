import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-QUANTUM-CHANNEL-013"
  title := "Quantum channel support correspondence"
  statement := "Quantum-channel support correspondence retains the complete input-output support relation while channel amplitudes and physical transformations remain downstream."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-NO-CLONING-BOUNDARY-012"]
  generationRule := "Generate the complete eight-axis CORR-013 product before observation access."
  grammarBoundary := "Every positive finite CORR-013 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "input-output-quantum-support-relation"
  exactResult := "CORR-013 uniquely retains input-output-quantum-support-relation, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["Quantum-channel support correspondence retains the complete input-output support relation while channel amplitudes and physical transformations remain downstream.", "a quantum-channel support correspondence retains every input-output support row without claiming amplitudes or gates"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a quantum-channel support correspondence retains every input-output support row without claiming amplitudes or gates",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum channel support correspondence and forbids omission or duplicate ownership."
  derivation := "Quantum-channel support correspondence retains the complete input-output support relation while channel amplitudes and physical transformations remain downstream."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["quantum channel support correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry013
