import SFT.Chemistry.PolymerNumberAverage
namespace SFT.Chemistry.PolymerMassAverage
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar
open SFT.Mathematics.ExactRatioRelations
open PolymerNumberAverage
-- Original PolymerPopulation.mass_average: complete second size moment
-- divided by the complete first size moment, with unchanged population domain.
def secondContribution (row : Row) : PositiveFraction :=
 compose (compose row.mass row.mass) (countFraction row.multiplicity)
def accumulateSecond (initial : PositiveFraction) : List Row → PositiveFraction
 | [] => initial
 | row::rest => accumulateSecond (sumMagnitude initial (secondContribution row)) rest
def secondTotal (p : Population) : PositiveFraction :=
 accumulateSecond (secondContribution p.first) p.rest
def massAverage (p : Population) : PositiveFraction :=
 quotientMagnitude (secondTotal p) (weightedTotal p)
theorem secondContributionExact (row : Row) :
 ((row.mass.numerator * row.mass.numerator) * row.multiplicity.value) *
 (secondContribution row).denominator =
 (secondContribution row).numerator * (row.mass.denominator * row.mass.denominator) := by
 have h := composeRepresents (compose row.mass row.mass) (countFraction row.multiplicity)
  (row.mass.numerator * row.mass.numerator) (row.mass.denominator * row.mass.denominator)
  row.multiplicity.value 1 (composeValue row.mass row.mass)
  ((countFractionExact row.multiplicity).trans (Nat.mul_one _).symm)
 exact h.trans (congrArg (fun n=>(secondContribution row).numerator*n) (Nat.mul_one _))
theorem secondAppend (initial : PositiveFraction) (prior : List Row) (row : Row) :
 accumulateSecond initial (prior++[row]) =
 sumMagnitude (accumulateSecond initial prior) (secondContribution row) := by
 induction prior generalizing initial with
 | nil => rfl
 | cons first rest ih => exact ih (sumMagnitude initial (secondContribution first))
theorem secondTotalSuccessor (p : Population) (row : Row) :
 secondTotal (append p row) = sumMagnitude (secondTotal p) (secondContribution row) :=
 secondAppend (secondContribution p.first) p.rest row
theorem firstMomentPositive (p : Population) : 0 < (weightedTotal p).numerator :=
 (weightedTotal p).positive
theorem massAverageExact (p : Population) :
 ((secondTotal p).numerator * (weightedTotal p).denominator) * (massAverage p).denominator =
 (massAverage p).numerator * ((secondTotal p).denominator * (weightedTotal p).numerator) :=
 DegreeOfPolymerization.quotientExact (secondTotal p) (weightedTotal p)
end SFT.Chemistry.PolymerMassAverage
