import SFT.MathematicsTranslation.ReversibleQuantumFormsCommon
namespace SFT.MathematicsTranslation.ReversibleQuantumForms.Entry008
def slug := "REVX"
def observed := ReversibleObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-QUANTUM-REVX-HISTORY-UNCOMPUTATION-008"
  title := "History tape and uncomputation"
  statement := "A retained history contains one source-bound row per forward step; inverse traversal in reverse causal order restores the initial configuration exactly."
  dependencies := ["SFT-COMP-HAND-CLASSICAL-QUANTUM-004", "SFT-QUANTUM-REVERSIBLE-MODEL-001", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-REVX-UNIVERSAL-INTERPRETER-007"]
  generationRule := "Generate the complete eight-axis REVX-008 product before observation access."
  grammarBoundary := "Every positive finite REVX-008 configuration, transition, trace, inverse, resource and registered logical-to-physical boundary."
  dimensions := dimensions "complete-history-and-inverse-uncompute"
  exactResult := "REVX-008 uniquely retains complete-history-and-inverse-uncompute, complete inverse custody, root forcing, post-registry execution and no extra rule."
  laws := ["A retained history contains one source-bound row per forward step; inverse traversal in reverse causal order restores the initial configuration exactly.", "Observation law: history_uncomputation."]
  inductionBase := "The least reversible process contains one canonical source, one distinct image and one exact inverse row or retained predecessor record."
  inductionStep := "Adding one generated configuration or stage appends its one-to-one forward row, inverse row, resource row and all new interface distinctions while preserving prior identities."
  boundaryExclusions := ["no imported reversible or quantum machine selects the law", "host absence is not a semantic numerical-zero object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, selected branch, stochastic cause or unregistered oracle", "no physical energy or hardware value is inferred without its owning measurement branch", "no failed route retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-reversible-execution","history_uncomputation",observed⟩, ⟨"complete-reversible-census","Every declared source, image, predecessor, trace and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns history tape and uncomputation and forbids omission, duplicated ownership or a conventional answer premise."
  derivation := "A retained history contains one source-bound row per forward step; inverse traversal in reverse causal order restores the initial configuration exactly."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact reversible execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite reversible grammar. Physical energy, timing, noise and device performance remain downstream measurements."
  correspondenceTerms := ["history tape and uncomputation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ReversibleQuantumForms.Entry008
