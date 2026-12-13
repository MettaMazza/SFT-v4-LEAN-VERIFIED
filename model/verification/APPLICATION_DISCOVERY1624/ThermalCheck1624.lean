import SFT.Applications.Discovery.ThermalCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ThermalCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testI10MaxwellDemonLandauerEraseCostForced" (← lift testI10MaxwellDemonLandauerEraseCostForced)
 require "testI9BoseEinsteinCondensationLockForced" (← lift testI9BoseEinsteinCondensationLockForced)
 require "testI8IrreversibilityRecurrenceReconciliationForced" (← lift testI8IrreversibilityRecurrenceReconciliationForced)
 require "cold occupation whole" (← lift do return equal (← groundOccupation (fraction 3 10)) one)
 require "threshold takes thermal branch" (← lift do return equal (← groundOccupation half) half)
 require "warm occupation complement" (← lift do return equal (← groundOccupation (fraction 7 10)) (fraction 3 10))
 require "One occupation preserves guarded-take error" (match groundOccupation one with | .error _ => true | .ok _ => false)
 require "orbit denominator guard" (match orbitPeriod (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "original source period counts" (← lift do return sameList (← recurrencePeriods) [fraction 2 1,fraction 4 1,fraction 3 1,fraction 10 1])
 require "original population recurrence60" (decide ((← lift recurrenceCount)=60))
 require "unit orbit period One" (← lift do return equal (← orbitPeriod one) one)
 require "nonreturning original64step bound retains count65" (← lift do return equal (← orbitPeriod (fraction 2 1)) (fraction 65 1))
 require "LCM zero pair preserves division error" (match lcm 0 0 with | .error _ => true | .ok _ => false)
 require "LCM zero nonzero returns zero" (decide ((← lift (lcm 0 3))=0))
 require "LCM original signed product convention" (decide ((← lift (lcm (-4) 6))=(-12)))
 IO.FS.writeFile "work/thermal_values1624.tsv" (append (intercalate "\n" [intercalate "\t" ["periods",intercalate "," ((← lift recurrencePeriods).map fractionText)],intercalate "\t" ["population_recurrence",toString (← lift recurrenceCount)]]) "\n")
 require "testI7FluctuationDissipationSharedOrbitForced" (← lift testI7FluctuationDissipationSharedOrbitForced)
 require "testI6PhaseTransitionAtThresholdForced" (← lift testI6PhaseTransitionAtThresholdForced)
 require "testI5QuantumStatisticsBoseFermiForced" testI5QuantumStatisticsBoseFermiForced
 require "testI4FourThermodynamicLawsForced" (← lift testI4FourThermodynamicLawsForced)
 require "testI3CanonicalDistributionMaxCountForced" (← lift testI3CanonicalDistributionMaxCountForced)
 require "testI2EntropyConfigurationCountSecondLawForced" (← lift testI2EntropyConfigurationCountSecondLawForced)
 require "testI1TemperatureMeanThrowRateForced" (← lift testI1TemperatureMeanThrowRateForced)
 require "finite fluctuation orbit" (← lift do return sameList (← orbit (fraction 7 1)) [fraction 1 7,fraction 2 7,fraction 4 7])
 require "nonreturn orbit preserves twelve append limit" (decide ((← lift (orbit (fraction 2 1))).length=13))
 require "threshold equality short-circuits take" (!(← lift (orderParamAbove half half)))
 require "negative count original empty range" (equal (configurationCount (-1)) one)
 require "canonical five occupations" (← lift do return sameList (← canonicalOccupations) [one,half,fraction 1 4,fraction 1 8,fraction 1 16])
 require "source six population throws" (← lift do return sameList (← populationThrows) [fraction 2 3,fraction 3 7,fraction 4 9,fraction 3 11,fraction 3 5,fraction 6 13])
