import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry004
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 4
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-SYNDROME-004"
  title := "Error detection and syndrome distinction"
  statement := "A syndrome is the complete exact distinction pattern between a received word and the code's generated constraint relations, without revealing or altering its logical class."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-ERROR-FAMILY-003"]
  generationRule := "Generate the complete eight-axis QCODEX-004 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-004 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "code-constraint-comparison-syndrome"
  exactResult := "QCODEX-004 uniquely retains code-constraint-comparison-syndrome, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["A syndrome is the complete exact distinction pattern between a received word and the code's generated constraint relations, without revealing or altering its logical class.", "Observation law: syndrome."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","syndrome",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns error detection and syndrome distinction and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "A syndrome is the complete exact distinction pattern between a received word and the code's generated constraint relations, without revealing or altering its logical class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["error detection and syndrome distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry004
