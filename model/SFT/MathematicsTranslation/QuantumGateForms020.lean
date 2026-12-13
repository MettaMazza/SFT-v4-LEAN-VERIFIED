import SFT.MathematicsTranslation.QuantumGateFormsCommon
namespace SFT.MathematicsTranslation.QuantumGateForms.Entry020
def slug := "GATEX"
def observed := QuantumGateOperations.observation 20
def spec : LawSpec where
  claimId := "SFT-QUANTUM-GATEX-ADIABATIC-BOUNDARY-020"
  title := "Adiabatic computation correspondence boundary"
  statement := "An adiabatic description corresponds to a circuit only through a registered positive-finite state path and terminal map; physical gap, timing and hardware success remain measured handoffs."
  dependencies := ["SFT-QUANTUM-QSTATEX-COMPLETENESS-028", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-UNIVERSALITY-001", "SFT-QUANTUM-GATEX-MEASUREMENT-BASED-019"]
  generationRule := "Generate the complete eight-axis GATEX-020 product before observation access."
  grammarBoundary := "Every positive finite GATEX-020 support map, gate word, circuit trace, inverse, resource row and registered formal-to-physical boundary."
  dimensions := dimensions "finite-state-path-terminal-map-correspondence"
  exactResult := "GATEX-020 uniquely retains finite-state-path-terminal-map-correspondence, complete circuit custody, root forcing, post-registry execution and no extra rule."
  laws := ["An adiabatic description corresponds to a circuit only through a registered positive-finite state path and terminal map; physical gap, timing and hardware success remain measured handoffs.", "Observation law: adiabatic_correspondence_boundary."]
  inductionBase := "The least gate is a complete permutation of the two forced fibre labels with one exact inverse; the least circuit is one registered gate on one distinction."
  inductionStep := "Adding one generated wire, support word or gate appends its exact branchwise map, inverse, phase, record and resource rows while preserving every previous identity."
  boundaryExclusions := ["no imported unitary matrix, complex amplitude, circuit basis or universality theorem selects the law", "host 0 denotes absence only and is not a numerical-zero gate or state", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no sampled support, hidden branch, selected target or unregistered oracle", "no physical gap, timing, error rate or hardware result is inferred inside the formal circuit family", "no first failure retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-gate-circuit-execution","adiabatic_correspondence_boundary",observed⟩, ⟨"complete-gate-circuit-census","Every declared support row, causal gate, inverse, phase, observation and resource record is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns adiabatic computation correspondence boundary and forbids omission, duplicated ownership or a conventional gate premise."
  derivation := "An adiabatic description corresponds to a circuit only through a registered positive-finite state path and terminal map; physical gap, timing and hardware success remain measured handoffs."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact gate or circuit execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite gate/circuit grammar. Physical timing, gap, error and device performance remain downstream observations."
  correspondenceTerms := ["adiabatic computation correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumGateForms.Entry020
