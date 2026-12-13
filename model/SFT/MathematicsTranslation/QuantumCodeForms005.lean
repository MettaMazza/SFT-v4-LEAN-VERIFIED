import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry005
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 5
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-CORRECTABLE-CONDITION-005"
  title := "Correctable-error condition correspondence"
  statement := "A registered error family is correctable exactly when its code-space images are disjoint or accompanied by distinct retained syndrome records that select one reversible recovery."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-SYNDROME-004"]
  generationRule := "Generate the complete eight-axis QCODEX-005 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-005 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "distinct-error-images-or-syndrome-records"
  exactResult := "QCODEX-005 uniquely retains distinct-error-images-or-syndrome-records, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["A registered error family is correctable exactly when its code-space images are disjoint or accompanied by distinct retained syndrome records that select one reversible recovery.", "Observation law: correctable_condition."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","correctable_condition",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns correctable-error condition correspondence and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "A registered error family is correctable exactly when its code-space images are disjoint or accompanied by distinct retained syndrome records that select one reversible recovery."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["correctable-error condition correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry005
