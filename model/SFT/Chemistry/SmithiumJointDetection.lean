import SFT.Chemistry.SmithiumSeparation
namespace SFT.Chemistry.SmithiumJointDetection
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
inductive EvidenceClass where
 | nuclear | mass | decay | ion | spectroscopy
 deriving BEq, DecidableEq

def className : EvidenceClass → String
 | .nuclear => "proton-and-neutron-coordinate"
 | .mass => "mass-coordinate"
 | .decay => "genetically-linked-decay-record"
 | .ion => "ion-or-oxidation-state-record"
 | .spectroscopy => "spectroscopic-class-record"
def requiredClasses : List EvidenceClass := [.nuclear,.mass,.decay,.ion,.spectroscopy]
set_option genInjectivity false in
structure Record where
 protocolScope : String
 requiredRecords : List String
 currentStatus : String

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


def jointDetectionRecord : Record :=
 ⟨"complete-SFT-identification-record-not-an-IUPAC-minimum-rule",
 requiredClasses.map className,"standing-unobserved-prediction"⟩
theorem exactRequiredRecords : jointDetectionRecord.requiredRecords =
 ["proton-and-neutron-coordinate","mass-coordinate","genetically-linked-decay-record",
 "ion-or-oxidation-state-record","spectroscopic-class-record"] := rfl
theorem fiveRecords : jointDetectionRecord.requiredRecords.length = 5 := rfl
theorem everyClassRequired (k : EvidenceClass) : k ∈ requiredClasses := by
 cases k
 · exact .head _
 · exact .tail _ (.head _)
 · exact .tail _ (.tail _ (.head _))
 · exact .tail _ (.tail _ (.tail _ (.head _)))
 · exact .tail _ (.tail _ (.tail _ (.tail _ (.head _))))
theorem classesDistinct : requiredClasses.all (fun k => requiredClasses.count k == 1) = true := by decide
-- The source's five-record conjunction, independent of record order or repeated evidence.
def Complete (held : List EvidenceClass) : Prop :=
 EvidenceClass.nuclear ∈ held ∧ EvidenceClass.mass ∈ held ∧ EvidenceClass.decay ∈ held ∧
 EvidenceClass.ion ∈ held ∧ EvidenceClass.spectroscopy ∈ held

theorem completeIffAllFive (held : List EvidenceClass) : Complete held ↔ ∀ k : EvidenceClass, k ∈ held := by
 constructor
 · intro h k
   cases k
   · exact h.1
   · exact h.2.1
   · exact h.2.2.1
   · exact h.2.2.2.1
   · exact h.2.2.2.2
 · intro h
   exact ⟨h .nuclear,h .mass,h .decay,h .ion,h .spectroscopy⟩
theorem originalRecordComplete : Complete requiredClasses := (completeIffAllFive _).mpr everyClassRequired
theorem missingAnyClassIncomplete (held : List EvidenceClass) (k : EvidenceClass) (absent : ¬ k ∈ held) : ¬ Complete held :=
 fun complete => absent ((completeIffAllFive held).mp complete k)
theorem nuclearAloneIncomplete : ¬ Complete [.nuclear] := by
 intro h
 have missing := h.2.1
 cases missing with
 | tail _ h => cases h

-- Source custody is carried with every record, and the original exact incidence
-- relation is held rather than replaced by a score or fitted selection.
set_option genInjectivity false in
structure HeldEvidence (Candidate Source : Type) where
 kind : EvidenceClass
 source : Source
 supports : Candidate → Prop

theorem HeldEvidence.mk.inj {Candidate Source : Type} {kind : EvidenceClass} {source : Source} {supports : Candidate → Prop} {kind_1 : EvidenceClass} {source_1 : Source} {supports_1 : Candidate → Prop} (h : HeldEvidence.mk kind source supports = HeldEvidence.mk kind_1 source_1 supports_1) :
    kind = kind_1 ∧ source = source_1 ∧ supports = supports_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem HeldEvidence.mk.inj_iff {Candidate Source : Type} {kind : EvidenceClass} {source : Source} {supports : Candidate → Prop} {kind_1 : EvidenceClass} {source_1 : Source} {supports_1 : Candidate → Prop} :
    HeldEvidence.mk kind source supports = HeldEvidence.mk kind_1 source_1 supports_1 ↔ kind = kind_1 ∧ source = source_1 ∧ supports = supports_1 := by
  constructor
  · exact HeldEvidence.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def CommonSupport {Candidate Source : Type} : List (HeldEvidence Candidate Source) → Candidate → Prop
 | [],_ => True
 | r::rs,c => r.supports c ∧ CommonSupport rs c

theorem appendSupport {Candidate Source : Type} (prior extra : List (HeldEvidence Candidate Source)) (c : Candidate) :
 CommonSupport (prior++extra) c ↔ CommonSupport prior c ∧ CommonSupport extra c := by
 induction prior with
 | nil =>
   constructor
   · intro h; exact ⟨True.intro,h⟩
   · intro h; exact h.2
 | cons r rs ih =>
   constructor
   · intro h
     have tail := ih.mp h.2
     exact ⟨⟨h.1,tail.1⟩,tail.2⟩
   · intro h
     exact ⟨h.1.1,ih.mpr ⟨h.1.2,h.2⟩⟩
theorem appendedRecordNarrowsIdentity {Candidate Source : Type} (prior : List (HeldEvidence Candidate Source)) (next : HeldEvidence Candidate Source) (c : Candidate)
 (h : CommonSupport (prior++[next]) c) : CommonSupport prior c ∧ next.supports c := by
 have both := (appendSupport prior [next] c).mp h
 exact ⟨both.1,both.2.1⟩
theorem appendedRecordRetainsCustody {Candidate Source : Type} (prior extra : List (HeldEvidence Candidate Source)) :
 ((prior++extra).map (fun r => (r.kind,r.source))) =
 prior.map (fun r => (r.kind,r.source)) ++ extra.map (fun r => (r.kind,r.source)) := by
 induction prior with
 | nil => rfl
 | cons r rs ih => exact congrArg (List.cons (r.kind,r.source)) ih

theorem originalScope : jointDetectionRecord.protocolScope = "complete-SFT-identification-record-not-an-IUPAC-minimum-rule" := rfl
theorem standingPrediction : jointDetectionRecord.currentStatus = "standing-unobserved-prediction" := rfl
end SFT.Chemistry.SmithiumJointDetection
