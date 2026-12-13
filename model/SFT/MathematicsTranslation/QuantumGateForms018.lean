import SFT.MathematicsTranslation.QuantumGateFormsCommon
namespace SFT.MathematicsTranslation.QuantumGateForms.Entry018
def slug := "GATEX"
def observed := QuantumGateOperations.observation 18
def spec : LawSpec where
  claimId := "SFT-QUANTUM-GATEX-COMPILATION-018"
  title := "Circuit compilation and semantic preservation"
  statement := "Compilation is valid only when the generated target circuit reproduces the source circuit's complete support, phase, observation and retained-record semantics."
  dependencies := ["SFT-QUANTUM-QSTATEX-COMPLETENESS-028", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-UNIVERSALITY-001", "SFT-QUANTUM-GATEX-CIRCUIT-RESOURCES-017"]
  generationRule := "Generate the complete eight-axis GATEX-018 product before observation access."
  grammarBoundary := "Every positive finite GATEX-018 support map, gate word, circuit trace, inverse, resource row and registered formal-to-physical boundary."
  dimensions := dimensions "source-target-circuit-map-equivalence"
  exactResult := "GATEX-018 uniquely retains source-target-circuit-map-equivalence, complete circuit custody, root forcing, post-registry execution and no extra rule."
  laws := ["Compilation is valid only when the generated target circuit reproduces the source circuit's complete support, phase, observation and retained-record semantics.", "Observation law: semantics_preserving_compilation."]
  inductionBase := "The least gate is a complete permutation of the two forced fibre labels with one exact inverse; the least circuit is one registered gate on one distinction."
  inductionStep := "Adding one generated wire, support word or gate appends its exact branchwise map, inverse, phase, record and resource rows while preserving every previous identity."
  boundaryExclusions := ["no imported unitary matrix, complex amplitude, circuit basis or universality theorem selects the law", "host 0 denotes absence only and is not a numerical-zero gate or state", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no sampled support, hidden branch, selected target or unregistered oracle", "no physical gap, timing, error rate or hardware result is inferred inside the formal circuit family", "no first failure retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-gate-circuit-execution","semantics_preserving_compilation",observed⟩, ⟨"complete-gate-circuit-census","Every declared support row, causal gate, inverse, phase, observation and resource record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns circuit compilation and semantic preservation and forbids omission, duplicated ownership or a conventional gate premise."
  derivation := "Compilation is valid only when the generated target circuit reproduces the source circuit's complete support, phase, observation and retained-record semantics."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact gate or circuit execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite gate/circuit grammar. Physical timing, gap, error and device performance remain downstream observations."
  correspondenceTerms := ["circuit compilation and semantic preservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumGateForms.Entry018
