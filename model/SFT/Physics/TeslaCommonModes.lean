import SFT.Physics.TeslaOddQuarter
import SFT.Physics.SpatialStability
import SFT.Physics.WavePolarization
import SFT.Materials.AcousticModes
namespace SFT.Physics.TeslaCommonModes
open GeneratorOperations (CountInput)
set_option genInjectivity false in
structure Inventory where
 longitudinal : Nat
 transverse : Nat
 complete : Nat
 deriving Repr

theorem Inventory.mk.inj {x0 x1 x2 y0 y1 y2} (h : Inventory.mk x0 x1 x2 = Inventory.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Inventory.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Inventory.mk x0 x1 x2 = Inventory.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Inventory.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def orientationInventory (input : CountInput) : Except String Inventory := do
 let rank ← TeslaOddQuarter.positiveCount input
 if rank != 3 then throw "this family depends on the admitted spatial rank three"
 let transverse ← TeslaOddQuarter.predecessor (.integer (.ofNat rank))
 pure ⟨1,transverse,rank⟩
def label (index : Nat) : String :=
 match index % 4 with
 | 0 => "source"
 | 1 => "upper-fibre"
 | 2 => "return"
 | _ => "lower-fibre"
def word : Nat → List String
 | 0 => []
 | n+1 => word n ++ [label n]
def commonRecurrenceWord (input : CountInput) : Except String (List String) := do
 let steps ← TeslaOddQuarter.positiveCount input
 pure (word steps)
def heldWord (orientation : SFT.Materials.AcousticModes.AcousticBranch) (steps : Nat) :=
 (orientation,word steps)
theorem inventoryThree : orientationInventory (.integer 3)=.ok ⟨1,2,3⟩ := rfl
theorem invalidBoolean (b : Bool) : orientationInventory (.boolean b)=
 .error "a generated count must be positive" := rfl
theorem forcedInventory :
 (do let rank ← SpatialStability.spatialDimension
     orientationInventory (.integer (.ofNat rank))) = .ok ⟨1,2,3⟩ := by
 rw [SpatialStability.spatialDimensionThree]
 rfl
theorem censusCorrespondence :
 orientationInventory (.integer 3)=.ok
 ⟨(SFT.Materials.AcousticModes.branches.filter (fun b=>SFT.Host.Text.equal b.orientation "longitudinal")).length,
 (SFT.Materials.AcousticModes.branches.filter (fun b=>SFT.Host.Text.equal b.orientation "transverse")).length,
 SFT.Materials.AcousticModes.branches.length⟩ := rfl
theorem acceptedWord (n : Nat) : commonRecurrenceWord (.integer (.ofNat (n+1)))=.ok (word (n+1)) := rfl
theorem successorWord (n : Nat) : word (n+1)=word n++[label n] := rfl
theorem wordLength (n : Nat) : (word n).length=n := by
 induction n with
 | zero=>rfl
 | succ n ih=>
  change (word n++[label n]).length=n+1
  rw [SFT.Foundation.CommonRefinement.appendLength,ih]
  rfl
theorem takeAppendOwn {α : Type} (xs ys : List α) : (xs++ys).take xs.length=xs := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  change x::(xs++ys).take xs.length=x::xs
  exact congrArg (List.cons x) ih
theorem retainedPrefix (n : Nat) : (word (n+1)).take n=word n := by
 have h := takeAppendOwn (word n) [label n]
 rw [wordLength] at h
 exact h
theorem orientationRetained (orientation : SFT.Materials.AcousticModes.AcousticBranch) (n : Nat) :
 (heldWord orientation (n+1)).1=(heldWord orientation n).1 := rfl
theorem commonWord (a b : SFT.Materials.AcousticModes.AcousticBranch) (n : Nat) :
 (heldWord a n).2=(heldWord b n).2 := rfl
theorem heldPrefix (orientation : SFT.Materials.AcousticModes.AcousticBranch) (n : Nat) :
 ((heldWord orientation (n+1)).2).take n=(heldWord orientation n).2 := retainedPrefix n
theorem originalNine : word 9=["source","upper-fibre","return","lower-fibre","source","upper-fibre","return","lower-fibre","source"] := rfl
theorem originalSuccessor : (word 9).take 8=word 8 := rfl
end SFT.Physics.TeslaCommonModes
