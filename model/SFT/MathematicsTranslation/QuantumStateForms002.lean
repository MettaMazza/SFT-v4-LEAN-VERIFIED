import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry002
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 2
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-REGISTER-SUPPORT-002"
  title := "Finite register and word-support construction"
  statement := "A positive finite register of width k is the complete generated set of length-k Fold words, with every word retained once and no completed-infinite carrier."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-INFORMATION-UNIT-001"]
  generationRule := "Generate the complete eight-axis QSTATEX-002 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-002 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "positive-finite-cartesian-word-support"
  exactResult := "QSTATEX-002 uniquely retains positive-finite-cartesian-word-support, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["A positive finite register of width k is the complete generated set of length-k Fold words, with every word retained once and no completed-infinite carrier.", "Observation law: finite_register_complete_words."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","finite_register_complete_words",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns finite register and word-support construction and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "A positive finite register of width k is the complete generated set of length-k Fold words, with every word retained once and no completed-infinite carrier."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["finite register and word-support construction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry002
