import SFT.Physics.AlphaCovers
import SFT.Physics.LeptonIntervals
namespace SFT.Physics.FullDiracSquare
open SFT.Foundation ExactOperations ExactPartCarrier LeptonIntervals
set_option genInjectivity false in
inductive Difference where
 | empty
 | left (magnitude : Rat)
 | right (magnitude : Rat)

theorem _root_.SFT.Physics.FullDiracSquare.Difference.left.inj : ∀ {magnitude magnitude_1 : Rat},
  SFT.Physics.FullDiracSquare.Difference.left magnitude = SFT.Physics.FullDiracSquare.Difference.left magnitude_1 →
    magnitude = magnitude_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.FullDiracSquare.Difference.left.inj_iff : ∀ (magnitude magnitude_1 : Rat),
  SFT.Physics.FullDiracSquare.Difference.left magnitude = SFT.Physics.FullDiracSquare.Difference.left magnitude_1 ↔
    magnitude = magnitude_1 := by
  intros
  constructor
  · exact SFT.Physics.FullDiracSquare.Difference.left.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Physics.FullDiracSquare.Difference.right.inj : ∀ {magnitude magnitude_1 : Rat},
  SFT.Physics.FullDiracSquare.Difference.right magnitude = SFT.Physics.FullDiracSquare.Difference.right magnitude_1 →
    magnitude = magnitude_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.FullDiracSquare.Difference.right.inj_iff : ∀ (magnitude magnitude_1 : Rat),
  SFT.Physics.FullDiracSquare.Difference.right magnitude = SFT.Physics.FullDiracSquare.Difference.right magnitude_1 ↔
    magnitude = magnitude_1 := by
  intros
  constructor
  · exact SFT.Physics.FullDiracSquare.Difference.right.inj
  · rintro rfl
    rfl

def heldDifference (left right : Rat) : Difference :=
 if !left.blt right && !right.blt left then .empty
 else if right.blt left then .left (subtract left right)
 else .right (subtract right left)

set_option genInjectivity false in
structure Result where
 components : List Rat
 directSquare : Rat
 heldEqualDifferences : List Difference
 polarizedSquare : Rat

theorem Result.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def fullDiracSquare : Except String Result := do
 let binary ← AlphaCovers.binaryCount
 let carrier ← fromPair 1 (.ofNat binary)
 let half := asFraction carrier
 let components := [half,half,half,half]
 let direct := [half,half,half].foldl (fun sum value => add sum (multiply value value)) (multiply half half)
 let differences := [heldDifference half half,heldDifference half half]
 let pair := add half half
 let present := add (multiply pair pair) (multiply pair pair)
 let polarized := multiply present half
 let absent := differences.all (fun x => match x with | .empty => true | .left _ => false | .right _ => false)
 if (!direct.blt (asFraction one) && !(asFraction one).blt direct) &&
    (!polarized.blt (asFraction one) && !(asFraction one).blt polarized) && absent then
  pure ⟨components,direct,differences,polarized⟩
 else throw "full Dirac square failed one of its exact closure routes"

theorem sourceAssembly : fullDiracSquare=.ok ⟨
 [⟨1,2,by decide,by decide⟩,⟨1,2,by decide,by decide⟩,⟨1,2,by decide,by decide⟩,⟨1,2,by decide,by decide⟩],
 ⟨1,1,by decide,by decide⟩,[.empty,.empty],⟨1,1,by decide,by decide⟩⟩ := by
 unfold fullDiracSquare
 rw [AlphaCovers.binaryCountTwo]
 rfl

theorem everyCompleteCell (result : Result) (returned : fullDiracSquare=.ok result) :
 result.components.length=4 ∧ result.directSquare=asFraction one ∧
 result.polarizedSquare=asFraction one ∧ result.heldEqualDifferences=[.empty,.empty] := by
 rw [sourceAssembly] at returned
 cases returned
 exact ⟨rfl,rfl,rfl,rfl⟩
end SFT.Physics.FullDiracSquare
