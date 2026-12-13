import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry002
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 2
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-GATE-DEPTH-002"
  title := "Gate count and circuit-depth resource"
  statement := "Gate count enumerates executed gate instances while depth counts the longest causal layer chain; neither may silently substitute for the other."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-INPUT-SIZE-001"]
  generationRule := "Generate the complete eight-axis QCPLXX-002 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-002 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "separate-gate-count-and-causal-depth"
  exactResult := "QCPLXX-002 uniquely retains separate-gate-count-and-causal-depth, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Gate count enumerates executed gate instances while depth counts the longest causal layer chain; neither may silently substitute for the other.", "Observation law: gate_depth."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","gate_depth",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns gate count and circuit-depth resource and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "Gate count enumerates executed gate instances while depth counts the longest causal layer chain; neither may silently substitute for the other."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["gate count and circuit-depth resource"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry002
