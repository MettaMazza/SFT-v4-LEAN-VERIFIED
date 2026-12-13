import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry015
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 15
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-SPACE-015"
  title := "Quantum space complexity"
  statement := "Quantum space is the maximum simultaneous canonical register, branch-support, phase, ancilla and retained-record width across the execution."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-INTERACTIVE-PROOF-014"]
  generationRule := "Generate the complete eight-axis QCPLXX-015 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-015 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "maximum-live-support-record-width"
  exactResult := "QCPLXX-015 uniquely retains maximum-live-support-record-width, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Quantum space is the maximum simultaneous canonical register, branch-support, phase, ancilla and retained-record width across the execution.", "Observation law: space_complexity."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","space_complexity",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum space complexity and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "Quantum space is the maximum simultaneous canonical register, branch-support, phase, ancilla and retained-record width across the execution."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["quantum space complexity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry015
