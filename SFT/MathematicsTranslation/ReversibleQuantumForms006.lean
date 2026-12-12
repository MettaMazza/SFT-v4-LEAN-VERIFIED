import SFT.MathematicsTranslation.ReversibleQuantumFormsCommon
namespace SFT.MathematicsTranslation.ReversibleQuantumForms.Entry006
def slug := "REVX"
def observed := ReversibleObservations.observation 6
def spec : LawSpec where
  claimId := "SFT-QUANTUM-REVX-TAPE-MACHINE-006"
  title := "Reversible tape-machine configuration law"
  statement := "A reversible tape step retains the exact prior process state, held tape label and head position so writing and movement reconstruct the unique predecessor configuration."
  dependencies := ["SFT-COMP-HAND-CLASSICAL-QUANTUM-004", "SFT-QUANTUM-REVERSIBLE-MODEL-001", "SFT-QUANTUM-GATE-001", "SFT-QUANTUM-CIRCUIT-001", "SFT-QUANTUM-REVX-REWRITING-PREDECESSOR-005"]
  generationRule := "Generate the complete eight-axis REVX-006 product before observation access."
  grammarBoundary := "Every positive finite REVX-006 configuration, transition, trace, inverse, resource and registered logical-to-physical boundary."
  dimensions := dimensions "reversible-tape-head-write-move"
  exactResult := "REVX-006 uniquely retains reversible-tape-head-write-move, complete inverse custody, root forcing, post-registry execution and no extra rule."
  laws := ["A reversible tape step retains the exact prior process state, held tape label and head position so writing and movement reconstruct the unique predecessor configuration.", "Observation law: tape_configuration_round_trip."]
  inductionBase := "The least reversible process contains one canonical source, one distinct image and one exact inverse row or retained predecessor record."
  inductionStep := "Adding one generated configuration or stage appends its one-to-one forward row, inverse row, resource row and all new interface distinctions while preserving prior identities."
  boundaryExclusions := ["no imported reversible or quantum machine selects the law", "host absence is not a semantic numerical-zero object", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden predecessor, selected branch, stochastic cause or unregistered oracle", "no physical energy or hardware value is inferred without its owning measurement branch", "no failed route retires an obligation or changes the protected authority"]
  witnesses := [⟨"exact-reversible-execution","tape_configuration_round_trip",observed⟩, ⟨"complete-reversible-census","Every declared source, image, predecessor, trace and boundary is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reversible tape-machine configuration law and forbids omission, duplicated ownership or a conventional answer premise."
  derivation := "A reversible tape step retains the exact prior process state, held tape label and head position so writing and movement reconstruct the unique predecessor configuration."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact reversible execution and reject four adverse controls."
  limitations := "The claim closes its declared positive finite reversible grammar. Physical energy, timing, noise and device performance remain downstream measurements."
  correspondenceTerms := ["reversible tape-machine configuration law"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ReversibleQuantumForms.Entry006
