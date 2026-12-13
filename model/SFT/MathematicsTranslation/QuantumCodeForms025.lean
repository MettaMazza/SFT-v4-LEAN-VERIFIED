import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry025
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 25
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-SYNDROME-FAULT-025"
  title := "Syndrome-extraction fault custody"
  statement := "Syndrome extraction retains every data/ancilla interaction, observation and extraction fault so a faulty syndrome cannot silently select recovery."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-TRANSVERSAL-024"]
  generationRule := "Generate the complete eight-axis QCODEX-025 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-025 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "data-ancilla-measurement-fault-transcript"
  exactResult := "QCODEX-025 uniquely retains data-ancilla-measurement-fault-transcript, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["Syndrome extraction retains every data/ancilla interaction, observation and extraction fault so a faulty syndrome cannot silently select recovery.", "Observation law: syndrome_extraction_fault."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","syndrome_extraction_fault",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns syndrome-extraction fault custody and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "Syndrome extraction retains every data/ancilla interaction, observation and extraction fault so a faulty syndrome cannot silently select recovery."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["syndrome-extraction fault custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry025
