import SFT.Chemistry.PolymerMassAverage
namespace SFT.Chemistry.PolymerDispersity
open SFT.Mathematics.FoldScalar
open PolymerNumberAverage PolymerMassAverage
-- Original PolymerPopulation.dispersity uses both already-derived readings
-- of the same unchanged complete population.
def dispersity (p : Population) := quotientMagnitude (massAverage p) (numberAverage p)
theorem numberAveragePositive (p : Population) : 0 < (numberAverage p).numerator :=
 (numberAverage p).positive
theorem dispersityPositive (p : Population) : 0 < (dispersity p).numerator :=
 (dispersity p).positive
theorem dispersityExact (p : Population) :
 ((massAverage p).numerator * (numberAverage p).denominator) * (dispersity p).denominator =
 (dispersity p).numerator * ((massAverage p).denominator * (numberAverage p).numerator) :=
 DegreeOfPolymerization.quotientExact (massAverage p) (numberAverage p)
-- The original independent validator retains this distinct external-source
-- arithmetic reading; it is not a replacement for the population quotient.
theorem retainedSourceArithmeticDistinction : (1011 : Nat) * 100 ≠ 124 * 890 := by decide
end SFT.Chemistry.PolymerDispersity
