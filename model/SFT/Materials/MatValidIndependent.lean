import SFT.Materials.MatValidExperiment
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.MatValidIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
abbrev Certificates := List (String × Value)
def surface (n : String) : Except String (List String × String) := do
 let rel := "complete-valid-" ++ n ++ "-typed-evidence-vector"
 let axes := [("selected-headline","complete-receipt-bound-membership"),
  ("aggregate-score-or-fit",rel),
  ("outcomes-in-forcing","sealed-law-then-capability-closed-release"),
  ("favourable-only","favourable-adverse-absent-unavailable-unresolved"),
  ("single-universal-scope","each-declared-closure-scope-held"),
  ("invented-empirical-success","explicit-formal-standing-boundary"),
  ("omission-tolerated","omission-tamper-and-boundary-halt"),
  ("permanent-lock","dated-complete-extension-open")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (n : String) (members : List String) (reg v census : Value) (certs : Certificates) : Except String Bool := do
 let identity ← field v "complete_vector_identity"
 let body := Value.object ((← object v).filter (fun p => p.1 != "complete_vector_identity"))
 unless sameValue identity (.text (CanonicalExecutionChunks.identity body)) &&
     sameValue identity (← field reg "evidence_vector_identity") &&
     sameValue (.integer (.ofNat members.length)) (← field (← field reg "vector_claim_counts") n) &&
     SourceExtraction.unique members do return false
 let table ← indexedRows v
 let cs ← indexedRows census
 for cid in members do
  let some row := memberRow table cid | return false
  unless (← strings (← field row "vector_memberships")).contains n do return false
  let some current := memberRow cs cid | return false
  let receipt ← field current "receipt_hash"
  let folder := "claims/" ++ cid ++ "/"
  let candidates := certs.filter (fun p => SFT.Host.Text.isPrefix (folder ++ "certificate").toUTF8.data.toList p.1.toUTF8.data.toList && SFT.Host.Text.isPrefix ".json".toUTF8.data.toList.reverse p.1.toUTF8.data.toList.reverse &&
    !((SFT.Host.Text.chars p.1).drop (SFT.Host.Text.chars folder).length).contains '/' && sameValue (get p.2 "engine_receipt_hash") receipt)
  if candidates.length != 1 then return false
 pure true

def verify (n : String) (reg v census : Value) (certs : Certificates) (sealed : Value) : Except String Value := do
 let members ← strings (← field (← field reg "vector_claim_ids") n)
 let valid ← complete n members reg v census certs
 let (generated,winner) ← surface n
 let candidates ← rows (← field sealed "census") "candidates"
 let received ← candidates.mapM (fun row => str row "candidate_id")
 let decisions ← (← rows sealed "decisions").foldlM (fun (acc : List (String × Bool)) row => do
  let key ← str row "candidate_id"
  pure ((key,truthy (← field row "survives")) :: acc.filter (fun p => p.1 != key))) []
 let same := decisions.length == generated.length && generated.all fun k =>
  (decisions.find? (fun p => p.1 == k)).map Prod.snd == some (k == winner)
 let controls ← rows sealed "controls"
 let flags ← controls.mapM fun row => do pure (truthy (← field row "passed"))
 let survivors := (generated.filter (· == winner)).length
 let passed := sameValue (.array (received.map Value.text)) (.array (generated.map Value.text)) && received.length == 256 && SourceExtraction.unique received &&
  same && survivors == 1 && controls.length == 4 && flags.all id &&
  (← str (← field sealed "closure") "scope") == "depth_independent" && valid
 pure (.object [("passed",.boolean passed),("validated_seal_hash",← field sealed "seal_hash"),
  ("recomputed_from_declared_inputs",.boolean true),("certificate",.object [
   ("candidate_count",.integer (.ofNat received.length)),("unique_survivor_count",.integer (.ofNat survivors)),
   ("complete_member_count",.integer (.ofNat members.length)),("complete_vector_reconstruction",.boolean valid)])])
end SFT.Materials.MatValidIndependent
