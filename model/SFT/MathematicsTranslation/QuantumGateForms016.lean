import SFT.MathematicsTranslation.QuantumGateFormsCommon
namespace SFT.MathematicsTranslation.QuantumGateForms.Entry016
def slug := "GATEX"
def observed := QuantumGateOperations.observation 16
def spec : LawSpec where
  claimId := "SFT-QUANTUM-GATEX-LOCAL-DECOMPOSITION-016"
  title := "Circuit decomposition into local transformations"
  statement := "A circuit decomposition replaces a finite-support transformation with local reversible and controlled transformations whose complete composed map is identical."
  dependencies := ["SFT-QUANTUM-QSTATEX-COMPLETENESS-028", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-UNIVERSALITY-001", "SFT-QUANTUM-GATEX-CIRCUIT-EQUIVALENCE-015"]
  generationRule := "Generate the complete eight-axis GATEX-016 product before observation access."
  grammarBoundary := "Every positive finite GATEX-016 support map, gate word, circuit trace, inverse, resource row and registered formal-to-physical boundary."
  dimensions := dimensions "finite-local-gate-causal-decomposition"
  exactResult := "GATEX-016 uniquely retains finite-local-gate-causal-decomposition, complete circuit custody, root forcing, post-registry execution and no extra rule."
  laws := ["A circuit decomposition replaces a finite-support transformation with local reversible and controlled transformations whose complete composed map is identical.", "Observation law: local_transformation_decomposition."]
  inductionBase := "The least gate is a complete permutation of the two forced fibre labels with one exact inverse; the least circuit is one registered gate on one distinction."
  inductionStep := "Adding one generated wire, support word or gate appends its exact branchwise map, inverse, phase, record and resource rows while preserving every previous identity."
  boundaryExclusions := ["no imported unitary matrix, complex amplitude, circuit basis or universality theorem selects the law", "host 0 denotes absence only and is not a numerical-zero gate or state", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no sampled support, hidden branch, selected target or unregistered oracle", "no physical gap, timing, error rate or hardware result is inferred inside the formal circuit family", "no first failure retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-gate-circuit-execution","local_transformation_decomposition",observed⟩, ⟨"complete-gate-circuit-census","Every declared support row, causal gate, inverse, phase, observation and resource record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns circuit decomposition into local transformations and forbids omission, duplicated ownership or a conventional gate premise."
  derivation := "A circuit decomposition replaces a finite-support transformation with local reversible and controlled transformations whose complete composed map is identical."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact gate or circuit execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite gate/circuit grammar. Physical timing, gap, error and device performance remain downstream observations."
  correspondenceTerms := ["circuit decomposition into local transformations"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumGateForms.Entry016
