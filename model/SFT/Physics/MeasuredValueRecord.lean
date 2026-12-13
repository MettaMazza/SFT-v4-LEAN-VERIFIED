import SFT.Host.Canonical
namespace SFT.Physics.MeasuredValueRecord
-- measurement_laws.py VALUE_RECORD: external inscriptions are held text.
-- No parser from the reported inscription to a proof-domain scalar is added.
set_option genInjectivity false in
structure Record where
  referenceIdentity : String
  numericalInscription : String
  observationProvenance : SFT.Host.Canonical.Value

theorem Record.mk.inj {x0 x1 x2 y0 y1 y2} (h : Record.mk x0 x1 x2 = Record.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Record.mk x0 x1 x2 = Record.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def replaceInscription (r : Record) (s : String) : Record :=
  {r with numericalInscription := s}

theorem referenceRetained (r : Record) (s : String) :
    (replaceInscription r s).referenceIdentity = r.referenceIdentity := rfl

theorem provenanceRetained (r : Record) (s : String) :
    (replaceInscription r s).observationProvenance = r.observationProvenance := rfl

theorem inscriptionRetained (r : Record) (s : String) :
    (replaceInscription r s).numericalInscription = s := rfl

theorem differentReferencesDistinct (a b : Record)
    (different : a.referenceIdentity ≠ b.referenceIdentity) : a ≠ b :=
  fun equal => different (congrArg Record.referenceIdentity equal)

theorem differentInscriptionsDistinct (a b : Record)
    (different : a.numericalInscription ≠ b.numericalInscription) : a ≠ b :=
  fun equal => different (congrArg Record.numericalInscription equal)

theorem differentProvenanceDistinct (a b : Record)
    (different : a.observationProvenance ≠ b.observationProvenance) : a ≠ b :=
  fun equal => different (congrArg Record.observationProvenance equal)

theorem exactReconstruction (r : Record) :
    (⟨r.referenceIdentity,r.numericalInscription,r.observationProvenance⟩ : Record) = r := rfl
end SFT.Physics.MeasuredValueRecord
