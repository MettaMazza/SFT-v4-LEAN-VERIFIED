import SFT.MathematicsTranslation.QuantumGateFormsCommon
namespace SFT.MathematicsTranslation.QuantumGateForms.Entry007
def slug := "GATEX"
def observed := QuantumGateOperations.observation 7
def spec : LawSpec where
  claimId := "SFT-QUANTUM-GATEX-COMMUTATION-007"
  title := "Gate commutation and causal reordering"
  statement := "Two gates commute exactly when both causal orders produce the same word, phase and retained record on every generated input support row."
  dependencies := ["SFT-QUANTUM-QSTATEX-COMPLETENESS-028", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-UNIVERSALITY-001", "SFT-QUANTUM-GATEX-COMPOSITION-INVERSE-006"]
  generationRule := "Generate the complete eight-axis GATEX-007 product before observation access."
  grammarBoundary := "Every positive finite GATEX-007 support map, gate word, circuit trace, inverse, resource row and registered formal-to-physical boundary."
  dimensions := dimensions "complete-support-order-equivalence"
  exactResult := "GATEX-007 uniquely retains complete-support-order-equivalence, complete circuit custody, root forcing, post-registry execution and no extra rule."
  laws := ["Two gates commute exactly when both causal orders produce the same word, phase and retained record on every generated input support row.", "Observation law: gate_commutation."]
  inductionBase := "The least gate is a complete permutation of the two forced fibre labels with one exact inverse; the least circuit is one registered gate on one distinction."
  inductionStep := "Adding one generated wire, support word or gate appends its exact branchwise map, inverse, phase, record and resource rows while preserving every previous identity."
  boundaryExclusions := ["no imported unitary matrix, complex amplitude, circuit basis or universality theorem selects the law", "host 0 denotes absence only and is not a numerical-zero gate or state", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no sampled support, hidden branch, selected target or unregistered oracle", "no physical gap, timing, error rate or hardware result is inferred inside the formal circuit family", "no first failure retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-gate-circuit-execution","gate_commutation",observed⟩, ⟨"complete-gate-circuit-census","Every declared support row, causal gate, inverse, phase, observation and resource record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns gate commutation and causal reordering and forbids omission, duplicated ownership or a conventional gate premise."
  derivation := "Two gates commute exactly when both causal orders produce the same word, phase and retained record on every generated input support row."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact gate or circuit execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite gate/circuit grammar. Physical timing, gap, error and device performance remain downstream observations."
  correspondenceTerms := ["gate commutation and causal reordering"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumGateForms.Entry007
