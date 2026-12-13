import SFT.MathematicsTranslation.QuantumComplexityFormsCommon
namespace SFT.MathematicsTranslation.QuantumComplexityForms.Entry004
def slug := "QCPLXX"
def observed := QuantumComplexityOperations.observation 4
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCPLXX-RECORD-RESOURCE-004"
  title := "Ancilla, measurement and retained-record resource"
  statement := "Ancilla support, observations, classical outcome records and inverse-history custody are separately counted resources and cannot be discarded from a comparison."
  dependencies := ["SFT-QUANTUM-QALGX-COMPLETENESS-030", "SFT-QUANTUM-COMPLEXITY-001", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-QUANTUM-QCPLXX-BRANCH-SUPPORT-003"]
  generationRule := "Generate the complete eight-axis QCPLXX-004 product before observation access."
  grammarBoundary := "Every positive finite QCPLXX-004 input, execution, resource, decision, comparison and registered finite-to-asymptotic or physical boundary."
  dimensions := dimensions "separate-ancilla-observation-record-costs"
  exactResult := "QCPLXX-004 uniquely retains separate-ancilla-observation-record-costs, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Ancilla support, observations, classical outcome records and inverse-history custody are separately counted resources and cannot be discarded from a comparison.", "Observation law: ancilla_measurement_record."]
  inductionBase := "The least complexity instance contains one canonical positive-finite input, one complete execution, one decision observation and one full resource vector."
  inductionStep := "Adding one generated input size, branch, witness, round or resource row extends the exact ledger and preserves every previous identity and comparison boundary."
  boundaryExclusions := ["no imported complexity class, stochastic error premise, asymptotic theorem or lower bound selects the law", "host 0 denotes absence only and is not a numerical-zero input, resource or probability", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no mismatched problem grammar, hidden cost, sampled case or target-selected comparison", "no physical device performance is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-complexity-execution","ancilla_measurement_record",observed⟩, ⟨"complete-resource-census","Every declared input, execution, decision, favorable/adverse case and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns ancilla, measurement and retained-record resource and forbids omission, duplicated ownership or a conventional complexity premise."
  derivation := "Ancilla support, observations, classical outcome records and inverse-history custody are separately counted resources and cannot be discarded from a comparison."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact complexity execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite complexity grammar. Unrestricted asymptotic and physical-device conclusions require their separately forced evidence."
  correspondenceTerms := ["ancilla, measurement and retained-record resource"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumComplexityForms.Entry004
