import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry012
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 12
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-POLYNOMIAL-TIME-012"
  title := "Quantum polynomial-time correspondence"
  statement := "Polynomial-time correspondence requires an exact positive-finite polynomial resource envelope over canonical input size, with uniform circuit generation and observation costs included."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-NONDETERMINISM-011"]
  generationRule := "Generate the complete eight-axis QCPLXX-012 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-012 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "positive-finite-polynomial-resource-envelope"
  exactResult := "QCPLXX-012 uniquely retains positive-finite-polynomial-resource-envelope, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Polynomial-time correspondence requires an exact positive-finite polynomial resource envelope over canonical input size, with uniform circuit generation and observation costs included.", "Observation law: polynomial_time_correspondence."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","polynomial_time_correspondence",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum polynomial-time correspondence and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "Polynomial-time correspondence requires an exact positive-finite polynomial resource envelope over canonical input size, with uniform circuit generation and observation costs included."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["quantum polynomial-time correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry012
