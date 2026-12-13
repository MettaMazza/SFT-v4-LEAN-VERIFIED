import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry004
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 4
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-PREPARATION-004"
  title := "State preparation and provenance"
  statement := "Preparation is a registered reversible process from a named source state to canonical support, retaining every transition and phase-label provenance row."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-STATE-IDENTITY-003"]
  generationRule := "Generate the complete eight-axis QSTATEX-004 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-004 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "source-bound-preparation-trace"
  exactResult := "QSTATEX-004 uniquely retains source-bound-preparation-trace, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["Preparation is a registered reversible process from a named source state to canonical support, retaining every transition and phase-label provenance row.", "Observation law: state_preparation_provenance."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","state_preparation_provenance",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns state preparation and provenance and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "Preparation is a registered reversible process from a named source state to canonical support, retaining every transition and phase-label provenance row."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["state preparation and provenance"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry004
