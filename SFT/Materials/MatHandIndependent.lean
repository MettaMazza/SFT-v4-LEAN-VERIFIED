import SFT.Materials.MatHandSource
namespace SFT.Materials.MatHandIndependent
open SFT.Chemistry
open SFT.Host.Canonical ValidationVectorV2Source MatHandSource

def relation : String → Except String String
 | "001" => pure "materials-to-engineering_translation-directed-one-owner-handoff"
 | "002" => pure "materials-to-biology-directed-one-owner-handoff"
 | "003" => pure "materials-to-medicine-directed-one-owner-handoff"
 | "004" => pure "materials-to-earth_environment-directed-one-owner-handoff"
 | "005" => pure "materials-to-astronomy_cosmology-directed-one-owner-handoff"
 | "006" => pure "complete-one-owner-root-traced-consumer-graph"
 | _ => throw "unknown handoff"

def surface (n : String) : Except String (List String × String) := do
 let axes := [("anonymous-cross-branch-result","complete-owned-coordinate"),
  ("overlapping-or-ownerless","exactly-one-owner"),("branch-name-association",← relation n),
  ("copied-law","directed-consumer-edge"),("selected-summary","complete-paired-receipt-records"),
  ("outcome-before-registration","value-free-registry-before-outcomes"),
  ("omission-tolerated","duplicate-missing-or-tampered-halts"),
  ("permanent-branch-lock","dated-complete-extension-open")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (n : String) (r v : Value) : Except String Bool := do
 unless (← identities r v) && sameValue (← field r "target_content_present") (.boolean false) do return false
 if n == "006" then
  let graph ← rows r "complete_owner_dependency_graph"
  let counts ← ["base_claim_count","unique_owner_count","root_reachable_claim_count"].mapM fun k => countEq r k graph.length
  unless counts.all id do return false
  let sizes ← graph.mapM fun row => do pure (← rows row "dependencies").length
  countEq r "dependency_edge_count" (sizes.foldl Nat.add 0)
 else
  let records ← rows (← field v "paired_records") n
  let matchesList ← [("claim_id","paired_claim_ids"),("owner","paired_owner_vectors")].mapM fun (k,key) => do
   let wanted ← strings (← field (← field r key) n)
   let actual ← records.mapM (fun row => str row k)
   pure (sameValue (.array (actual.map Value.text)) (.array (wanted.map Value.text)))
  unless matchesList.all id do return false
  let flags ← records.mapM fun row => do pure (truthy (← field row "all_rows_preserved"))
  return flags.all id

def verify (n : String) (r v sealed : Value) : Except String Value := do
 let valid ← complete n r v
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
   ("complete_external_or_graph_reconstruction",.boolean valid)])])
end SFT.Materials.MatHandIndependent
