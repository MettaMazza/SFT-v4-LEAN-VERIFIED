import SFT.Physics.TeslaOddQuarter
namespace SFT.Physics.TeslaOddQuarterEntryWitnesses
open TeslaOddQuarter
structure Witness where
 name : String
 statement : String
 passed : Bool
def oddPrefixCheck : Bool :=
 match (SFT.Foundation.CommonRefinement.indices 5).mapM (fun n=>oddQuarterCount (.integer (.ofNat (n+1)))) with
 | .error _=>false
 | .ok values=>values == [1,3,5,7,9]
def roleClosureCheck : Bool := (SFT.Foundation.CommonRefinement.indices 31).all fun n=>
 match boundaryRoles (.integer (.ofNat (n+1))) with
 | .error _=>false
 | .ok (_,_,quarters)=>quarters+1 == (n+1)+(n+1)
def evenExclusionCheck : Bool := (SFT.Foundation.CommonRefinement.indices 31).all fun n=>
 match oddQuarterCount (.integer (.ofNat (n+1))) with
 | .error _=>false
 | .ok quarters=>quarters+1 == (n+1)+(n+1)
def witnesses : List Witness := [⟨"odd-prefix","The first five opposed-role modes use one, three, five, seven and nine quarters.",oddPrefixCheck⟩,⟨"role-closure","Every generated quarter count is the predecessor of twice its mode.",roleClosureCheck⟩,⟨"even-exclusion","The adjacent even count is the role-restoring successor, not the opposed-role endpoint.",evenExclusionCheck⟩]
theorem oddPrefixPassed : oddPrefixCheck=true := rfl
theorem roleClosurePassed : roleClosureCheck=true := rfl
theorem evenExclusionPassed : evenExclusionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaOddQuarterEntryWitnesses
