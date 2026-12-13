-- The post-seal target builder operates on source-feature summaries.
-- This predicate has no host trajectory, subject invariant or lineage input.
namespace SFT.Consciousness.CrossHostLabels
set_option genInjectivity false in
structure Evidence where
 usable : Nat
 present : Nat
 complete : Bool
 adverse : Bool
 missingIsList : Bool

theorem Evidence.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Evidence.mk x0 x1 x2 x3 x4 = Evidence.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Evidence.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Evidence.mk x0 x1 x2 x3 x4 = Evidence.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Evidence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def ready (rows : List Evidence) (minimum : Nat) : Bool :=
 rows.all (fun r => r.usable >= 1) &&
 rows.all (fun r => r.present >= 1) &&
 (rows.filter (fun r => r.complete)).length >= minimum &&
 rows.all (fun r => !r.adverse || r.usable >= 1) &&
 rows.all (fun r => r.missingIsList)

def unresolved := "unresolved-at-registered-external-boundary"
def observed (rows : List Evidence) (minimum : Nat) (expected : String) :=
 if ready rows minimum then expected else unresolved

theorem anyExpected (h : ready rows minimum = true) (expected : String) :
 observed rows minimum expected = expected := by
 unfold observed
 rw [if_pos h]

theorem unresolvedWhenMissing (h : ready rows minimum = false) (expected : String) :
 observed rows minimum expected = unresolved := by
 unfold observed
 rw [h] <;> rfl

def completeRow : Evidence := ⟨1,5,true,false,true⟩
def partialRow : Evidence := ⟨1,4,false,false,true⟩

theorem identityControls :
 ready [completeRow,completeRow] 1 = true ∧
 ready [completeRow,partialRow] 1 = true ∧
 ready [partialRow,partialRow] 1 = false ∧
 ready [completeRow,{ partialRow with present := 0 }] 1 = false ∧
 ready [completeRow,{ partialRow with usable := 0 }] 1 = false ∧
 ready [completeRow,{ partialRow with missingIsList := false }] 1 = false :=
 ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
end SFT.Consciousness.CrossHostLabels
