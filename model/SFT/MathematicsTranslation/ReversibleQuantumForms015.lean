import SFT.MathematicsTranslation.ReversibleTail
import SFT.MathematicsTranslation.ReversibleQuantumFormsCommon
namespace SFT.MathematicsTranslation.ReversibleQuantumForms.Entry015
def slug := "REVX"
def observed := ReversibleTail.observed 15
def spec : LawSpec where
  claimId := "SFT-QUANTUM-REVX-CIRCUIT-SYNTHESIS-015"
  title := "Reversible circuit synthesis and decomposition"
  statement := "A reversible circuit is a causal composition of finite bijective gates; its inverse is the reverse causal sequence of the exact inverse gates."
  dependencies := ["SFT-COMP-HAND-CLASSICAL-QUANTUM-004", "SFT-QUANTUM-REVERSIBLE-MODEL-001", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-REVX-RESOURCE-TRADEOFF-014"]
  generationRule := "Generate the complete eight-axis REVX-015 product before observation access."
  grammarBoundary := "Every positive finite REVX-015 configuration, transition, trace, inverse, resource and registered logical-to-physical boundary."
  dimensions := dimensions "bijective-local-gate-decomposition"
  exactResult := "REVX-015 uniquely retains bijective-local-gate-decomposition, complete inverse custody, root forcing, post-registry execution and no extra rule."
  laws := ["A reversible circuit is a causal composition of finite bijective gates; its inverse is the reverse causal sequence of the exact inverse gates.", "Observation law: reversible_circuit_synthesis."]
  inductionBase := "The least reversible process contains one canonical source, one distinct image and one exact inverse row or retained predecessor record."
  inductionStep := "Adding one generated configuration or stage appends its one-to-one forward row, inverse row, resource row and all new interface distinctions while preserving prior identities."
  boundaryExclusions := ["no imported reversible or quantum machine selects the law", "host absence is not a semantic numerical-zero object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, selected branch, stochastic cause or unregistered oracle", "no physical energy or hardware value is inferred without its owning measurement branch", "no failed route retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-reversible-execution","reversible_circuit_synthesis",observed⟩, ⟨"complete-reversible-census","Every declared source, image, predecessor, trace and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reversible circuit synthesis and decomposition and forbids omission, duplicated ownership or a conventional answer premise."
  derivation := "A reversible circuit is a causal composition of finite bijective gates; its inverse is the reverse causal sequence of the exact inverse gates."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact reversible execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite reversible grammar. Physical energy, timing, noise and device performance remain downstream measurements."
  correspondenceTerms := ["reversible circuit synthesis and decomposition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ReversibleQuantumForms.Entry015
