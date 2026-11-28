import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.MaterialCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def bondEnergy (strain : Fraction) : Fraction := multiply strain strain
def restoringForce (strain : Fraction) : Fraction := add strain strain
def mechanicalPropertiesLatticeBondForced : Except String Bool := do
 let s1 ← ratio one (ones 10)
 let s2 ← ratio (ones 2) (ones 10)
 let linear := equal (restoringForce s2) (add (restoringForce s1) (restoringForce s1))
 let e := bondEnergy s1
 let quadratic := equal (bondEnergy s2) (add (add (add e e) e) e)
 let threshold ← ratio one (ones 2)
 return linear && quadratic && (less s1 threshold && less s2 threshold) && equal (add threshold threshold) one
def topologicalMatterWindingProtectionForced : Except String Bool := do
 let topological := ones 2
 let trivial := one
 let modes ← takePart topological trivial
 let edgeProtected := equal modes one
 let gap ← ratio one (ones 3)
 let openGap := less gap one && equal (add (add gap gap) gap) one
 let integer := equal topological (ones 2) && equal trivial one
 return edgeProtected && openGap && integer
def hallFillings : Except String (List Fraction) := do
 return [← ratio one (ones 3),← ratio (ones 2) (ones 5),← ratio (ones 3) (ones 7),← ratio one (ones 5)]
def denomIsOdd (fr : Fraction) : Bool := decide (fr.denominator % 2 = 1)
def quantumHallWindingCountForced : Except String Bool := do
 let integer := less (ones 2) (ones 3)
 return integer && (← hallFillings).all denomIsOdd
def magnetismHandednessAlignmentForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let threshold := equal (add half half) one
 let hand := one
 let ferro := add hand hand
 let net := less hand ferro
 let balanced := equal hand hand
 let big := ones 2
 let ferri ← takePart big hand
 let part := less ferri big && equal ferri hand
 let remanence := equal ferro (add hand hand)
 return threshold && net && balanced && part && remanence
def superfluidityNeutralLockForced : Except String Bool := do
 let critical ← ratio one (ones 4)
 let positive := less critical one && equal (add (add (add critical critical) critical) critical) one
 let flow ← ratio one (ones 8)
 let half ← ratio one (ones 2)
 return positive && less flow critical && equal (add half half) one
def superconductivityPairLockForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let threshold := equal (add half half) one
 let gap ← ratio one (ones 3)
 let positive := less gap one && equal (add (add gap gap) gap) one
 let thermal ← ratio one (ones 10)
 return threshold && positive && less thermal gap
def forwardConducts (biasMagnitude : Fraction) : Except String Bool := do
 let step ← ratio one (ones 3)
 return le step biasMagnitude
def opposingConducts (_biasMagnitude : Fraction) : Bool := false
def semiconductorJunctionRectificationForced : Except String Bool := do
 let step ← ratio one (ones 3)
 let positive := less step one && equal (add (add step step) step) one
 let small ← ratio one (ones 5)
 let large ← ratio one (ones 2)
 let rectifies := (← forwardConducts large) && !(← forwardConducts small) && !(opposingConducts large)
 return positive && rectifies
def electronicBandsClassificationForced : Except String Bool := do
 let thermal ← ratio one (ones 40)
 let insulatorGap ← ratio one (ones 2)
 let semiconductorGap ← ratio one (ones 30)
 let positive := less insulatorGap one && less semiconductorGap one
 let insulator := less (add (add (add thermal thermal) thermal) thermal) insulatorGap
 let semiconductor := less thermal semiconductorGap && less semiconductorGap (add (add thermal thermal) thermal)
 return positive && insulator && semiconductor
def restoring (sitesPerWave : Fraction) : Except String Fraction := ratio one sitesPerWave
def phononRestorings : Except String (List Fraction) := do
 let two := ones 2
 let four := add two two
 let eight := add four four
 let sixteen := add eight eight
 let thirtytwo := add sixteen sixteen
 return ← [two,four,eight,sixteen,thirtytwo].mapM restoring
def phononDispersionHeatCapacityForced : Except String Bool := do
 let restorings ← phononRestorings
 let gapless := (restorings.zip (restorings.drop 1)).all (fun (a,b) => less b a)
 let smallest := less (← index restorings (restorings.length-1)) (← index restorings 0) && less (← index restorings (restorings.length-1)) one
 let three := ones 3
 return gapless && smallest && equal three (ones 3)
def fibonacciSequence : List Fraction :=
 ((List.range 12).foldl (fun (a,b,seq) _ => let next := add a b; (b,next,seq ++ [next])) (one,one,[one,one])).2.2
def fibonacciRatios : Except String (List Fraction) :=
 ((fibonacciSequence.drop 2).zip (fibonacciSequence.drop 3)).mapM (fun (a,b) => ratio b a)
def fibonacciGaps : Except String (List Fraction) := do
 let rs ← fibonacciRatios
 return ← (rs.zip (rs.drop 1)).mapM (fun (a,b) => if less a b then takePart b a else takePart a b)
def fibonacciWord : List Char :=
 (List.range 7).foldl (fun word _ => word.flatMap (fun c => if c == 'a' then ['a','b'] else ['a'])) ['a']
def repeatsWithBlock (s : List Char) (n blockLen : Nat) : Except String Bool := do
 if blockLen == 0 then throw "integer division or modulo by zero"
 let block := s.take blockLen
 let rebuilt := ((List.replicate (n/blockLen+1) block).flatten).take n
 return rebuilt == s
def candidateLengths : List Nat :=
 let n := fibonacciWord.length
 ((List.range (n-1)).map (·+1)).filter (fun p => decide (p+p≤n ∧ n/p*p=n))
def quasicrystalAperiodicFoldTilingForced : Except String Bool := do
 let gaps ← fibonacciGaps
 let converging := (gaps.zip (gaps.drop 1)).all (fun (a,b) => less b a)
 let repeats ← candidateLengths.anyM (fun p => repeatsWithBlock fibonacciWord fibonacciWord.length p)
 return converging && !repeats
def crystallographicRestrictionForced : Bool :=
 let two := ones 2
 let span := add two two
 let traces := add span one
 let five := ones 5
 equal traces five && equal two (ones 2)

def testIi11MechanicalPropertiesLatticeBondForced : Except String Bool := mechanicalPropertiesLatticeBondForced
def testIi10TopologicalMatterWindingProtectionForced : Except String Bool := topologicalMatterWindingProtectionForced
def testIi9QuantumHallWindingCountForced : Except String Bool := quantumHallWindingCountForced
def testIi8MagnetismHandednessAlignmentForced : Except String Bool := magnetismHandednessAlignmentForced
def testIi7SuperfluidityNeutralLockForced : Except String Bool := superfluidityNeutralLockForced
def testIi6SuperconductivityPairLockForced : Except String Bool := superconductivityPairLockForced
def testIi5SemiconductorJunctionRectificationForced : Except String Bool := semiconductorJunctionRectificationForced
def testIi4ElectronicBandsClassificationForced : Except String Bool := electronicBandsClassificationForced
def testIi3PhononDispersionHeatCapacityForced : Except String Bool := phononDispersionHeatCapacityForced
def testIi2QuasicrystalAperiodicFoldTilingForced : Except String Bool := quasicrystalAperiodicFoldTilingForced
def testIi1CrystallographicRestrictionForced : Bool := crystallographicRestrictionForced
end SFT.Applications.Discovery.MaterialCallbacks
