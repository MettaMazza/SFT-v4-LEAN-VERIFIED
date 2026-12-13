import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry007
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 7
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-PHASE-REPETITION-007"
  title := "Phase-label error repetition code"
  statement := "The phase-label repetition code applies the same forced 2t+1 construction to held period-phase labels and recovers every generated set of at most t phase faults."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-BIT-REPETITION-006"]
  generationRule := "Generate the complete eight-axis QCODEX-007 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-007 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "odd-width-phase-majority-code"
  exactResult := "QCODEX-007 uniquely retains odd-width-phase-majority-code, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["The phase-label repetition code applies the same forced 2t+1 construction to held period-phase labels and recovers every generated set of at most t phase faults.", "Observation law: phase_label_repetition."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","phase_label_repetition",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns phase-label error repetition code and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "The phase-label repetition code applies the same forced 2t+1 construction to held period-phase labels and recovers every generated set of at most t phase faults."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["phase-label error repetition code"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry007
