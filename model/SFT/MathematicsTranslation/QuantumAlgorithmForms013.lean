import SFT.MathematicsTranslation.QuantumAlgorithmFormsCommon
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry013
def slug := "QALGX"
def observed := QuantumAlgorithmOperations.observation 13
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QALGX-WALK-013"
  title := "Quantum walk state and transition law"
  statement := "A quantum walk is complete vertex-support with reversible edge transitions, held path-phase labels and one branchwise trace per generated path."
  dependencies := ["SFT-QUANTUM-GATEX-COMPLETENESS-022", "SFT-QUANTUM-ALGORITHMS-001", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-QUANTUM-QALGX-AMPLITUDE-ESTIMATION-012"]
  generationRule := "Generate the complete eight-axis QALGX-013 product before observation access."
  grammarBoundary := "Every positive finite QALGX-013 input, promise, path, query, output, resource row and registered measurement or comparison handoff."
  dimensions := dimensions "vertex-edge-phase-reversible-walk"
  exactResult := "QALGX-013 uniquely retains vertex-edge-phase-reversible-walk, complete algorithm custody, root forcing, post-registry execution and no extra rule."
  laws := ["A quantum walk is complete vertex-support with reversible edge transitions, held path-phase labels and one branchwise trace per generated path.", "Observation law: quantum_walk."]
  inductionBase := "The least algorithm contains one registered input class, one reversible transition, one observation class and one complete resource row."
  inductionStep := "Adding one generated input, query, path or stage appends its exact execution, inverse, phase, outcome and resource rows without changing any previous identity."
  boundaryExclusions := ["no imported quantum algorithm, oracle, complex transform or speedup theorem selects the law", "host 0 denotes absence only and is not a numerical-zero state, resource or parameter", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled candidate grammar, hidden branch, target-selected survivor or ontic randomness", "no physical Hamiltonian, gap, schedule, device rate or probability is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-algorithm-execution","quantum_walk",observed⟩, ⟨"complete-algorithm-census","Every declared input, path, query, result, control and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum walk state and transition law and forbids omission, duplicated ownership or a conventional algorithm premise."
  derivation := "A quantum walk is complete vertex-support with reversible edge transitions, held path-phase labels and one branchwise trace per generated path."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact algorithm execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite algorithm grammar. Physical devices and unrestricted asymptotic claims retain explicit downstream or frontier boundaries."
  correspondenceTerms := ["quantum walk state and transition law"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry013
