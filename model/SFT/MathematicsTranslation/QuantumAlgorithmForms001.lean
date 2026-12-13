import SFT.MathematicsTranslation.QuantumAlgorithmFormsCommon
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry001
def slug := "QALGX"
def observed := QuantumAlgorithmOperations.observation 1
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QALGX-SPECIFICATION-001"
  title := "Quantum algorithm specification and correctness trace"
  statement := "A quantum algorithm is a registered input and promise grammar, a complete reversible process, an observation rule and an exact correctness trace covering every declared input class."
  dependencies := ["SFT-QUANTUM-GATEX-COMPLETENESS-022", "SFT-QUANTUM-ALGORITHMS-001", "SFT-COMP-ALGX-COMPLETENESS-031"]
  generationRule := "Generate the complete eight-axis QALGX-001 product before observation access."
  grammarBoundary := "Every positive finite QALGX-001 input, promise, path, query, output, resource row and registered measurement or comparison handoff."
  dimensions := dimensions "input-promise-process-output-proof-trace"
  exactResult := "QALGX-001 uniquely retains input-promise-process-output-proof-trace, complete algorithm custody, root forcing, post-registry execution and no extra rule."
  laws := ["A quantum algorithm is a registered input and promise grammar, a complete reversible process, an observation rule and an exact correctness trace covering every declared input class.", "Observation law: algorithm_specification_trace."]
  inductionBase := "The least algorithm contains one registered input class, one reversible transition, one observation class and one complete resource row."
  inductionStep := "Adding one generated input, query, path or stage appends its exact execution, inverse, phase, outcome and resource rows without changing any previous identity."
  boundaryExclusions := ["no imported quantum algorithm, oracle, complex transform or speedup theorem selects the law", "host 0 denotes absence only and is not a numerical-zero state, resource or parameter", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled candidate grammar, hidden branch, target-selected survivor or ontic randomness", "no physical Hamiltonian, gap, schedule, device rate or probability is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-algorithm-execution","algorithm_specification_trace",observed⟩, ⟨"complete-algorithm-census","Every declared input, path, query, result, control and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum algorithm specification and correctness trace and forbids omission, duplicated ownership or a conventional algorithm premise."
  derivation := "A quantum algorithm is a registered input and promise grammar, a complete reversible process, an observation rule and an exact correctness trace covering every declared input class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact algorithm execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite algorithm grammar. Physical devices and unrestricted asymptotic claims retain explicit downstream or frontier boundaries."
  correspondenceTerms := ["quantum algorithm specification and correctness trace"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry001
