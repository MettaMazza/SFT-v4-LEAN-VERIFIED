import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry022
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 22
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-ADVANTAGE-022"
  title := "Quantum advantage and separation certificate"
  statement := "Quantum advantage requires a strict resource-vector separation for the same problem grammar, correctness condition, representation and observation boundary, with both algorithms executed or bounded."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-CLASSICAL-SIMULATION-021"]
  generationRule := "Generate the complete eight-axis QCPLXX-022 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-022 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "same-problem-strict-resource-separation"
  exactResult := "QCPLXX-022 uniquely retains same-problem-strict-resource-separation, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Quantum advantage requires a strict resource-vector separation for the same problem grammar, correctness condition, representation and observation boundary, with both algorithms executed or bounded.", "Observation law: advantage_separation."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","advantage_separation",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum advantage and separation certificate and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "Quantum advantage requires a strict resource-vector separation for the same problem grammar, correctness condition, representation and observation boundary, with both algorithms executed or bounded."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["quantum advantage and separation certificate"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry022
