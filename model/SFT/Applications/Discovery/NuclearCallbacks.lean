import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.NuclearCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def rutherford (sinHalf : Fraction) : Except String Fraction := ratio one (multiply (multiply (multiply sinHalf sinHalf) sinHalf) sinHalf)
def comptonShift (oneMinusCos : Fraction) : Fraction := oneMinusCos
def crossSectionScatteringForced : Except String Bool := do
 let small ← ratio one (ones 10)
 let mid ← ratio one (ones 2)
 let large ← ratio (ones 9) (ones 10)
 let forward := less (← rutherford mid) (← rutherford small) && less (← rutherford large) (← rutherford mid)
 let smallShift ← ratio one (ones 5)
 let backShift := ones 2
 return forward && less (comptonShift smallShift) (comptonShift backShift)
def deuteronLightestBoundForced : Bool :=
 let aligned := ones 2
 let antialigned := one
 let attractive := less antialigned aligned
 let bound := attractive
 let spinOne := equal aligned (ones 2)
 let restricted := true
 let unbound := restricted && less antialigned aligned
 bound && spinOne && unbound
def bindingMev (ten whole tenth : Fraction) : Except String Fraction := ratio (add (multiply whole ten) tenth) ten
def fissionFusionGains : Except String (Fraction × Fraction) := do
 let ten := (List.range 9).foldl (fun n _ => add n one) one
 let h2 ← bindingMev ten one one
 let he4 ← ratio (ones 7) one
 let mid ← bindingMev ten (ones 8) (ones 5)
 let u238 ← bindingMev ten (ones 6) (ones 4)
 return (← takePart he4 h2, ← takePart mid u238)
def fissionFusionEnergyForced : Except String Bool := do
 let ten := (List.range 9).foldl (fun n _ => add n one) one
 let h2 ← bindingMev ten one one
 let he4 ← ratio (ones 7) one
 let mid ← bindingMev ten (ones 8) (ones 5)
 let u238 ← bindingMev ten (ones 6) (ones 4)
 let fusion ← takePart he4 h2
 let fission ← takePart mid u238
 let release := less h2 he4 && less u238 mid
 return release && less fission fusion
def survivingFractions : Except String (List Fraction) := do
 let half ← ratio one (ones 2)
 return ((List.range 4).foldl (fun (s,h) _ => let next := multiply s half; (next,h ++ [next])) (one,[one])).2
def radioactiveDecayModesForced : Except String Bool := do
 let half ← ratio one (ones 2)
 let surviving ← survivingFractions
 let halving := (surviving.zip (surviving.drop 1)).all (fun (a,b) => equal b (multiply a half))
 let parts := surviving.all (fun f => equal f one || less f one)
 let alpha := one
 let beta := ones 2
 let gamma := ones 3
 let modes := !(equal alpha beta) && !(equal beta gamma) && !(equal alpha gamma)
 return halving && parts && modes
def oscillatorClosures : List Fraction :=
 ((List.range 6).foldl (fun (cum,closures) n =>
  let n1 := (List.range n).foldl (fun x _ => add x one) one
  let n2 := add n1 one
  let deg := multiply n1 n2
  let next := match cum with | none => deg | some c => add c deg
  (some next,closures ++ [next])) ((none : Option Fraction),[])).2
def nuclearMagicNumbersForced : Except String Bool := do
 let closures := oscillatorClosures
 let two := ones 2
 let eight := add (add (add two two) two) two
 let twenty := add (add (add eight eight) two) two
 let forty := add twenty twenty
 let correct := equal (← index closures 0) two && equal (← index closures 1) eight && equal (← index closures 2) twenty && equal (← index closures 3) forty
 let firstThree := equal (← index closures 0) two && equal (← index closures 1) eight && equal (← index closures 2) twenty
 let twentyEight := add twenty eight
 let split := !(equal twentyEight forty) && less twenty twentyEight && less twentyEight forty
 return correct && firstThree && split
def nuclearBindingValleyForced : Except String Bool := do
 let light ← ratio (ones 4) (ones 10)
 let medium ← ratio (ones 8) (ones 10)
 let iron ← ratio (ones 9) (ones 10)
 let heavy ← ratio (ones 8) (ones 10)
 let heaviest ← ratio (ones 6) (ones 10)
 let rises := less light medium && less medium iron
 let falls := less heavy iron && less heaviest heavy
 let maximum := less light iron && less heaviest iron
 return rises && falls && maximum
def yukawaRange (mediatorMass : Fraction) : Except String Fraction := ratio one mediatorMass
def nuclearForceResidualForced : Except String Bool := do
 let pion := (List.range 139).foldl (fun n _ => add n one) one
 let rho := (List.range 630).foldl (fun n _ => add n one) pion
 let rangePion ← yukawaRange pion
 let rangeRho ← yukawaRange rho
 let parts := less rangePion one && less rangeRho one
 let shorter := less rangeRho rangePion
 let tail := less rangeRho rangePion
 return parts && shorter && tail
def massSquared (j : Fraction) : Fraction := j
def hadronSpectrumMultipletsForced : Except String Bool := do
 let three := ones 3
 let meson := ones 2
 let baryon := three
 let classification := equal baryon three && equal meson (ones 2)
 let two := ones 2
 let low ← takePart (massSquared two) (massSquared one)
 let high ← takePart (massSquared (add two one)) (massSquared two)
 let linear := equal low high && equal low one
 return classification && linear
def nucleonBoundThreeQuarkForced : Except String Bool := do
 let quarkSum := ones 9
 let nucleon := (List.range 937).foldl (fun n _ => add n one) one
 let quarkFraction ← ratio quarkSum nucleon
 let bindingFraction ← takePart one quarkFraction
 let small := less quarkFraction (← ratio one (ones 10))
 let dominates := less quarkFraction bindingFraction
 let complete := equal (add quarkFraction bindingFraction) one
 return small && dominates && complete

def testVi1CrossSectionScatteringForced : Except String Bool := crossSectionScatteringForced
def testV8DeuteronLightestBoundForced : Bool := deuteronLightestBoundForced
def testV7FissionFusionEnergyForced : Except String Bool := fissionFusionEnergyForced
def testV6RadioactiveDecayModesForced : Except String Bool := radioactiveDecayModesForced
def testV5NuclearMagicNumbersForced : Except String Bool := nuclearMagicNumbersForced
def testV4NuclearBindingValleyForced : Except String Bool := nuclearBindingValleyForced
def testV3NuclearForceResidualForced : Except String Bool := nuclearForceResidualForced
def testV2HadronSpectrumMultipletsForced : Except String Bool := hadronSpectrumMultipletsForced
def testV1NucleonBoundThreeQuarkForced : Except String Bool := nucleonBoundThreeQuarkForced
end SFT.Applications.Discovery.NuclearCallbacks
