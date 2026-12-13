import SFT.MathematicsTranslation.QuantumCommunicationFormsCommon
namespace SFT.MathematicsTranslation.QuantumCommunicationForms.Entry018
def slug := "QCOMMX"
def observed := QuantumCommunicationOperations.observation 18
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QCOMMX-QKD-018"
  title := "Quantum key-distribution correctness boundary"
  statement := "Quantum key-distribution correctness requires exact preparation, basis, observation, sifting, disclosed-test and retained-key transcripts; secrecy additionally requires a separately defined adversary and bound."
  dependencies := ["SFT-QUANTUM-QCPLXX-COMPLETENESS-026", "SFT-QUANTUM-COMMUNICATION-001", "SFT-COMP-SECX-COMPLETENESS-025", "SFT-INFO-CHAN-COMPLETENESS-018", "SFT-QUANTUM-QCOMMX-ROUTING-017"]
  generationRule := "Generate the complete eight-axis QCOMMX-018 product before observation access."
  grammarBoundary := "Every positive finite QCOMMX-018 source, channel, message, network, transcript, adversary/resource row and formal-to-physical handoff."
  dimensions := dimensions "prepare-observe-sift-test-key-transcript"
  exactResult := "QCOMMX-018 uniquely retains prepare-observe-sift-test-key-transcript, complete transcript custody, root forcing, post-registry execution and no extra rule."
  laws := ["Quantum key-distribution correctness requires exact preparation, basis, observation, sifting, disclosed-test and retained-key transcripts; secrecy additionally requires a separately defined adversary and bound.", "Observation law: qkd_correctness."]
  inductionBase := "The least communication process contains one source distinction, one exact channel row, one received image and one retained causal record."
  inductionStep := "Adding one generated source, link, round, party or adversary action appends its complete image, transcript, resource and boundary rows while preserving previous identities."
  boundaryExclusions := ["no imported channel matrix, entropy formula, security theorem or stochastic message premise selects the law", "host 0 denotes absence only and is not a numerical-zero rate, error or key object", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no hidden transcript, adversary action, selected code, omitted adverse row or ontic randomness", "no physical distance, rate, loophole or device result is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-communication-execution","qkd_correctness",observed⟩, ⟨"complete-transcript-census","Every declared source, channel, party, message, adversary action, favorable/adverse outcome and resource row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns quantum key-distribution correctness boundary and forbids omission, duplicated ownership or a conventional protocol premise."
  derivation := "Quantum key-distribution correctness requires exact preparation, basis, observation, sifting, disclosed-test and retained-key transcripts; secrecy additionally requires a separately defined adversary and bound."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact communication or security execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite communication grammar. Physical devices, distances, rates and unrestricted security conclusions require separately forced evidence."
  correspondenceTerms := ["quantum key-distribution correctness boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumCommunicationForms.Entry018
