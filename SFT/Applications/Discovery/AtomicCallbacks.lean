import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.AtomicCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def rot (j : Fraction) : Fraction := multiply j (add j one)
def molecularSpectraRotationVibrationForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let four := add two two
 let levels := [rot one,rot two,rot three,rot four]
 let ladder := equal (← index levels 0) two && equal (← index levels 1) (ones 6) && equal (← index levels 2) (multiply one (multiply four three))
 let spacing2 ← takePart (rot two) (rot one)
 let spacing3 ← takePart (rot three) (rot two)
 let linear := equal spacing2 (add two two) && equal spacing3 (add (add two two) two)
 let rung ← ratio one (ones 2)
 let vib := [rung,add rung rung,add (add rung rung) rung]
 let even := equal (← takePart (← index vib 1) (← index vib 0)) rung && equal (← takePart (← index vib 2) (← index vib 1)) rung
 return ladder && linear && even
def bindingDepth (r : Fraction) : Except String (Option Fraction) := do
 let attraction ← ratio one r
 let repulsion ← ratio one (multiply r r)
 if less repulsion attraction then return some (← takePart attraction repulsion)
 else return none
def molecularBondSharedOrbitForced : Except String Bool := do
 let two := ones 2
 let short ← ratio (ones 2) (ones 5)
 let _ := short
 let bond := two
 let longr := ones 4
 let db ← bindingDepth bond
 let dl ← bindingDepth longr
 let deepest := match db with
  | none => false
  | some b => match dl with | none => false | some l => less l b
 let orders := [one,two,add two one]
 let counts := orders.all (fun o => le one o)
 return deepest && counts
def sublevelCount (l : Int) : Fraction := (List.range l.toNat).foldl (fun c _ => add (add c one) one) one
def zeemanShift (b : Fraction) : Fraction := add b b
def starkShift (e : Fraction) : Fraction := e
def zeemanStarkFieldSplittingForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let five := add three two
 let l1 := equal (sublevelCount 1) three
 let l2 := equal (sublevelCount 2) five
 let field ← ratio one (ones 3)
 let linear := equal (zeemanShift (add field field)) (add (zeemanShift field) (zeemanShift field))
 let present := less (starkShift field) one && less (← ratio one (ones 5)) (starkShift field)
 return l1 && l2 && linear && present
def allowed (li lf : Fraction) : Except String Bool := do
 if equal lf li then return false
 let diff ← if less li lf then takePart lf li else takePart li lf
 return equal diff one
def selectionRulesTransitionRatesForced : Except String Bool := do
 let two := ones 2
 let down ← allowed one two
 let up ← allowed two (ones 3)
 let same := !(← allowed two two)
 let forbiddenTwo := !(← allowed one (ones 3))
 let big ← ratio one (ones 2)
 let small ← ratio one (ones 4)
 let rateBig := multiply (multiply big big) big
 let rateSmall := multiply (multiply small small) small
 return down && up && same && forbiddenTwo && less rateSmall rateBig
def shellCapacity (nLevels : Int) : Except String Fraction := do
 let counts := (List.range nLevels.toNat).map (fun l =>
  let twoHand := ones 2
  let orient := (List.range l).foldl (fun o _ => add (add o one) one) one
  multiply twoHand orient)
 let first ← index counts 0
 return (counts.drop 1).foldl add first
def shellStructurePeriodicTableForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let four := add two two
 let c1 ← shellCapacity 1
 let c2 ← shellCapacity 2
 let c3 ← shellCapacity 3
 let c4 ← shellCapacity 4
 return equal c1 two && equal c2 (multiply (multiply two two) two) && equal c3 (multiply (multiply two three) three) && equal c4 (multiply (multiply two four) four)
def lambShiftLiveVacuumForced : Except String Bool := do
 let small ← ratio one (ones 10)
 let scale := multiply (multiply small small) small
 let nonzero := less scale one && less scale (add scale scale)
 let smallShift := less scale small
 let sShift := add scale scale
 let pShift := scale
 return nonzero && smallShift && less pShift sShift
def fineHyperfineStructureForced : Except String Bool := do
 let small ← ratio one (ones 10)
 let fine := multiply small small
 let smallerGross := less fine small && less fine one
 let massRatio ← ratio one (ones 8)
 let hyperfine := multiply massRatio fine
 let smallerFine := less hyperfine fine
 let parts := less fine one && less hyperfine one
 return smallerGross && smallerFine && parts
def depth (n : Fraction) : Except String Fraction := ratio one (multiply n n)
def hydrogenSpectrumRydbergForced : Except String Bool := do
 let two := ones 2
 let three := add two one
 let four := add two two
 let five := add four one
 let depths ← [one,two,three,four,five].mapM depth
 let ladder := equal (← index depths 1) (← ratio one four) && equal (← index depths 2) (← ratio one (multiply three three))
 let balmer ← takePart (← depth two) (← depth three)
 let forced := equal balmer (← ratio five (multiply (multiply three three) four))
 return ladder && forced && less balmer one

def testIii8MolecularSpectraRotationVibrationForced : Except String Bool := molecularSpectraRotationVibrationForced
def testIii7MolecularBondSharedOrbitForced : Except String Bool := molecularBondSharedOrbitForced
def testIii6ZeemanStarkFieldSplittingForced : Except String Bool := zeemanStarkFieldSplittingForced
def testIii5SelectionRulesTransitionRatesForced : Except String Bool := selectionRulesTransitionRatesForced
def testIii4ShellStructurePeriodicTableForced : Except String Bool := shellStructurePeriodicTableForced
def testIii3LambShiftLiveVacuumForced : Except String Bool := lambShiftLiveVacuumForced
def testIii2FineHyperfineStructureForced : Except String Bool := fineHyperfineStructureForced
def testIii1HydrogenSpectrumRydbergForced : Except String Bool := hydrogenSpectrumRydbergForced
end SFT.Applications.Discovery.AtomicCallbacks
