import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry006
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 6
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-JOINT-MARGINAL-006"
  title := "Joint state and marginal support"
  statement := "A joint state is canonical support over concatenated words; a marginal support is the exact distinct projection at a declared partition while the complete joint record remains retained."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-PRODUCT-STATE-005"]
  generationRule := "Generate the complete eight-axis QSTATEX-006 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-006 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "joint-words-and-projected-support"
  exactResult := "QSTATEX-006 uniquely retains joint-words-and-projected-support, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["A joint state is canonical support over concatenated words; a marginal support is the exact distinct projection at a declared partition while the complete joint record remains retained.", "Observation law: joint_state_marginals."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","joint_state_marginals",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns joint state and marginal support and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "A joint state is canonical support over concatenated words; a marginal support is the exact distinct projection at a declared partition while the complete joint record remains retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["joint state and marginal support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry006
