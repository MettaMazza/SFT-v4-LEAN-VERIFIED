import SFT.Applications.Discovery.NuclearCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.NuclearCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testVi1CrossSectionScatteringForced" (← lift testVi1CrossSectionScatteringForced)
 require "testV8DeuteronLightestBoundForced" testV8DeuteronLightestBoundForced
 require "testV7FissionFusionEnergyForced" (← lift testV7FissionFusionEnergyForced)
 require "testV6RadioactiveDecayModesForced" (← lift testV6RadioactiveDecayModesForced)
 require "testV5NuclearMagicNumbersForced" (← lift testV5NuclearMagicNumbersForced)
 require "testV4NuclearBindingValleyForced" (← lift testV4NuclearBindingValleyForced)
 require "testV3NuclearForceResidualForced" (← lift testV3NuclearForceResidualForced)
 require "testV2HadronSpectrumMultipletsForced" (← lift testV2HadronSpectrumMultipletsForced)
 require "testV1NucleonBoundThreeQuarkForced" (← lift testV1NucleonBoundThreeQuarkForced)
 require "Rutherford values" (← lift do return equal (← rutherford (fraction 1 10)) (fraction 10000 1) && equal (← rutherford half) (fraction 16 1) && equal (← rutherford (fraction 9 10)) (fraction 10000 6561))
 require "Rutherford denominator guard" (match rutherford (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "Yukawa denominator guard" (match yukawaRange (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "six original oscillator closures" (sameList oscillatorClosures [fraction 2 1,fraction 8 1,fraction 20 1,fraction 40 1,fraction 70 1,fraction 112 1])
 require "four decay halvings" (← lift do return sameList (← survivingFractions) [one,half,fraction 1 4,fraction 1 8,fraction 1 16])
 let (fusion,fission) ← lift fissionFusionGains
 require "exact fusion and fission gains" (equal fusion (fraction 59 10) && equal fission (fraction 21 10))
 require "source mediator ranges" (← lift do return equal (← yukawaRange (fraction 140 1)) (fraction 1 140) && equal (← yukawaRange (fraction 770 1)) (fraction 1 770))
 require "binding unit denominator guard" (match bindingMev (fraction 0 1) one one with | .error _ => true | .ok _ => false)
 IO.FS.writeFile "work/nuclear_values1620.tsv" (append (intercalate "\n" [intercalate "\t" ["closures",intercalate "," (oscillatorClosures.map fractionText)],intercalate "\t" ["survival",intercalate "," ((← lift survivingFractions).map fractionText)],intercalate "\t" ["gains",fractionText fusion,fractionText fission]]) "\n")
