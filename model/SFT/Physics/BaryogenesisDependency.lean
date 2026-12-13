import SFT.Physics.LandauerDemonLedger
import SFT.Foundation.FoldControls
namespace SFT.Physics.BaryogenesisDependency
open LeptonIntervals
open SFT.Mathematics.LimitComputations (equalRat)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def one : Rat := normalize 1 1 (by decide)
set_option genInjectivity false in
inductive ResidueRecord where
 | emptyOne
 | residue (orientation : String) (support : Rat)

theorem _root_.SFT.Physics.BaryogenesisDependency.ResidueRecord.residue.inj : ∀ {orientation : String} {support : Rat} {orientation_1 : String} {support_1 : Rat},
  SFT.Physics.BaryogenesisDependency.ResidueRecord.residue orientation support =
      SFT.Physics.BaryogenesisDependency.ResidueRecord.residue orientation_1 support_1 →
    orientation = orientation_1 ∧ support = support_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.BaryogenesisDependency.ResidueRecord.residue.inj_iff : ∀ (orientation : String) (support : Rat) (orientation_1 : String) (support_1 : Rat),
  SFT.Physics.BaryogenesisDependency.ResidueRecord.residue orientation support =
      SFT.Physics.BaryogenesisDependency.ResidueRecord.residue orientation_1 support_1 ↔
    orientation = orientation_1 ∧ support = support_1 := by
  intros
  constructor
  · exact SFT.Physics.BaryogenesisDependency.ResidueRecord.residue.inj
  · rintro ⟨rfl, rfl⟩
    rfl
def processCarriers (tally conjugacy hold : Bool) : List Rat × List Rat :=
 let matter := [one]
 let antimatter := [one]
 let matter := if tally then matter++[one] else matter
 let antimatter := if tally && !conjugacy then antimatter++[one] else antimatter
 if hold then (matter,antimatter) else (matter.take 1,antimatter.take 1)
def support (xs : List Rat) : Rat := subtract (xs.foldl add one) one
def retainedBaryonResidue (tally conjugacy hold : Bool) : ResidueRecord :=
 let carriers := processCarriers tally conjugacy hold
 let matter := support carriers.1
 let antimatter := support carriers.2
 if equalRat matter antimatter then .emptyOne
 else if antimatter.blt matter then .residue "matter" (subtract matter antimatter)
 else .residue "antimatter" (subtract antimatter matter)
def isPositiveResidue : ResidueRecord → Bool
 | .emptyOne => false
 | .residue _ _ => true
set_option genInjectivity false in
structure ConditionRow where
 baryonTallyChanges : Bool
 conjugatePathsDistinguished : Bool
 reverseCompletionHeld : Bool
 residue : ResidueRecord
 positiveResidue : Bool

theorem ConditionRow.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ConditionRow.mk x0 x1 x2 x3 x4 = ConditionRow.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ConditionRow.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ConditionRow.mk x0 x1 x2 x3 x4 = ConditionRow.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ConditionRow.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def conditionRow (tally conjugacy hold : Bool) : ConditionRow :=
 let residue := retainedBaryonResidue tally conjugacy hold
 ⟨tally,conjugacy,hold,residue,isPositiveResidue residue⟩
def completeConditionCensus : List ConditionRow :=
 [false,true].flatMap (fun tally => [false,true].flatMap (fun conjugacy => [false,true].map (conditionRow tally conjugacy)))
def positiveRows : List ConditionRow := completeConditionCensus.filter ConditionRow.positiveResidue
def checkResidue : ResidueRecord → Bool
 | .emptyOne => false
 | .residue orientation q => SFT.Host.Text.equal orientation "matter" && equalRat q one
def checkPositiveRows : List ConditionRow → Bool
 | [] => false
 | [row] => row.baryonTallyChanges && row.conjugatePathsDistinguished && row.reverseCompletionHeld && checkResidue row.residue
 | _::_::_ => false
def uniquePositiveProcess : Bool := checkPositiveRows positiveRows
theorem originalInitialPair (conjugacy hold : Bool) : processCarriers false conjugacy hold=([one],[one]) := by
 cases conjugacy <;> cases hold <;> rfl
theorem originalPairedAppend : processCarriers true false true=([one,one],[one,one]) := rfl
theorem originalHeldAppend : processCarriers true true true=([one,one],[one]) := rfl
theorem originalReverseCloses (tally conjugacy : Bool) : processCarriers tally conjugacy false=([one],[one]) := by
 cases tally <;> cases conjugacy <;> rfl
theorem originalResidueFormula (tally conjugacy hold : Bool) :
 retainedBaryonResidue tally conjugacy hold=
 (if tally && conjugacy && hold then .residue "matter" one else .emptyOne) := by
 cases tally <;> cases conjugacy <;> cases hold <;> rfl
theorem originalPositiveIffTriple (tally conjugacy hold : Bool) :
 isPositiveResidue (retainedBaryonResidue tally conjugacy hold)=true ↔
 tally=true ∧ conjugacy=true ∧ hold=true := by
 cases tally <;> cases conjugacy <;> cases hold
 all_goals constructor <;> intro h
 all_goals first | exact ⟨rfl,rfl,rfl⟩ | rfl | exact False.elim (Bool.noConfusion h) | exact False.elim (Bool.noConfusion h.1) | exact False.elim (Bool.noConfusion h.2.1) | exact False.elim (Bool.noConfusion h.2.2)
theorem originalEightRows : completeConditionCensus.length=8 := rfl
theorem originalUniquePositiveRow : positiveRows=[conditionRow true true true] := rfl
theorem originalUniqueProcess : uniquePositiveProcess=true := rfl
def conditionKeys : List (Bool × Bool × Bool) := completeConditionCensus.map
 (fun r => (r.baryonTallyChanges,r.conjugatePathsDistinguished,r.reverseCompletionHeld))
theorem originalEveryCondition (tally conjugacy hold : Bool) :
 (tally,conjugacy,hold) ∈ conditionKeys := by
 cases tally <;> cases conjugacy <;> cases hold
 all_goals repeat first | exact List.mem_cons_self | apply List.mem_cons_of_mem
theorem originalConditionsDistinct : conditionKeys.Pairwise (fun a b => a≠b) := by decide
end SFT.Physics.BaryogenesisDependency
