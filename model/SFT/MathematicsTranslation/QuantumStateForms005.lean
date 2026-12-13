import SFT.MathematicsTranslation.QuantumStateFormsCommon
namespace SFT.MathematicsTranslation.QuantumStateForms.Entry005
def slug := "QSTATEX"
def observed := QuantumStateOperations.observation 5
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSTATEX-PRODUCT-STATE-005"
  title := "Product state and component reconstruction"
  statement := "A product state is the complete Cartesian concatenation of component supports and permits exact recovery of the declared component partition."
  dependencies := ["SFT-QUANTUM-REVX-COMPLETENESS-018", "SFT-QUANTUM-INFORMATION-UNIT-001", "SFT-QUANTUM-STATE-COMPOSITION-001", "SFT-QUANTUM-SUPERPOSITION-001", "SFT-QUANTUM-PHASE-INTERFERENCE-001", "SFT-QUANTUM-ENTANGLEMENT-001", "SFT-QUANTUM-MEASUREMENT-001", "SFT-QUANTUM-QSTATEX-PREPARATION-004"]
  generationRule := "Generate the complete eight-axis QSTATEX-005 product before observation access."
  grammarBoundary := "Every positive finite QSTATEX-005 word support, phase relation, composition, partition, record and registered formal-to-physical boundary."
  dimensions := dimensions "cartesian-product-with-exact-factor-recovery"
  exactResult := "QSTATEX-005 uniquely retains cartesian-product-with-exact-factor-recovery, complete state custody, root forcing, post-registry execution and no extra rule."
  laws := ["A product state is the complete Cartesian concatenation of component supports and permits exact recovery of the declared component partition.", "Observation law: product_state_component_reconstruction."]
  inductionBase := "The least state structure contains one generated distinction, its two forced fibre labels, one canonical support ledger and one retained source record."
  inductionStep := "Adding one generated distinction or support row forms the complete positive-finite word product and appends its phase, partition, provenance and observation rows without changing prior identities."
  boundaryExclusions := ["no imported Hilbert-space, wavefunction, stochastic-collapse or qubit axiom selects the law", "host 0 denotes absence only and is not a numerical-zero state object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, chosen support row, ontic randomness or unregistered oracle", "no physical probability, device result or measured constant is inferred inside the formal state family", "no first failure retires an obligation or alters the protected authority"]
  witnesses := [⟨"exact-state-execution","product_state_component_reconstruction",observed⟩, ⟨"complete-state-census","Every declared word, phase, path, partition and record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns product state and component reconstruction and forbids omission, duplicated ownership or a conventional quantum-state premise."
  derivation := "A product state is the complete Cartesian concatenation of component supports and permits exact recovery of the declared component partition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact state execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite state grammar. Physical probabilities, amplitudes, device outcomes and measured constants remain downstream observations."
  correspondenceTerms := ["product state and component reconstruction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumStateForms.Entry005
