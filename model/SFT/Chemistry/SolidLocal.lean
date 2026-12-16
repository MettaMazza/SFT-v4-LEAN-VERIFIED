import SFT.Chemistry.MetalClusterDerivation
namespace SFT.Chemistry.SolidLocal
open SFT.Host SFT.Physics.CapabilityValues
open InorganicColour (sameLabel distinctLabels)
set_option genInjectivity false in
structure FormulaEntry where
 species : HeldLabel
 primitiveCount : PositiveCount

theorem FormulaEntry.mk.inj {x0 x1 y0 y1} (h : FormulaEntry.mk x0 x1 = FormulaEntry.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem FormulaEntry.mk.inj_iff {x0 x1 y0 y1} : FormulaEntry.mk x0 x1 = FormulaEntry.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact FormulaEntry.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def formulaEntry (species : HeldLabel) (n : PositiveCount) : Except String FormulaEntry :=
 if !Text.equal species.family "chemical-species" then .error "formula entry requires a retained chemical species"
 else .ok ⟨species,n⟩

def speciesName (x : HeldLabel) : String :=
 String.ofList ((Text.chars x.label).takeWhile (fun c => c.toNat != 35))

def speciesLabels (xs : List HeldLabel) : List String :=
 xs.foldl (fun labels x => if labels.any (Text.equal (speciesName x)) then labels else labels++[speciesName x]) []

def speciesCount (xs : List HeldLabel) (label : String) : Nat :=
 (xs.filter (fun x => Text.equal (speciesName x) label)).length

def primitiveFormula (xs : List HeldLabel) : Except String (List FormulaEntry) := do
 let labels := speciesLabels xs
 let counts := labels.map (speciesCount xs)
 let divisor ← match counts with
  | [] => .error "reduce() of empty sequence with no initial value"
  | n::ns => .ok (ns.foldl Nat.gcd n)
 labels.mapM fun label => do
  let species ← heldLabel "chemical-species" label
  let n ← count (speciesCount xs label / divisor)
  formulaEntry species n

def sameFormula : List FormulaEntry → List FormulaEntry → Bool
 | [],[] => true
 | a::as,b::bs => sameLabel a.species b.species && a.primitiveCount.value==b.primitiveCount.value && sameFormula as bs
 | [],_::_ | _::_,[] => false

abbrev Bond := HeldLabel × HeldLabel
def sameBond (a b : Bond) : Bool := sameLabel a.1 b.1 && sameLabel a.2 b.2
def distinctBonds : List Bond → Bool
 | [] => true
 | b::bs => !(bs.any (sameBond b)) && distinctBonds bs
set_option genInjectivity false in
inductive Constituent where
 | emptyOne : String → Constituent
 | support : List HeldLabel → Constituent

theorem Constituent.emptyOne.inj {a a_1 : String} (h : Constituent.emptyOne a = Constituent.emptyOne a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Constituent.emptyOne.inj_iff {a a_1 : String} :
    Constituent.emptyOne a = Constituent.emptyOne a_1 ↔ a = a_1 := by
  constructor
  · exact Constituent.emptyOne.inj
  · rintro h0
    cases h0
    rfl

theorem Constituent.support.inj {a a_1 : List SFT.Physics.CapabilityValues.HeldLabel} (h : Constituent.support a = Constituent.support a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Constituent.support.inj_iff {a a_1 : List SFT.Physics.CapabilityValues.HeldLabel} :
    Constituent.support a = Constituent.support a_1 ↔ a = a_1 := by
  constructor
  · exact Constituent.support.inj
  · rintro h0
    cases h0
    rfl

set_option genInjectivity false in
structure Solid where
 motif : HeldLabel
 occurrences : List HeldLabel
 localBonds : List Bond
 formula : List FormulaEntry
 repeatAxes : List HeldLabel
 constituent : Constituent
 chemistryScope : HeldLabel
 bulkHandoff : HeldLabel

theorem Solid.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Solid.mk x0 x1 x2 x3 x4 x5 x6 x7 = Solid.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Solid.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Solid.mk x0 x1 x2 x3 x4 x5 x6 x7 = Solid.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Solid.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def scope : HeldLabel := ⟨"ownership","composition-and-local-bonding",rfl,rfl⟩
def handoff : HeldLabel := ⟨"ownership-handoff","materials-bulk-response",rfl,rfl⟩
def validConstituent : Constituent → Bool
 | .emptyOne _ => true
 | .support xs => !xs.isEmpty && !(xs.any (fun x => !Text.equal x.family "second-constituent-occurrence"))

def solid (motif : HeldLabel) (occurrences : List HeldLabel) (bonds : List Bond)
 (formula : List FormulaEntry) (axes : List HeldLabel) (constituent : Constituent)
 (chemistryScope bulkHandoff : HeldLabel) : Except String Solid :=
 if !Text.equal motif.family "local-solid-motif" || occurrences.isEmpty || !distinctLabels occurrences then
  .error "local solid chemistry requires one positive complete occurrence motif"
 else if occurrences.any (fun x => !Text.equal x.family "species-occurrence") then
  .error "motif occurrence is not a species occurrence"
 else if formula.isEmpty then .error "formula must be the exact primitive positive occurrence ratio"
 else match primitiveFormula occurrences with
 | .error err => .error err
 | .ok expected =>
  if !sameFormula formula expected then .error "formula must be the exact primitive positive occurrence ratio"
  else if axes.length<1 || axes.length>3 || axes.any (fun x => !Text.equal x.family "generated-repeat-axis") || !distinctLabels axes then
   .error "repeat support has exact generated rank one, two or three"
  else if !distinctBonds bonds || bonds.any (fun b => !MulticentreSupport.contains occurrences b.1 || !MulticentreSupport.contains occurrences b.2 || sameLabel b.1 b.2) then
   .error "local bond support is incomplete or invalid"
  else if !validConstituent constituent then .error "second constituent support must be positive or structural EmptyOne"
  else if !sameLabel chemistryScope scope || !sameLabel bulkHandoff handoff then .error "Chemistry/Materials ownership boundary changed"
  else .ok ⟨motif,occurrences,bonds,formula,axes,constituent,chemistryScope,bulkHandoff⟩

def occurrence (species : String) (index : PositiveCount) : Except String HeldLabel :=
 heldLabel "species-occurrence" (Text.intercalate "#" [species,toString index.value])

def appendOccurrence (state : Solid) (species : String) (bondTo : HeldLabel) : Except String Solid := do
 let existing := speciesCount state.occurrences species
 let added ← occurrence species ⟨existing+1,Nat.zero_lt_succ existing⟩
 let occurrences := state.occurrences++[added]
 let formula ← primitiveFormula occurrences
 solid state.motif occurrences (state.localBonds++[(bondTo,added)]) formula state.repeatAxes state.constituent state.chemistryScope state.bulkHandoff
end SFT.Chemistry.SolidLocal
