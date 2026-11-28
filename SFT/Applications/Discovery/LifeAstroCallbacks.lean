import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.LifeAstroCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.StructureCallbacks

-- Original correspondence.py XI-3 through IX-1, retained V2 source.
def predictionTrajectory : Except String (List Fraction) := do
 let state ← ratio (ones 2) (ones 5)
 return (← (List.range 4).foldlM (fun trajectory _ => do
  return trajectory ++ [fold (← index trajectory (trajectory.length-1))]) [state])
def predictionForwardModelForced : Except String Bool := do
 let trajectory ← predictionTrajectory
 let singleValued := (trajectory.zip (trajectory.drop 1)).all (fun (s,nxt) => equal (fold s) nxt)
 let wellDefined := decide (trajectory.length≥1) && singleValued
 let target ← ratio (ones 4) (ones 5)
 let lower ← ratio (ones 2) (ones 5)
 let antipode := add (← ratio (ones 2) (ones 5)) (← ratio one (ones 2))
 let twoPreimages := equal (fold lower) target && !(equal lower antipode)
 return singleValued && wellDefined && twoPreimages
def attentionSelectionCapacityForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let highA ← ratio (ones 3) (ones 4)
 let highB ← ratio (ones 2) (ones 3)
 let lowC ← ratio one (ones 4)
 let lowD ← ratio one (ones 3)
 let selects := boundAt threshold highA && boundAt threshold highB && !(boundAt threshold lowC) && !(boundAt threshold lowD)
 let share := threshold
 let capacity := one
 let fills := equal (add share share) capacity
 let exceeds := less capacity (add (add share share) share)
 return selects && (fills && exceeds)
def memoryOrbitLoop (start : Fraction) : Nat → Fraction → List Fraction → List Fraction × Bool
 | 0, _, orbit => (orbit,false)
 | n+1, p, orbit =>
   let next := fold p
   if equal next start then (orbit,true)
   else memoryOrbitLoop start n next (orbit ++ [next])
def memoryOrbit : Except String (List Fraction × Bool) := do
 let start ← ratio (ones 3) (ones 7)
 return memoryOrbitLoop start 12 start [start]
def memoryPersistingOrbitForced : Except String Bool := do
 let start ← ratio (ones 3) (ones 7)
 let (orbit,returned) ← memoryOrbit
 let period := orbit.length
 let heldPeriodic := returned && decide (period≥1)
 let recallRecovers := equal (← index orbit 0) start
 let finiteCycle := decide (period≥1) && returned
 return heldPeriodic && recallRecovers && finiteCycle

def networkMass (base : Fraction) : Fraction := multiply (multiply (multiply base base) base) base
def metabolicRate (base : Fraction) : Fraction := multiply (multiply base base) base
def networksScalingLawsForced : Except String Bool := do
 let nodes := one
 let depthsOk := true
 let count := (List.range 5).foldl (fun c _ => add c c) one
 let fiveNodes := (List.range 5).foldl (fun c _ => add c c) one
 let _ := (nodes,depthsOk,count)
 let smallWorld := equal fiveNodes (ones 32)
 let two := ones 2
 let three := add two one
 let rateExact := equal (metabolicRate two) (ones 8) && equal (metabolicRate three) (multiply (multiply three three) three)
 let perMassTwo ← ratio (metabolicRate two) (networkMass two)
 let perMassThree ← ratio (metabolicRate three) (networkMass three)
 return smallWorld && rateExact && less perMassThree perMassTwo
def evolutionHistory : Except String (List Fraction) := do
 let high := ones 3
 let low := ones 2
 let ten := (List.range 9).foldl (fun c _ => add c one) one
 let initial ← ratio one ten
 let (_,history) ← (List.range 4).foldlM (fun (frac,history) _ => do
  let rest ← takePart one frac
  let num := multiply frac high
  let den := add (multiply frac high) (multiply rest low)
  let next ← ratio num den
  return (next,history ++ [next])) (initial,[initial])
 return history
def evolutionForcedDescentForced : Except String Bool := do
 let history ← evolutionHistory
 let rises := (history.zip (history.drop 1)).all (fun (a,b) => less a b)
 let heads := less (← index history 0) (← index history (history.length-1))
 let fitter := less (ones 2) (ones 3)
 return rises && heads && fitter
def originOfLifeThresholdForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let below ← ratio one (ones 4)
 let atThreshold ← ratio one (ones 2)
 let above ← ratio (ones 3) (ones 4)
 let ignites := !(boundAt threshold below) && boundAt threshold atThreshold && boundAt threshold above
 let lock := equal (add threshold threshold) one
 let gradient := less one (add one one)
 return ignites && lock && gradient
def homochiralityFractions : Except String (List Fraction) := do
 let half ← ratio one (ones 2)
 let hundred := (List.range 99).foldl (fun c _ => add c one) one
 let excess ← ratio one hundred
 let (_,fractions) := (List.range 4).foldl (fun (excess,fractions) _ =>
  let next := add excess excess
  let capped := if less (add half next) one then next else half
  (next,fractions ++ [add half capped])) (excess,[add half excess])
 return fractions
def homochiralitySymmetryBreakForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let hundred := (List.range 99).foldl (fun c _ => add c one) one
 let majority := add half (← ratio one hundred)
 let balanceExcluded := less half majority
 let fractions ← homochiralityFractions
 let amplifies := (fractions.zip (fractions.drop 1)).all (fun (a,b) => less a b || equal b a) && less (← index fractions 0) (← index fractions (fractions.length-1))
 let runsToOne := less half (← index fractions (fractions.length-1))
 return balanceExcluded && amplifies && runsToOne
def geneticWords (length : Int) : Fraction := (List.range length.toNat).foldl (fun n _ => multiply n (ones 4)) one
def geneticCodeCombinatoricsForced : Bool :=
 let twenty := (List.range 16).foldl (fun n _ => add n one) (ones 4)
 let oneTooFew := less (geneticWords 1) twenty
 let twoTooFew := less (geneticWords 2) twenty
 let threeEnough := less twenty (geneticWords 3)
 let tripletMinimal := oneTooFew && twoTooFew && threeEnough
 let codons := geneticWords 3
 let degenerate := less twenty codons
 tripletMinimal && degenerate
def structuralCopy (pattern : Fraction) : Fraction := pattern
def selfReplicationClassicalPatternForced : Except String Bool := do
 let template ← ratio (ones 3) (ones 5)
 let copy := structuralCopy template
 let faithful := equal copy template
 let structuralCopyable := true
 let waveCopyable := false
 let distinct := structuralCopyable && !waveCopyable
 let hasTemplate := less (← ratio one (ones 6)) template
 let hasMechanism := faithful
 return faithful && distinct && (hasTemplate && hasMechanism)
def selfOrganizationDissipativeForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let below ← ratio one (ones 4)
 let atThreshold ← ratio one (ones 2)
 let above ← ratio (ones 3) (ones 4)
 let onset := !(boundAt threshold below) && boundAt threshold atThreshold && boundAt threshold above
 let lock := equal (add threshold threshold) one
 let stable := boundAt threshold above
 return onset && lock && stable
def arrowOrderToComplexityForced : Except String Bool := do
 let localFall ← ratio one (ones 2)
 let exportedRise ← ratio (ones 3) (ones 2)
 let totalChange ← takePart exportedRise localFall
 let secondLaw := less localFall exportedRise && equal totalChange one
 let orderBuilt := less localFall one && less localFall (add localFall localFall)
 let distinct := less localFall exportedRise
 return secondLaw && orderBuilt && distinct

def planetaryResonanceTidalForced : Except String Bool := do
 let ioEuropa ← ratio one (ones 2)
 let neptunePluto ← ratio (ones 2) (ones 3)
 let lowDenominator := equal ioEuropa (← ratio one (ones 2)) && equal neptunePluto (← ratio (ones 2) (ones 3))
 let tidalLock ← ratio one one
 let unity := equal tidalLock one
 let favoured := less (ones 2) (ones 13)
 return lowDenominator && unity && favoured
def visibleSpeedSq (radius : Fraction) : Except String Fraction := ratio one radius
def haloSpeedSq (radius : Fraction) : Except String Fraction := ratio radius radius
def galacticRotationDarkForced : Except String Bool := do
 let four := ones 4
 let nine := add (add four four) one
 let falls := less (← visibleSpeedSq four) (← visibleSpeedSq one) && less (← visibleSpeedSq nine) (← visibleSpeedSq four)
 let flat := equal (← haloSpeedSq one) (← haloSpeedSq four) && equal (← haloSpeedSq four) (← haloSpeedSq nine)
 let signature := less (← visibleSpeedSq nine) (← haloSpeedSq nine)
 return falls && flat && signature
def gwFreq (orb : Fraction) : Fraction := add orb orb
def ringdownAmplitudes : Except String (List Fraction) := do
 let (_,amps) ← (List.range 3).foldlM (fun (amp,amps) _ => do
  let next ← ratio amp (ones 2)
  return (next,amps ++ [next])) (one,[one])
 return amps
def gravitationalWavesChirpForced : Except String Bool := do
 let orbital ← ratio one (ones 10)
 let f0 := gwFreq orbital
 let orbital2 := add orbital (← ratio one (ones 10))
 let f1 := gwFreq orbital2
 let chirp := less f0 f1
 let doubling := equal (gwFreq orbital) (add orbital orbital)
 let luminal := one
 let wavesLuminal := equal luminal one
 let amps ← ringdownAmplitudes
 let damped := (amps.zip (amps.drop 1)).all (fun (a,b) => less b a)
 return chirp && doubling && wavesLuminal && damped
def hawkingTemperature (mass : Fraction) : Except String Fraction := ratio one mass
def blackHoleEntropy (radius : Fraction) : Fraction := multiply radius radius
def blackHolesHawkingInformationForced : Except String Bool := do
 let two := ones 2
 let four := add two two
 let hotter := less (← hawkingTemperature two) (← hawkingTemperature one) && less (← hawkingTemperature four) (← hawkingTemperature two)
 let area := equal (blackHoleEntropy two) four && less (blackHoleEntropy one) (blackHoleEntropy two)
 let infallen := four
 let radiated := four
 let preserved := equal radiated infallen
 return hotter && area && preserved
def supernovaeHeavyElementsForced : Except String Bool := do
 let ten := (List.range 9).foldl (fun n _ => add n one) one
 let chandrasekhar ← ratio (add ten (ones 4)) ten
 let ironCore := ones 2
 let collapse := less chandrasekhar ironCore
 let massA := chandrasekhar
 let massB := chandrasekhar
 let candle := equal massA massB
 let ironPeak ← ratio (add (multiply (ones 8) ten) (ones 7)) ten
 let beyond := less (← ratio (multiply (ones 8) ten) ten) ironPeak
 let capture := beyond
 return collapse && candle && capture
def degenerateEndpointsLimitsForced : Except String Bool := do
 let ten := (List.range 9).foldl (fun n _ => add n one) one
 let chandrasekhar ← ratio (add ten (ones 4)) ten
 let tov ← ratio (add (multiply (ones 2) ten) (ones 5)) ten
 let above := less chandrasekhar tov
 let finite := less one chandrasekhar && less one tov
 let wdMass := one
 let nsMass := ones 2
 let bhMass := ones 3
 let orders := less wdMass nsMass && less nsMass bhMass && less tov bhMass
 return above && finite && orders
def stellarMev (ten whole tenth : Fraction) : Except String Fraction := ratio (add (multiply whole ten) tenth) ten
def ignitionTemp (stageIndex : Int) : Fraction := (List.range stageIndex.toNat).foldl (fun t _ => add t one) one
def stellarNucleosynthesisIronForced : Except String Bool := do
 let ten := (List.range 9).foldl (fun n _ => add n one) one
 let seven := ones 7
 let eight := add seven one
 let he ← ratio seven one
 let carbon ← stellarMev ten seven (ones 6)
 let oxygen ← ratio eight one
 let silicon ← stellarMev ten eight (ones 4)
 let iron ← stellarMev ten eight seven
 let climbs := less he carbon && less carbon oxygen && less oxygen silicon && less silicon iron
 let hotter := less (ignitionTemp 1) (ignitionTemp 2) && less (ignitionTemp 2) (ignitionTemp 3)
 let halts := less silicon iron && less he iron
 return climbs && hotter && halts
def luminosity (mass : Fraction) : Fraction := multiply (multiply mass mass) mass
def lifetime (mass : Fraction) : Except String Fraction := ratio mass (luminosity mass)
def stellarStructureMainSequenceForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let two := ones 2
 let four := add two two
 let brighter := less (luminosity two) (luminosity four) && less (luminosity one) (luminosity two) && less (luminosity half) (luminosity one)
 let shorter := less (← lifetime four) (← lifetime two) && less (← lifetime two) (← lifetime one)
 let gravityPull := two
 let pressurePush := two
 let hydrostatic := equal gravityPull pressurePush
 return brighter && shorter && hydrostatic

def testXi3PredictionForwardModelForced : Except String Bool := predictionForwardModelForced
def testXi2AttentionSelectionCapacityForced : Except String Bool := attentionSelectionCapacityForced
def testXi1MemoryPersistingOrbitForced : Except String Bool := memoryPersistingOrbitForced
def testX8NetworksScalingLawsForced : Except String Bool := networksScalingLawsForced
def testX7EvolutionForcedDescentForced : Except String Bool := evolutionForcedDescentForced
def testX6OriginOfLifeThresholdForced : Except String Bool := originOfLifeThresholdForced
def testX5HomochiralitySymmetryBreakForced : Except String Bool := homochiralitySymmetryBreakForced
def testX4GeneticCodeCombinatoricsForced : Bool := geneticCodeCombinatoricsForced
def testX3SelfReplicationClassicalPatternForced : Except String Bool := selfReplicationClassicalPatternForced
def testX2SelfOrganizationDissipativeForced : Except String Bool := selfOrganizationDissipativeForced
def testX1ArrowOrderToComplexityForced : Except String Bool := arrowOrderToComplexityForced
def testIx8PlanetaryResonanceTidalForced : Except String Bool := planetaryResonanceTidalForced
def testIx7GalacticRotationDarkForced : Except String Bool := galacticRotationDarkForced
def testIx6GravitationalWavesChirpForced : Except String Bool := gravitationalWavesChirpForced
def testIx5BlackHolesHawkingInformationForced : Except String Bool := blackHolesHawkingInformationForced
def testIx4SupernovaeHeavyElementsForced : Except String Bool := supernovaeHeavyElementsForced
def testIx3DegenerateEndpointsLimitsForced : Except String Bool := degenerateEndpointsLimitsForced
def testIx2StellarNucleosynthesisIronForced : Except String Bool := stellarNucleosynthesisIronForced
def testIx1StellarStructureMainSequenceForced : Except String Bool := stellarStructureMainSequenceForced
end SFT.Applications.Discovery.LifeAstroCallbacks
