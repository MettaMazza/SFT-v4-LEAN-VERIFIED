import SFT.Physics.GrandLockObservationAnalysis

import SFT.Host.ListIteration
namespace HistoricalSelection
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Physics
open SFT.Physics.RunningConvergenceMeasurement SFT.Physics.GrandLockDependency

-- This reproduces the frozen wording screen. It assigns no scientific sign.
def terms : List String :=
 ["unfavourable","unfavorable","non-overlap","mismatch","tension","not observed","not directly"]

def screened (statement result : String) : Bool :=
 let combined := SFT.Host.Text.lowerAscii (statement ++ " " ++ result)
 terms.any fun token => SFT.Host.Text.contains combined token

def row (r : Value) : Except String (String × Bool) := do
 let name ← text (← field r "claim_id")
 let selected := screened (← text (← field r "registered_statement")) (← text (← field r "exact_result"))
 let .boolean stored ← field r "unfavorable_or_scope_boundary_retained"
   | throw "non-Boolean wording flag"
 unless selected == stored do throw ("wording flag differs for " ++ name)
 return (name,selected)

-- Expose the decision argument so both directions can be proved by cases.
def verdict {xs ys : List String} : Decidable (xs = ys) → Bool
 | .isTrue _ => true
 | .isFalse _ => false

def agrees (xs ys : List String) : Bool := verdict (inferInstance : Decidable (xs = ys))

theorem exactDecision {xs ys : List String} (d : Decidable (xs = ys)) :
    verdict d = true ↔ xs = ys := by
 cases d with
 | isTrue h => exact ⟨fun _ => h, fun _ => rfl⟩
 | isFalse h =>
   constructor
   · intro impossible
     change false = true at impossible
     cases impossible
   · intro equal
     exact False.elim (h equal)

theorem exactOrder (xs ys : List String) : agrees xs ys = true ↔ xs = ys :=
 exactDecision (inferInstance : Decidable (xs = ys))

def key := "unfavorable_or_scope_boundary_ids"

def reconstruct (pre record : Value) : Except String (List String × List String) := do
 let rows ← (← array (← field pre "physics_claims")).mapM row
 let ids := rows.map Prod.fst
 let selected := (rows.filter Prod.snd).map Prod.fst
 unless ids.length == 347 && (unique ids).length == 347 do throw "census differs"
 unless GrandLockObservationAnalysis.adverseExact selected ids do throw "original list conditions failed"
 let .integer count ← field pre "unfavorable_or_scope_boundary_count" | throw "invalid count"
 unless decide (count = Int.ofNat selected.length) do throw "selected count differs"
 for source in [pre,record] do
   unless agrees ids (← stringList (← field source "physics_claim_ids")) do throw "census order differs"
   unless agrees selected (← stringList (← field source key)) do throw "selected IDs or order differ"
 return (ids,selected)
end HistoricalSelection
