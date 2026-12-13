import SFT.MathematicsTranslation.QuantumCodeFormsCommon
namespace SFT.MathematicsTranslation.QuantumCodeForms.Entry013
def slug := "QCODEX"
def observed := QuantumCodeOperations.observation 13
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCODEX-ERASURE-013"
  title := "Erasure error and located recovery"
  statement := "An erasure supplies its exact missing-carrier location; recovery reconstructs that carrier from retained code constraints and preserves the erasure record."
  dependencies := ["SFT-QUANTUM-QCOMMX-COMPLETENESS-024", "SFT-QUANTUM-CODING-001", "SFT-QUANTUM-ERROR-CORRECTION-001", "SFT-QUANTUM-FAULT-TOLERANCE-001", "SFT-QUANTUM-UNBOUNDED-FINITE-FAULT-TOLERANCE-002", "SFT-QUANTUM-QCODEX-MULTI-ERROR-SUCCESSOR-012"]
  generationRule := "Generate the complete eight-axis QCODEX-013 product before observation access."
  grammarBoundary := "Every positive finite QCODEX-013 codeword, error action, syndrome, recovery, fault subset, resource row and formal-to-physical threshold handoff."
  dimensions := dimensions "located-missing-carrier-reconstruction"
  exactResult := "QCODEX-013 uniquely retains located-missing-carrier-reconstruction, complete fault custody, root forcing, post-registry execution and no extra rule."
  laws := ["An erasure supplies its exact missing-carrier location; recovery reconstructs that carrier from retained code constraints and preserves the erasure record.", "Observation law: erasure_recovery."]
  inductionBase := "The least correction code contains one logical label, three physical carriers, the complete one-fault mask family, distinct syndromes and one exact decoder."
  inductionStep := "For fault order t, width 2t+1 leaves t+1 unchanged carriers after any t faults; the successor t to t+1 appends two carriers and admits one additional fault while preserving the strict majority and all prior masks."
  boundaryExclusions := ["no imported code, stabilizer algebra, channel model, threshold or fault-rate premise selects the law", "host 0 denotes absence only and is not a numerical-zero carrier, error or rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled fault masks, omitted malignant sets, hidden correlations or target-selected recovery", "no physical error rate, threshold, fidelity, geometry or device value is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-coding-recovery-execution","erasure_recovery",observed⟩, ⟨"complete-fault-census","Every declared codeword, error mask, syndrome, correction, favorable/adverse result and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns erasure error and located recovery and forbids omission, duplicated ownership or a conventional code premise."
  derivation := "An erasure supplies its exact missing-carrier location; recovery reconstructs that carrier from retained code constraints and preserves the erasure record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay exact recovery or boundary execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite code and fault grammar. Physical thresholds and device values remain separately measured handoffs."
  correspondenceTerms := ["erasure error and located recovery"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCodeForms.Entry013
