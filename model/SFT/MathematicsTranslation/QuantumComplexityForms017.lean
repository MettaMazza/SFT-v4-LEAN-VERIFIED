import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry017
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 17
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-UNIFORMITY-017"
  title := "Quantum circuit-family uniformity"
  statement := "A circuit family is uniform only when one registered finite generator produces and verifies the circuit for every positive finite input size within its own declared resource bound."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-PARALLEL-016"]
  generationRule := "Generate the complete eight-axis QCPLXX-017 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-017 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "single-generator-for-every-input-size"
  exactResult := "QCPLXX-017 uniquely retains single-generator-for-every-input-size, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["A circuit family is uniform only when one registered finite generator produces and verifies the circuit for every positive finite input size within its own declared resource bound.", "Observation law: circuit_uniformity."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","circuit_uniformity",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum circuit-family uniformity and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "A circuit family is uniform only when one registered finite generator produces and verifies the circuit for every positive finite input size within its own declared resource bound."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["quantum circuit-family uniformity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry017
