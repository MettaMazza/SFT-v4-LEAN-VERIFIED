import SFT.Chemistry.ProtonTransfer
namespace SFT.Chemistry.AffinityComparison
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Raw where
 firstAtom : String
 secondAtom : String
 sharedSupport : HeldLabel
 preferredEndpoint : String

theorem Raw.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def admit (raw : Raw) : Except String Raw :=
 if !SourceText.nonblank raw.firstAtom || !SourceText.nonblank raw.secondAtom ||
 decide (raw.firstAtom=raw.secondAtom) ||
 !(decide (raw.preferredEndpoint=raw.firstAtom) || decide (raw.preferredEndpoint=raw.secondAtom)) ||
 !(SFT.Host.Text.equal raw.sharedSupport.family "shared-electron-support") then
 .error "affinity comparison requires two endpoints and one retained shared support"
 else .ok raw
set_option genInjectivity false in
structure Comparison where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Comparison.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Comparison.mk raw accepted = Comparison.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Comparison.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Comparison.mk raw accepted = Comparison.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Comparison.mk.inj
  · rintro h0
    cases h0
    rfl


theorem preferredIsEndpoint (comparison : Comparison) :
 comparison.raw.preferredEndpoint=comparison.raw.firstAtom ∨
 comparison.raw.preferredEndpoint=comparison.raw.secondAtom := by
 by_cases first : comparison.raw.preferredEndpoint=comparison.raw.firstAtom
 · exact Or.inl first
 · by_cases second : comparison.raw.preferredEndpoint=comparison.raw.secondAtom
   · exact Or.inr second
   · have h := comparison.accepted
     unfold admit at h
     rw [decide_eq_false first,decide_eq_false second] at h
     cases a : SourceText.nonblank comparison.raw.firstAtom <;>
      cases b : SourceText.nonblank comparison.raw.secondAtom <;>
      cases same : decide (comparison.raw.firstAtom=comparison.raw.secondAtom) <;>
      rw [a,b,same] at h <;> cases h

def originalSupport : HeldLabel := ⟨"shared-electron-support","bond-pair-one",rfl,rfl⟩
def originalRaw : Raw := ⟨"atom-a","atom-b",originalSupport,"atom-b"⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
def original : Comparison := ⟨originalRaw,originalAdmitted⟩
theorem originalPreference : original.raw.preferredEndpoint="atom-b" := rfl
end SFT.Chemistry.AffinityComparison
