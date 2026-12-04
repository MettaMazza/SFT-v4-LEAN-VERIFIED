import SFT.SocialCollectiveSystems.PreferentialFlow
namespace SFT.SocialCollectiveSystems.PreferentialFlowEntryWitnesses
def conservationCheck : Bool := (List.range 7).all PreferentialFlow.conservationCheck
def orderCheck : Bool := (List.range 6).all PreferentialFlow.orderCheck
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"conservation","Every pair completes One.",conservationCheck⟩,⟨"order","Majority rises strictly.",orderCheck⟩]
theorem conservationCheckPassed : conservationCheck=true := rfl
theorem orderCheckPassed : orderCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.PreferentialFlowEntryWitnesses
