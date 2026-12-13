import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry026
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 26
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-FAULT-LOCATION-026"
  title := "Fault-tolerant location composition"
  statement := "Fault-tolerant composition partitions a process into registered locations and proves that every admissible location-fault set remains correctable after causal composition."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-SYNDROME-FAULT-025"]
  generationRule := "Generate the complete eight-axis QCODEX-026 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-026 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "location-fault-order-composable-containment"
  exactResult := "QCODEX-026 uniquely retains location-fault-order-composable-containment, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["Fault-tolerant composition partitions a process into registered locations and proves that every admissible location-fault set remains correctable after causal composition.", "Observation law: fault_tolerant_locations."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","fault_tolerant_locations",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns fault-tolerant location composition and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "Fault-tolerant composition partitions a process into registered locations and proves that every admissible location-fault set remains correctable after causal composition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["fault-tolerant location composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry026
