import SFT.MathematicsTranslation.QuantumSimulationFormsCommon
namespace SFT.MathematicsTranslation.QuantumSimulationForms.Entry015
def slug := "QSIMX"
def observed := QuantumSimulationOperations.observation 15
def spec : LawSpec where
  claimId := "SFT-QUANTUM-QSIMX-COMPUTATION-VERIFICATION-015"
  title := "Verification of a quantum computation"
  statement := "Quantum computation verification replays the registered source, transformation schedule, branch/phase trace and observation record and accepts exactly when the claimed image equals the independently reconstructed image."
  dependencies := ["SFT-QUANTUM-QCODEX-COMPLETENESS-032", "SFT-QUANTUM-SIMULATION-001", "SFT-QUANTUM-VERIFICATION-001", "SFT-COMP-SCI-SIMULATION-001", "SFT-QUANTUM-QSIMX-MATERIALS-HANDOFF-014"]
  generationRule := "Generate the complete eight-axis QSIMX-015 product after the value-free family registry is frozen."
  grammarBoundary := "Every positive finite QSIMX-015 model, support, update, trace, verification row, owning-domain handoff and formal/physical boundary."
  dimensions := dimensions "source-schedule-trace-image-verification"
  exactResult := "QSIMX-015 uniquely retains source-schedule-trace-image-verification, complete trace custody, root forcing, post-registry execution and no extra rule."
  laws := ["Quantum computation verification replays the registered source, transformation schedule, branch/phase trace and observation record and accepts exactly when the claimed image equals the independently reconstructed image.", "Observation law: computation_verification."]
  inductionBase := "One Fold distinction supplies the least source support, one reversible update, one trace row and one retained observation record."
  inductionStep := "Adding one generated support place, update, interaction, environment record, verifier round or target row appends every new joint case while preserving prior identities and records."
  boundaryExclusions := ["no imported Hamiltonian, continuum dynamics, amplitude calculus, tomography formula or verification theorem selects the law", "host 0 denotes absence only and is not a numerical-zero state, energy, probability or error rate", "no negative, irrational, imaginary, floating, fitted or completed-infinite proof scalar", "no sampled schedule, selected state, hidden environment, omitted adverse row or ontic randomness", "no physical scale, fidelity, chemistry, materials or device result is inferred without its owning measurement handoff", "no first failure retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-simulation-verification-execution","computation_verification",observed⟩, ⟨"complete-model-trace-census","Every declared source, update, trace, favorable/adverse result, verifier row and resource record is retained.",observed⟩, ⟨"target-free","The family question and source registry was frozen before execution outcomes were opened.",true⟩]
  why := "The frozen census separately owns verification of a quantum computation and forbids omission, duplicated ownership or a conventional simulator premise."
  derivation := "Quantum computation verification replays the registered source, transformation schedule, branch/phase trace and observation record and accepts exactly when the claimed image equals the independently reconstructed image."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact simulation/verification operation or explicit handoff and reject four adverse controls."
  limitations := "The claim closes its declared positive finite grammar. Physical dynamics, scale, fidelity and unrestricted device conclusions require separately forced owning-domain evidence."
  correspondenceTerms := ["verification of a quantum computation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumSimulationForms.Entry015
