import SFT.MathematicsTranslation.QuantumAlgorithmFormsCommon
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry005
def slug := "QALGX"
def observed := QuantumAlgorithmOperations.observation 5
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QALGX-PHASE-ESTIMATION-005"
  title := "Phase estimation correspondence"
  statement := "Phase estimation recovers the least repeated held phase-label period over complete finite support with an exact enclosure when the declared resolution is insufficient."
  dependencies := ["SFT-QUANTUM-GATEX-COMPLETENESS-022", "SFT-QUANTUM-ALGORITHMS-001", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-QUANTUM-QALGX-FOURIER-004"]
  generationRule := "Generate the complete eight-axis QALGX-005 product before observation access."
  grammarBoundary := "Every positive finite QALGX-005 input, promise, path, query, output, resource row and registered measurement or comparison handoff."
  dimensions := dimensions "finite-period-phase-label-recovery"
  exactResult := "QALGX-005 uniquely retains finite-period-phase-label-recovery, complete algorithm custody, root forcing, post-registry execution and no extra rule."
  laws := ["Phase estimation recovers the least repeated held phase-label period over complete finite support with an exact enclosure when the declared resolution is insufficient.", "Observation law: phase_estimation."]
  inductionBase := "The least algorithm contains one registered input class, one reversible transition, one observation class and one complete resource row."
  inductionStep := "Adding one generated input, query, path or stage appends its exact execution, inverse, phase, outcome and resource rows without changing any previous identity."
  boundaryExclusions := ["no imported quantum algorithm, oracle, complex transform or speedup theorem selects the law", "host 0 denotes absence only and is not a numerical-zero state, resource or parameter", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled candidate grammar, hidden branch, target-selected survivor or ontic randomness", "no physical Hamiltonian, gap, schedule, device rate or probability is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-algorithm-execution","phase_estimation",observed⟩, ⟨"complete-algorithm-census","Every declared input, path, query, result, control and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns phase estimation correspondence and forbids omission, duplicated ownership or a conventional algorithm premise."
  derivation := "Phase estimation recovers the least repeated held phase-label period over complete finite support with an exact enclosure when the declared resolution is insufficient."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact algorithm execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite algorithm grammar. Physical devices and unrestricted asymptotic claims retain explicit downstream or frontier boundaries."
  correspondenceTerms := ["phase estimation correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry005
