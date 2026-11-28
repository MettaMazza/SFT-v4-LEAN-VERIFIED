import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.ChemistryCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def coulomb (r : Fraction) : Except String Fraction := ratio one (multiply r r)
def vdw (r : Fraction) : Except String Fraction := ratio one (multiply (multiply (multiply (multiply (multiply r r) r) r) r) r)
def intermolecularForcesResidualForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let faster := less (← vdw two) (← coulomb two) && less (← vdw three) (← coulomb three)
 let ratio2 ← ratio (← vdw two) (← coulomb two)
 let ratio3 ← ratio (← vdw three) (← coulomb three)
 let steeper := less ratio3 ratio2
 let strength ← vdw two
 let hbond := add (add (← vdw two) (← vdw two)) (← vdw two)
 return faster && steeper && less strength hbond
def stereoisomers (nCentres : Int) : Fraction := (List.range nCentres.toNat).foldl (fun c _ => add c c) one
def stereochemistryChiralityForced : Bool :=
 let two := ones 2
 let handednesses := two
 let twoValued := equal handednesses (ones 2)
 let counts := equal (stereoisomers 1) two && equal (stereoisomers 2) (add two two) && equal (stereoisomers 3) (add (add (add two two) two) two)
 let left := one
 let right := two
 twoValued && counts && !(equal left right)
def acidBasePhFoldRatioForced : Except String Bool := do
 let hundred := (List.range 99).foldl (fun n _ => add n one) one
 let strong ← takePart hundred one
 let strongFraction ← ratio strong hundred
 let weakFraction ← ratio one hundred
 let more := less weakFraction strongFraction
 let parts := less strongFraction one && less weakFraction one
 let neutralFraction ← ratio one (multiply hundred hundred)
 let neutralBetween := less neutralFraction weakFraction
 return more && parts && neutralBetween
def catalysisLowerBarrierForced : Except String Bool := do
 let uncatalyzed ← ratio one (ones 2)
 let catalyzed ← ratio one (ones 4)
 let lowered := less catalyzed uncatalyzed
 let meanThrow ← ratio one (ones 5)
 let fracUncat ← if less meanThrow uncatalyzed then ratio meanThrow uncatalyzed else pure one
 let fracCat ← if less meanThrow catalyzed then ratio meanThrow catalyzed else pure one
 let faster := less fracUncat fracCat
 let reactant ← ratio one (ones 2)
 let product ← ratio one (ones 5)
 let enthalpy ← takePart reactant product
 let unchanged := equal enthalpy (← takePart reactant product)
 return lowered && faster && unchanged
def fractionAboveB (meanThrow b : Fraction) : Except String Fraction :=
 if less b meanThrow || equal meanThrow b then pure one else ratio meanThrow b
def fractionAbove (meanThrow : Fraction) : Except String Fraction := do
 let barrier ← ratio one (ones 2)
 if less barrier meanThrow || equal meanThrow barrier then pure one else ratio meanThrow barrier
def reactionKineticsArrheniusForced : Except String Bool := do
 let barrier ← ratio one (ones 2)
 let t1 ← ratio one (ones 10)
 let t2 ← ratio (ones 2) (ones 10)
 let t3 ← ratio (ones 3) (ones 10)
 let rises := less (← fractionAbove t1) (← fractionAbove t2) && less (← fractionAbove t2) (← fractionAbove t3)
 let higher ← ratio (ones 3) (ones 4)
 let slower := less (← fractionAboveB t2 higher) (← fractionAboveB t2 barrier)
 return rises && slower
def reactionThermodynamicsDescentForced : Except String Bool := do
 let reactant ← ratio one (ones 2)
 let barrier ← ratio (ones 7) (ones 10)
 let product ← ratio one (ones 5)
 let activation ← takePart barrier reactant
 let enthalpy ← takePart reactant product
 let positive := less reactant barrier && less activation one
 let exothermic := less product reactant && less enthalpy one
 let descent := less product reactant
 return positive && exothermic && descent
def en (effectiveCharge shellN : Fraction) : Except String Fraction := ratio effectiveCharge (multiply shellN shellN)
def electronegativityBondPolarityForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let four := add two two
 let seven := add four three
 let across := less (← en one two) (← en four two) && less (← en four two) (← en seven two)
 let down := less (← en seven three) (← en seven two)
 let enf ← en seven two
 let enh ← en one one
 let polarity ← if less enh enf then takePart enf enh else takePart enh enf
 let polar := less (← ratio one (ones 10)) polarity
 return across && down && polar
def valence (outer : Fraction) : Except String Fraction :=
 let fullOuter := ones 8
 let half := ones 4
 if less outer half || equal outer half then pure outer else takePart fullOuter outer
def periodicLawValenceRecurrenceForced : Except String Bool := do
 let fullOuter := ones 8
 let half := ones 4
 let two := ones 2
 let three := add two one
 let rising := equal (← valence one) one && equal (← valence three) three && equal (← valence half) half
 let five := add half one
 let six := add half two
 let seven := add half three
 let falling := equal (← valence five) three && equal (← valence six) two && equal (← valence seven) one
 let recurs := equal (← valence half) half && equal fullOuter (add half half)
 return rising && falling && recurs

def testIv8IntermolecularForcesResidualForced : Except String Bool := intermolecularForcesResidualForced
def testIv7StereochemistryChiralityForced : Bool := stereochemistryChiralityForced
def testIv6AcidBasePhFoldRatioForced : Except String Bool := acidBasePhFoldRatioForced
def testIv5CatalysisLowerBarrierForced : Except String Bool := catalysisLowerBarrierForced
def testIv4ReactionKineticsArrheniusForced : Except String Bool := reactionKineticsArrheniusForced
def testIv3ReactionThermodynamicsDescentForced : Except String Bool := reactionThermodynamicsDescentForced
def testIv2ElectronegativityBondPolarityForced : Except String Bool := electronegativityBondPolarityForced
def testIv1PeriodicLawValenceRecurrenceForced : Except String Bool := periodicLawValenceRecurrenceForced
end SFT.Applications.Discovery.ChemistryCallbacks
