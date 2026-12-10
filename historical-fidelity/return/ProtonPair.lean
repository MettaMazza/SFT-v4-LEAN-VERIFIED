import SFT.Physics.HistoricalProton
open SFT.Physics SFT.Host.Canonical HistoricalProton RestoredComparisons
open LeptonIntervals RunningConvergenceMeasurement

def fractionText (q : Rat) := toString q.num ++ "/" ++ toString q.den
def flags (pair : Bool × Bool) := toString pair.1 ++ " " ++ toString pair.2
def describe (name : String) (p : Bounds) : IO Unit := do
 let answer ← IO.ofExcept (insideTarget (.ok p))
 IO.println (String.intercalate " " [name,fractionText p.1,fractionText p.2,flags answer])

def expectedLabel (result : Except String String) (label error : String) : IO String := do
 match result with
 | .ok x =>
   unless x == label do throw (IO.userError "unexpected label")
   return "retained"
 | .error e =>
   unless e == error do throw (IO.userError e)
   return "rejected"

-- Both historical inner readers see the very same decimal strings.
-- Evaluate overlap and containment independently of their required signs.
def comparison (centre width : String) : IO Unit := do
 let row : Value := .object [("value",.text centre),("standard_uncertainty",.text width)]
 let record : Value := .object [("source",.object [("row",row)])]
 let t ← IO.ofExcept (TerminalProtonMeasurement.sourceIntervalFromRecord record)
 let (p,q) ← IO.ofExcept (proton t)
 let old ← expectedLabel (ProtonComparisonMeasurement.protonClassificationRow row)
   ProtonComparisonMeasurement.protonLabel "proton/electron adverse comparison was erased"
 let later ← expectedLabel (TerminalProtonMeasurement.classificationFromRecord record)
   TerminalProtonMeasurement.label "terminal proton prediction left the complete CODATA interval"
 IO.println (String.intercalate " " [centre,width,flags p,flags q,old,later])

def main : IO Unit := do
 unless starts == [13,193,793] do throw (IO.userError "cubic grid changed")
 for n in starts do
   IO.println ("root " ++ fractionText (← IO.ofExcept (pureRoot n)))
 let pureValue ← IO.ofExcept pureRatio
 unless add (add third third) third == unitQ && unitQ.blt pureValue do
   throw (IO.userError "tripling or scale check failed")
 let e ← IO.ofExcept (pureRoot 13)
 unless (multiply e e).blt third do throw (IO.userError "electron share")
 describe "pure" (pureValue,pureValue)
 let externalValue ← IO.ofExcept scaled
 describe "external" (externalValue,externalValue)
 for fine in [false,true] do
   let tag := if fine then "fine" else "coarse"
   describe (tag ++ " bare") (← IO.ofExcept (base fine false))
   describe (tag ++ " muon") (← IO.ofExcept (base fine true))
   describe (tag ++ " no-muon") (← IO.ofExcept (dressed fine false 4 true))
   for k in [1,2,3,4] do
     let inverse ← IO.ofExcept (AlphaRatio.inverseFineStructure (some (.integer (.ofNat k))))
     IO.println ("inverse " ++ toString k ++ " " ++ fractionText (BoundaryGrowth.asFraction inverse))
     for transport in [false,true] do
       let mode := if transport then "full" else "leading"
       describe (tag ++ " " ++ mode ++ " " ++ toString k) (← IO.ofExcept (dressed fine true k transport))
 for (c,u) in [("1836.152673426","0.000000032"),("1836.3254488124","0.000000001"),
               ("1836.3254488124","0.000000000001"),("1836.1526734253128","0.00000000000005"),
               ("1836.24","0.1"),("100","0.1"),("1836.15267389","0.000001")] do
   comparison c u
