import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry021
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 21
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-REDUCED-OBSERVATION-021"
  title := "Reduced observation and retained environment record"
  statement := "Reduced observation projects the declared subsystem while retaining the complementary environment and full joint source record needed for reconstruction."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-PURIFICATION-020"]
  generationRule := "Generate the complete eight-axis QSTATEX-021 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-021 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "projected-observation-with-joint-custody"
  exactResult := "QSTATEX-021 uniquely retains projected-observation-with-joint-custody, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["Reduced observation projects the declared subsystem while retaining the complementary environment and full joint source record needed for reconstruction.", "Observation law: reduced_observation_environment_record."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","reduced_observation_environment_record",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reduced observation and retained environment record and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "Reduced observation projects the declared subsystem while retaining the complementary environment and full joint source record needed for reconstruction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["reduced observation and retained environment record"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry021
