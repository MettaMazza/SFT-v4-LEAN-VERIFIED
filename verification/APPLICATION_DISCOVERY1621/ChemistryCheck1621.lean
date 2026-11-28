import SFT.Applications.Discovery.ChemistryCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ChemistryCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testIv8IntermolecularForcesResidualForced" (← lift testIv8IntermolecularForcesResidualForced)
 require "testIv7StereochemistryChiralityForced" testIv7StereochemistryChiralityForced
 require "testIv6AcidBasePhFoldRatioForced" (← lift testIv6AcidBasePhFoldRatioForced)
 require "testIv5CatalysisLowerBarrierForced" (← lift testIv5CatalysisLowerBarrierForced)
 require "testIv4ReactionKineticsArrheniusForced" (← lift testIv4ReactionKineticsArrheniusForced)
 require "testIv3ReactionThermodynamicsDescentForced" (← lift testIv3ReactionThermodynamicsDescentForced)
 require "testIv2ElectronegativityBondPolarityForced" (← lift testIv2ElectronegativityBondPolarityForced)
 require "testIv1PeriodicLawValenceRecurrenceForced" (← lift testIv1PeriodicLawValenceRecurrenceForced)
 require "Coulomb zero denominator guard" (match coulomb (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "VDW zero denominator guard" (match vdw (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "shell zero denominator guard" (match en one (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "negative chiral count retains original empty range" (equal (stereoisomers (-1)) one)
 require "zero chiral count retains One" (equal (stereoisomers 0) one)
 require "three chiral centres give eight" (equal (stereoisomers 3) (fraction 8 1))
 require "kinetic saturation at threshold" (← lift do return equal (← fractionAbove half) one)
 require "kinetic saturation above threshold" (← lift do return equal (← fractionAbove one) one)
 require "general barrier saturates before division" (← lift do return equal (← fractionAboveB one (fraction 0 1)) one)
 require "general barrier equality saturates before division" (← lift do return equal (← fractionAboveB (fraction 0 1) (fraction 0 1)) one)
 require "full outer occupancy preserves guarded-take error" (match valence (fraction 8 1) with | .error _ => true | .ok _ => false)
 require "overfull occupancy preserves guarded-take error" (match valence (fraction 9 1) with | .error _ => true | .ok _ => false)
 let vals ← ([1,2,3,4,5,6,7] : List Nat).mapM (fun n => lift (valence (fraction (Int.ofNat n) 1)))
 require "valence rising and falling sequence" (sameList vals [fraction 1 1,fraction 2 1,fraction 3 1,fraction 4 1,fraction 3 1,fraction 2 1,fraction 1 1])
 let ratios ← ([2,3] : List Nat).mapM (fun n => lift do let r := fraction (Int.ofNat n) 1; ratio (← vdw r) (← coulomb r))
 require "residual to Coulomb ratios" (sameList ratios [fraction 1 16,fraction 1 81])
 IO.FS.writeFile "work/chemistry_values1621.tsv" (append (intercalate "\n" [intercalate "\t" ["valence",intercalate "," (vals.map fractionText)],intercalate "\t" ["residual_ratios",intercalate "," (ratios.map fractionText)]]) "\n")
