import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ReconciliationWitness
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
def natural (row : Value) (k : String) : Except String Nat := do
 let .integer (.ofNat n) ← field row k | throw ("expected nonnegative integer " ++ k)
 return n
def expected := [55,26,30,28,42,22,16,28,28,22,8]
def countWitness (i : Nat) (vector row : Value) : Except String Bool := do
 if i ≤ 10 then
   let n := (expected.drop (i-1)).head!
   let rs ← strings (← field row "receipt_hashes")
   return (← natural row "claim_count") == n && rs.length == n && rs.eraseDups.length == n
 if i == 11 then
   return (← natural row "claim_count") == 8 && (← natural row "boundary_record_count") == 305 &&
    (← natural vector "boundary_record_count") == 305 && truthy (← field row "favorable_adverse_absent_unresolved_and_boundary_rows_preserved")
 return (← natural row "covered_pre_validation_claims") == 305 && (← natural row "unique_claim_ids") == 305 &&
  (← natural row "unique_receipt_hashes") == 305 && (← natural row "completed_family_count") == 22 &&
  (← natural row "open_only_valid_and_hand") == 18 && truthy (← field row "all_named_groups_and_boundary_rows_present")
def isFalse : Value → Bool | .boolean false => true | _ => false
def handWitness (i : Nat) (_vector row : Value) : Except String Bool := do
 match i with
 | 1 => return isFalse (← field row "ownership_transfer") && isFalse (← field row "duplicate_owner")
 | 2 => return truthy (← field row "boundary_explicit") && (← rows row "empirical_branch_owns").length == 4
 | 3 => return truthy (← field row "joined_only_by_registered_target")
 | 4 => return isFalse (← field row "premise_role") && truthy (← field row "correspondence_must_preserve_SFT_boundary")
 | 5 => return truthy (← field row "lawful_extension_open") && isFalse (← field row "permanent_lock") &&
     truthy (← field row "new_claim_requires_full_protocol")
 | _ => return (← natural row "pre_handoff_closed")+(← natural row "registered_handoff_obligations") == 323 &&
    (← natural row "expected_post_handoff_total") == 323 && (← natural row "frozen_census_total") == 323 &&
    truthy (← field row "single_owner_required")
def readWitness (check : Nat → Value → Value → Except String Bool) (i : Nat)
 (decode : ByteArray → Except String Value) (files : List File) (path hash : String) : Except String Bool := do
 let bytes ← fileBytes files path
 if fileHash bytes != hash then return false
 let vector ← decode bytes
 let rs ← rows vector "records"
 let some row := (rs.drop (if i == 0 then rs.length-1 else i-1)).head? | throw "IndexError"
 check i vector (← field row "exact_observation")
end SFT.MathematicsTranslation.ReconciliationWitness
