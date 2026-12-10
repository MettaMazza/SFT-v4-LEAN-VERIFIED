-- The post-seal target builder operates on source-feature summaries.
-- This predicate has no host trajectory, subject invariant or lineage input.
namespace SFT.Consciousness.CrossHostLabels
structure Evidence where
 usable : Nat
 present : Nat
 complete : Bool
 adverse : Bool
 missingIsList : Bool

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
