import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry013
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 13
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-PATH-MERGING-013"
  title := "Path composition and predecessor merging"
  statement := "Path composition retains every predecessor, transition and phase label even when several paths share one observed image; the merged record determines the operational class."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-INTERFERENCE-CLASSES-012"]
  generationRule := "Generate the complete eight-axis QSTATEX-013 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-013 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "many-predecessor-one-image-phase-ledger"
  exactResult := "QSTATEX-013 uniquely retains many-predecessor-one-image-phase-ledger, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["Path composition retains every predecessor, transition and phase label even when several paths share one observed image; the merged record determines the operational class.", "Observation law: path_composition_predecessor_merging."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","path_composition_predecessor_merging",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns path composition and predecessor merging and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "Path composition retains every predecessor, transition and phase label even when several paths share one observed image; the merged record determines the operational class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["path composition and predecessor merging"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry013
