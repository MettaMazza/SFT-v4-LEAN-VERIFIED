import SFT.Chemistry.ValidationVectorV2Source
namespace SFT.Materials.MatHandSource
open SFT.Chemistry
open SFT.Host.Canonical ValidationVectorV2Source
def str (v : Value) (k : String) := field v k >>= text
def rows (v : Value) (k : String) := field v k >>= array
def countEq (v : Value) (k : String) (n : Nat) : Except String Bool := do
 pure (sameValue (← field v k) (.integer (.ofNat n)))
def bound (v : Value) (k : String) : Except String Bool := do
 let body := Value.object ((← object v).filter fun p => p.1 != k)
 pure (CanonicalExecutionChunks.identity body == (← str v k))
def identities (r v : Value) : Except String Bool := do
 pure ((← bound r "registry_identity") && (← bound v "complete_vector_identity") &&
   (← str r "registry_identity") == (← str v "registry_identity"))
def verifyFile (files : List File) (row : Value) (key msg : String) : Except String Unit := do
 let b ← fileBytes files (← str row (SFT.Host.Text.append key "_path"))
 unless fileHash b == (← str row (SFT.Host.Text.append key "_sha256")) do throw msg
def checkSurface (number : String) (members : List String) (r v : Value)
    (files : List File) : Except String Checked := do
 unless ← identities r v do throw "Materials HAND frozen identities changed"
 let pairs ← field v "paired_records"
 let mut summaries : List String := []
 let mut sources := []
 if number == "006" then
  let graph ← rows r "complete_owner_dependency_graph"
  let ids ← graph.mapM (fun row => str row "claim_id")
  unless (← countEq r "base_claim_count" graph.length) && SourceExtraction.unique ids &&
      (← countEq r "root_reachable_claim_count" graph.length) do
   throw "HAND-006 complete owner graph changed"
  let edges ← graph.foldlM (fun edges row => do
   verifyFile files row "registration" (SFT.Host.Text.append "HAND-006 registration changed: " (← str row "claim_id"))
   pure (edges + (← rows row "dependencies").length)) 0
  unless ← countEq r "dependency_edge_count" edges do throw "HAND-006 dependency graph incomplete"
  let cross := scalarText (← field r "cross_branch_dependency_edge_count")
  summaries := summaries ++ [(SFT.Host.Text.intercalate "" ["complete owner graph: ", toString (graph.length), " unique owners; ", toString (edges), " dependency edges; ", (cross), " cross-branch edges; all root-traced"])]
  sources ← (← object pairs).foldlM (fun acc pair => do
   (← array pair.2).foldlM (fun xs row => do
    pure ((← strings (← field row "source_ids")).foldl retainSource xs)) acc) []
 else
  let records ← rows pairs number
  unless sameValue (.array ((← records.mapM (fun row => str row "claim_id")).map Value.text)) (.array (members.map Value.text)) do throw "Materials HAND pair changed"
  let owners ← strings (← field (← field r "paired_owner_vectors") number)
  unless sameValue (.array ((← records.mapM (fun row => str row "owner")).map Value.text)) (.array (owners.map Value.text)) do throw "Materials HAND owner vector changed"
  let result ← records.foldlM (fun (acc : List String × List String) row => do
   let cid ← str row "claim_id"
   let _ ← ["registration","certificate","controls","empirical_validation","receipt"].mapM fun k => do
    verifyFile files row k (SFT.Host.Text.intercalate "" ["HAND ", (k), " changed for ", (cid), ""])
   unless truthy (← field row "all_rows_preserved") do throw "HAND external rows omitted"
   let ss ← strings (← field row "source_ids")
   let next := ss.foldl retainSource acc.2
   let owner ← str row "owner"
   let lines := scalarText (← field row "measurement_line_count")
   let receipt ← str row "receipt_hash"
   pure (acc.1 ++ [(SFT.Host.Text.intercalate "" ["", (owner), " owns ", (cid), "; sources=", toString (ss.length), "; evidence-lines=", (lines), "; receipt=", (receipt), ""])],next)) ([],[])
  summaries := result.1
  sources := result.2
 pure ⟨v,summaries,sources⟩
end SFT.Materials.MatHandSource
