import SFT.Chemistry.PolymerStepGrowth
import SFT.Chemistry.DegreeOfPolymerization
namespace SFT.Chemistry.CopolymerComposition
open SFT.Foundation.ExactOperations
abbrev Label := SFT.Physics.CapabilityValues.HeldLabel
def tally (name : String) : List String → Nat
 | []=>0
 | a::rest=>(if a=name then 1 else 0)+tally name rest
def support (names : List String) := PredictionApplicability.sorted (PredictionApplicability.difference names [])
theorem supportExact (name : String) (names : List String) : name∈support names ↔ name∈names := by
 constructor
 · intro held; exact ((PredictionApplicability.missingExact name names []).mp held).1
 · intro held; exact (PredictionApplicability.missingExact name names []).mpr ⟨held,fun absent=>by cases absent⟩
theorem representedPositive (name : String) (names : List String) (held : name∈names) : 0<tally name names := by
 induction held with
 | head=>
   rw [tally,ite_eq_left rfl]
   exact Nat.lt_of_lt_of_le (by decide : 0<1) (Nat.le_add_right _ _)
 | tail a held ih=>exact Nat.lt_of_lt_of_le ih (Nat.le_add_left _ _)
def fractionFor (name : String) (names : List String) (positive : 0<names.length) : Except String PositiveFraction :=
 if h : 0<tally name names then .ok (normalizePositive (tally name names) names.length h positive)
 else .error "absent label is outside the generated support"
theorem supportFractionAccepted (name : String) (names : List String) (positive : 0<names.length)
 (held : name∈support names) :
 fractionFor name names positive = .ok (normalizePositive (tally name names) names.length
  (representedPositive name names ((supportExact name names).mp held)) positive) := by
 unfold fractionFor
 rw [dite_eq_left (representedPositive name names ((supportExact name names).mp held))]
theorem fractionValueExact (name : String) (names : List String) (positive : 0<names.length)
 (held : name∈support names) :
 let q:=normalizePositive (tally name names) names.length
  (representedPositive name names ((supportExact name names).mp held)) positive
 q.numerator*names.length=(tally name names)*q.denominator :=
 (normalizedValuePreserved _ _ _ _).symm
def composition : List Label → Except String (List (String×PositiveFraction))
 | []=>.error "copolymer sequence requires positive monomer support"
 | first::rest=>
   if (first::rest).any (fun label=>!(SFT.Host.Text.equal label.family "polymer-monomer")) then
    .error "copolymer word contains an unregistered label family"
   else
    let names:=first.label::rest.map (fun label=>label.label)
    (support names).mapM fun name=>do
     let ratio ← fractionFor name names (Nat.succ_pos _)
     pure (name,ratio)
theorem emptyWordRejected : composition []=.error "copolymer sequence requires positive monomer support" := rfl
theorem tallyAppend (name added : String) (names : List String) :
 tally name (names++[added])=tally name names+(if added=name then 1 else 0) := by
 induction names with
 | nil=>exact (Nat.add_zero _).trans (Nat.zero_add _).symm
 | cons a rest ih=>
   change _+tally name (rest++[added])=(_+tally name rest)+_
   rw [ih,Nat.add_assoc]
theorem appendedLabelIncrement (name : String) (names : List String) : tally name (names++[name])=tally name names+1 := by
 rw [tallyAppend,ite_eq_left rfl]
theorem otherLabelUnchanged (name added : String) (names : List String) (different : added≠name) :
 tally name (names++[added])=tally name names := by
 rw [tallyAppend,ite_eq_right different,Nat.add_zero]
theorem originalCounts : tally "a" ["a","b","a"]=2 ∧ tally "b" ["a","b","a"]=1 := ⟨rfl,rfl⟩
def witnessA : Label := ⟨"polymer-monomer","a",rfl,rfl⟩
def witnessB : Label := ⟨"polymer-monomer","b",rfl,rfl⟩
theorem originalComposition : composition [witnessA,witnessB,witnessA] =
 .ok [("a",normalizePositive 2 3 (by decide) (by decide)),("b",normalizePositive 1 3 (by decide) (by decide))] := rfl
theorem originalFractionClosure :
 let a:=normalizePositive 2 3 (by decide) (by decide)
 let b:=normalizePositive 1 3 (by decide) (by decide)
 a.numerator*b.denominator+b.numerator*a.denominator=a.denominator*b.denominator := rfl
end SFT.Chemistry.CopolymerComposition
