import SFT.MathematicsTranslation.QuantumAlgorithmFormsCommon
namespace SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry002
def slug := "QALGX"
def observed := QuantumAlgorithmOperations.observation 2
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QALGX-ORACLE-002"
  title := "Reversible oracle and query interface"
  statement := "An oracle query is a source-retaining reversible extension of a registered finite relation; its description, query count and target boundary remain explicit."
  dependencies := ["SFT-QUANTUM-GATEX-COMPLETENESS-022", "SFT-QUANTUM-ALGORITHMS-001", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-QUANTUM-QALGX-SPECIFICATION-001"]
  generationRule := "Generate the complete eight-axis QALGX-002 product before observation access."
  grammarBoundary := "Every positive finite QALGX-002 input, promise, path, query, output, resource row and registered measurement or comparison handoff."
  dimensions := dimensions "source-retaining-reversible-query-extension"
  exactResult := "QALGX-002 uniquely retains source-retaining-reversible-query-extension, complete algorithm custody, root forcing, post-registry execution and no extra rule."
  laws := ["An oracle query is a source-retaining reversible extension of a registered finite relation; its description, query count and target boundary remain explicit.", "Observation law: reversible_oracle."]
  inductionBase := "The least algorithm contains one registered input class, one reversible transition, one observation class and one complete resource row."
  inductionStep := "Adding one generated input, query, path or stage appends its exact execution, inverse, phase, outcome and resource rows without changing any previous identity."
  boundaryExclusions := ["no imported quantum algorithm, oracle, complex transform or speedup theorem selects the law", "host 0 denotes absence only and is not a numerical-zero state, resource or parameter", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled candidate grammar, hidden branch, target-selected survivor or ontic randomness", "no physical Hamiltonian, gap, schedule, device rate or probability is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-algorithm-execution","reversible_oracle",observed⟩, ⟨"complete-algorithm-census","Every declared input, path, query, result, control and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reversible oracle and query interface and forbids omission, duplicated ownership or a conventional algorithm premise."
  derivation := "An oracle query is a source-retaining reversible extension of a registered finite relation; its description, query count and target boundary remain explicit."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact algorithm execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite algorithm grammar. Physical devices and unrestricted asymptotic claims retain explicit downstream or frontier boundaries."
  correspondenceTerms := ["reversible oracle and query interface"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumAlgorithmForms.Entry002
