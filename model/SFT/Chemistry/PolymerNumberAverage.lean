import SFT.Chemistry.DegreeOfPolymerization
namespace SFT.Chemistry.PolymerNumberAverage
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar
open SFT.Mathematics.ExactRatioRelations
abbrev Count := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Row where
 mass : PositiveFraction
 multiplicity : Count

theorem Row.mk.inj {x0 x1 y0 y1} (h : Row.mk x0 x1 = Row.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 y0 y1} : Row.mk x0 x1 = Row.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure Population where
 first : Row
 rest : List Row

theorem Population.mk.inj {x0 x1 y0 y1} (h : Population.mk x0 x1 = Population.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Population.mk.inj_iff {x0 x1 y0 y1} : Population.mk x0 x1 = Population.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Population.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def rows (p : Population) := p.first :: p.rest
def fractionEqual (x y : PositiveFraction) : Bool :=
 x.numerator == y.numerator && x.denominator == y.denominator
def distinctMasses : List Row → Bool
 | [] => true
 | first::rest => !(rest.any fun row=>fractionEqual first.mass row.mass) && distinctMasses rest
def makePopulation (inputs : List (Scalar × Count)) : Except String Population := do
 if inputs.isEmpty then throw "polymer population requires at least one retained chain class"
 let rs ← inputs.mapM fun (mass,count)=>do
  let m ← DegreeOfPolymerization.positiveFraction mass
  pure (Row.mk m count)
 if !distinctMasses rs then throw "equal molecular sizes must be one retained multiplicity row"
 match rs with
 | [] => throw "polymer population requires at least one retained chain class"
 | first::rest => pure ⟨first,rest⟩
def restCount : List Row → Nat
 | [] => 0
 | row::rest => row.multiplicity.value + restCount rest
def chainCount (p : Population) : Count :=
 ⟨p.first.multiplicity.value + restCount p.rest,
  Nat.lt_of_lt_of_le p.first.multiplicity.positive (Nat.le_add_right _ _)⟩
def countFraction (n : Count) : PositiveFraction := normalizePositive n.value 1 n.positive (by decide)
def contribution (row : Row) : PositiveFraction := compose row.mass (countFraction row.multiplicity)
def accumulate (initial : PositiveFraction) : List Row → PositiveFraction
 | [] => initial
 | row::rest => accumulate (sumMagnitude initial (contribution row)) rest
def weightedTotal (p : Population) : PositiveFraction := accumulate (contribution p.first) p.rest
def numberAverage (p : Population) : PositiveFraction :=
 quotientMagnitude (weightedTotal p) (countFraction (chainCount p))
def append (p : Population) (row : Row) : Population := ⟨p.first,p.rest++[row]⟩
theorem emptyPopulationRejected : makePopulation [] =
 .error "polymer population requires at least one retained chain class" := rfl
theorem completeCount (p : Population) : (chainCount p).value = restCount (rows p) := rfl
theorem completeCountPositive (p : Population) : 0 < restCount (rows p) := (chainCount p).positive
theorem countFractionExact (n : Count) :
 n.value * (countFraction n).denominator = (countFraction n).numerator := by
 have h := normalizedValuePreserved n.value 1 n.positive (by decide)
 exact h.trans (Nat.mul_one _)
theorem contributionExact (row : Row) :
 (row.mass.numerator * row.multiplicity.value) * (contribution row).denominator =
 (contribution row).numerator * row.mass.denominator := by
 have h := composeRepresents row.mass (countFraction row.multiplicity)
  row.mass.numerator row.mass.denominator row.multiplicity.value 1 rfl
  ((countFractionExact row.multiplicity).trans (Nat.mul_one _).symm)
 exact h.trans (congrArg (fun n=>(contribution row).numerator*n) (Nat.mul_one _))
theorem accumulationAppend (initial : PositiveFraction) (prior : List Row) (row : Row) :
 accumulate initial (prior++[row]) = sumMagnitude (accumulate initial prior) (contribution row) := by
 induction prior generalizing initial with
 | nil => rfl
 | cons first rest ih => exact ih (sumMagnitude initial (contribution first))
theorem weightedTotalSuccessor (p : Population) (row : Row) :
 weightedTotal (append p row) = sumMagnitude (weightedTotal p) (contribution row) :=
 accumulationAppend (contribution p.first) p.rest row
theorem averageExact (p : Population) :
 (weightedTotal p).numerator * (numberAverage p).denominator =
 (numberAverage p).numerator * ((weightedTotal p).denominator * (chainCount p).value) := by
 let x := weightedTotal p
 let n := chainCount p
 have hc := countFractionExact n
 have hr := reciprocalValue (countFraction n)
 have reciprocalReading : (reciprocal (countFraction n)).denominator =
  (reciprocal (countFraction n)).numerator * n.value := by
  apply cancelPositive (countFraction n).denominator _ _ (Nat.pos_of_ne_zero (countFraction n).denominatorNonzero)
  calc
   _ = (reciprocal (countFraction n)).numerator * (countFraction n).numerator := hr
   _ = (reciprocal (countFraction n)).numerator * (n.value * (countFraction n).denominator) := congrArg (fun k=>(reciprocal (countFraction n)).numerator*k) hc.symm
   _ = (countFraction n).denominator * ((reciprocal (countFraction n)).numerator * n.value) := by
    rw [← SFT.Foundation.FractionReduction.mulAssoc,Nat.mul_comm]
 have h := composeRepresents x (reciprocal (countFraction n)) x.numerator x.denominator 1 n.value rfl
  ((Nat.one_mul _).trans reciprocalReading)
 exact (congrArg (fun k=>k*(numberAverage p).denominator) (Nat.mul_one x.numerator).symm).trans h
end SFT.Chemistry.PolymerNumberAverage
