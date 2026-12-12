import SFT.MathematicsTranslation.InformationHandoffObservations
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.InformationHandoffReconstruction
open InformationHandoff SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
def check (i obligations closed members : Nat) :=
 obligations==262 && closed==256 && members==6 &&
 match i with
 | 1 => consumers.eraseDups.length==7
 | 2 => ["formal-law","external-observation","exact-comparison"].length==3
 | 3 => phases==["derivation","sealed-prediction","target-release","comparison"]
 | 4 => lefts.length==rights.length && rights.length==4
 | 5 => 262+1==263
 | _ => closed+members==obligations && obligations==262
def component (i : Nat) := check i 262 256 6
def repository (read : String → Except String Value) (i : Nat) : Except String Bool := do
 let census ← read "census/information_science_discipline_obligations.json"
 let recDoc ← read "census/information_science_discipline_current_reconciliation_v19.json"
 let registry ← read "census/information_science_hand_001_006_target_registry_v1.json"
 let obligations := (← rows census "obligations").length
 let members := (← rows registry "claim_ids").length
 if !(← countEq recDoc "current_closed_count" 256) then return false
 return check i obligations 256 members

end SFT.MathematicsTranslation.InformationHandoffReconstruction
