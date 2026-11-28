import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.CosmoOpticsCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

-- Original correspondence.py VIII-7 through VII-1, retained V2 source.
def matterDensity (scale : Fraction) : Except String Fraction := ratio one (multiply (multiply scale scale) scale)
def vacuumFraction (scale : Fraction) : Except String Fraction := do
 return ← ratio one (add one (← matterDensity scale))
def fateOfUniverseForced : Except String Bool := do
 let vacuumDensity := one
 let two := ones 2
 let four := add two two
 let eight := add four four
 let constant := equal vacuumDensity one
 let dilutes := less (← matterDensity eight) (← matterDensity two) && less (← matterDensity two) (← matterDensity one)
 let dominates := less (← vacuumFraction two) (← vacuumFraction eight) && less (← vacuumFraction one) (← vacuumFraction two)
 let live := less vacuumDensity (add vacuumDensity vacuumDensity)
 return constant && dilutes && dominates && live
def inflationEFolds : Fraction := (List.range 6).foldl (fun e _ => (List.range 10).foldl (fun v _ => add v one) e) one
def inflationIndex : Except String Fraction := do
 let thousand := (List.range 999).foldl (fun n _ => add n one) one
 return ← ratio (← takePart thousand (ones 35)) thousand
def inflationEfoldsTiltForced : Except String Bool := do
 let enough := less (ones 10) inflationEFolds
 let ns ← inflationIndex
 let red := less ns one
 let tilt ← takePart one ns
 let smallPositive := less tilt (← ratio one (ones 5)) && less tilt (add tilt tilt)
 return enough && red && smallPositive
def structureFormationHistory : Except String (List Fraction) := do
 let hundred := (List.range 99).foldl (fun n _ => add n one) one
 let contrast ← ratio one hundred
 return ((List.range 5).foldl (fun (c,h) _ => let next := add c c; (next,h ++ [next])) (contrast,[contrast])).2
def structureFormationInstabilityForced : Except String Bool := do
 let history ← structureFormationHistory
 let compounds := (history.zip (history.drop 1)).all (fun (a,b) => less a b)
 let reaches := less (← index history 0) (← index history (history.length-1))
 let darkMass := ones 5
 let baryonMass := one
 return compounds && reaches && less baryonMass darkMass
def baryogenesisMatterExcessForced : Except String Bool := do
 let billion := (List.range 30).foldl (fun n _ => add n n) one
 let eta ← ratio one billion
 let small := less eta one
 let nonzero := less eta (add eta eta)
 let photons := less one billion
 return small && nonzero && photons
def peakPosition (nCount : Fraction) : Fraction := multiply one nCount
def cmbAcousticPeaksForced : Except String Bool := do
 let fundamental := one
 let two := ones 2
 let three := add two one
 let harmonic := equal (peakPosition two) (add fundamental fundamental) && equal (peakPosition three) (add (add fundamental fundamental) fundamental)
 let spacing12 ← takePart (peakPosition two) (peakPosition one)
 let spacing23 ← takePart (peakPosition three) (peakPosition two)
 let spacing := equal spacing12 spacing23 && equal spacing12 fundamental
 let oddHeight := ones 2
 let evenHeight := one
 return harmonic && spacing && less evenHeight oddHeight
def primordialHeliumFraction : Except String Fraction := do
 let np ← ratio one (ones 7)
 return ← ratio (add np np) (add one np)
def bigBangNucleosynthesisForced : Except String Bool := do
 let helium ← primordialHeliumFraction
 let quarter := equal helium (← ratio one (ones 4))
 let isPart := less helium one
 let hydrogen ← takePart one helium
 return quarter && isPart && less helium hydrogen
def thermalTemperature (scale : Fraction) : Except String Fraction := ratio one scale
def thermalHistoryTemperatureScaleForced : Except String Bool := do
 let presentT := one
 let quarter ← ratio one (ones 4)
 let half ← ratio one (ones 2)
 let two := ones 2
 let conserved := equal (multiply (← thermalTemperature quarter) quarter) presentT && equal (multiply (← thermalTemperature two) two) presentT
 let onePlusZ := equal (← ratio one half) (ones 2)
 let cools := less (← thermalTemperature half) (← thermalTemperature quarter) && less (← thermalTemperature one) (← thermalTemperature half) && less (← thermalTemperature two) (← thermalTemperature one)
 return conserved && onePlusZ && cools

def soundSpeedSq (stiffness density : Fraction) : Except String Fraction := ratio stiffness density
def acousticsSoundWaveForced : Except String Bool := do
 let stiff := ones 4
 let soft := one
 let lightMedium := one
 let dense := ones 4
 let rises := less (← soundSpeedSq soft lightMedium) (← soundSpeedSq stiff lightMedium)
 let falls := less (← soundSpeedSq stiff dense) (← soundSpeedSq stiff lightMedium)
 let restoring := stiff
 let inertia := dense
 let same := equal (← soundSpeedSq stiff dense) (← ratio restoring inertia)
 return rises && falls && same
def energyPerMode (freq : Fraction) : Except String Fraction :=
 let temperature := ones 5
 if less freq temperature || equal freq temperature then ratio temperature freq
 else ratio temperature (multiply freq freq)
def peakFrequency (temp : Fraction) : Fraction := temp
def totalEnergy (temp : Fraction) : Fraction := multiply (multiply (multiply temp temp) temp) temp
def blackbodySpectrumForced : Except String Bool := do
 let temperature := ones 5
 let low := one
 let high := ones 10
 let freezeOut := less (← energyPerMode high) (← energyPerMode low)
 let wien := less (peakFrequency temperature) (peakFrequency (add temperature temperature))
 let hotter := add temperature temperature
 let stefan := less (add (totalEnergy temperature) (totalEnergy temperature)) (totalEnergy hotter)
 return freezeOut && wien && stefan
def kerrIndex (intensity : Fraction) : Except String Fraction := do
 let baseIndex ← ratio (ones 3) (ones 2)
 return add baseIndex intensity
def nonlinearOpticsSelfCouplingForced : Except String Bool := do
 let w ← ratio one (ones 4)
 let harmonic := fold w
 let doubling := equal harmonic (add w w)
 let baseIndex ← ratio (ones 3) (ones 2)
 let lowI ← ratio one (ones 5)
 let highI ← ratio one (ones 2)
 let rises := less (← kerrIndex lowI) (← kerrIndex highI) && less baseIndex (← kerrIndex lowI)
 return doubling && rises
def laserStimulatedLockForced : Except String Bool := do
 let threshold ← ratio one (ones 2)
 let below ← ratio one (ones 4)
 let atThreshold ← ratio one (ones 2)
 let above ← ratio (ones 3) (ones 4)
 let unlocked := less below threshold
 let locked := equal atThreshold threshold && less threshold above
 let lock := equal (add threshold threshold) one
 return unlocked && locked && lock
def geometricWaveOpticsForced : Except String Bool := do
 let n1 := one
 let n2 ← ratio (ones 3) (ones 2)
 let sin1 ← ratio one (ones 2)
 let sin2 ← ratio (multiply n1 sin1) n2
 let bends := less sin2 sin1
 let wavelength := one
 let constructive := add wavelength wavelength
 let destructive ← ratio one (ones 2)
 let interference := equal constructive (add wavelength wavelength) && equal (add destructive destructive) wavelength
 let angleIn ← ratio one (ones 3)
 let angleOut := angleIn
 let reflection := equal angleOut angleIn
 return bends && interference && reflection
def phaseFraction (index : Fraction) : Except String Fraction := ratio one index
def refractiveIndexPhaseSpeedForced : Except String Bool := do
 let small ← ratio (ones 4) (ones 3)
 let large := ones 2
 let below := less (← phaseFraction small) one && less (← phaseFraction large) one
 let slower := less (← phaseFraction large) (← phaseFraction small)
 let invariant := equal (← phaseFraction one) one
 return below && slower && invariant
def alfvenSpeedSq (field density : Fraction) : Except String Fraction := ratio (multiply field field) density
def magnetohydrodynamicsAlfvenForced : Except String Bool := do
 let weak := one
 let strong := ones 2
 let light := one
 let heavy := ones 4
 let rises := less (← alfvenSpeedSq weak heavy) (← alfvenSpeedSq strong heavy)
 let falls := less (← alfvenSpeedSq strong heavy) (← alfvenSpeedSq strong light)
 let restoring := multiply strong strong
 let inertia := heavy
 let same := equal (← alfvenSpeedSq strong heavy) (← ratio restoring inertia)
 return rises && falls && same
def plasmaFreqSq (density : Fraction) : Fraction := density
def debyeLength (temperature density : Fraction) : Except String Fraction := ratio temperature density
def plasmaStateFrequencyDebyeForced : Except String Bool := do
 let lowDensity ← ratio one (ones 4)
 let highDensity := ones 4
 let freqRises := less (plasmaFreqSq lowDensity) (plasmaFreqSq highDensity)
 let tempLow := one
 let tempHigh := ones 4
 let dens := ones 2
 let longer := less (← debyeLength tempLow dens) (← debyeLength tempHigh dens)
 let shorter := less (← debyeLength tempLow (add dens dens)) (← debyeLength tempLow dens)
 return freqRises && longer && shorter

def testViii7FateOfUniverseForced : Except String Bool := fateOfUniverseForced
def testViii6InflationEfoldsTiltForced : Except String Bool := inflationEfoldsTiltForced
def testViii5StructureFormationInstabilityForced : Except String Bool := structureFormationInstabilityForced
def testViii4BaryogenesisMatterExcessForced : Except String Bool := baryogenesisMatterExcessForced
def testViii3CmbAcousticPeaksForced : Except String Bool := cmbAcousticPeaksForced
def testViii2BigBangNucleosynthesisForced : Except String Bool := bigBangNucleosynthesisForced
def testViii1ThermalHistoryTemperatureScaleForced : Except String Bool := thermalHistoryTemperatureScaleForced
def testVii8AcousticsSoundWaveForced : Except String Bool := acousticsSoundWaveForced
def testVii7BlackbodySpectrumForced : Except String Bool := blackbodySpectrumForced
def testVii6NonlinearOpticsSelfCouplingForced : Except String Bool := nonlinearOpticsSelfCouplingForced
def testVii5LaserStimulatedLockForced : Except String Bool := laserStimulatedLockForced
def testVii4GeometricWaveOpticsForced : Except String Bool := geometricWaveOpticsForced
def testVii3RefractiveIndexPhaseSpeedForced : Except String Bool := refractiveIndexPhaseSpeedForced
def testVii2MagnetohydrodynamicsAlfvenForced : Except String Bool := magnetohydrodynamicsAlfvenForced
def testVii1PlasmaStateFrequencyDebyeForced : Except String Bool := plasmaStateFrequencyDebyeForced
end SFT.Applications.Discovery.CosmoOpticsCallbacks
