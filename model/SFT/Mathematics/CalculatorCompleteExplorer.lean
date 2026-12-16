import SFT.Mathematics.CalculatorCompleteEvidence
import SFT.Mathematics.CalculatorCompleteController
namespace SFT.Mathematics.CalculatorCompleteExplorer
open SFT.Host SFT.Host.Canonical
open CalculatorCompleteEvidence
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
-- Projections of the original LawSpec and candidate_records outputs; instantiated
-- from the corresponding native entries, not a second scientific grammar.
set_option genInjectivity false in
structure Spec where
 claimId : String
 title : String
 statement : String
 dependencies : List String
 grammarBoundary : String
 exactResult : String
 laws : List String
 limitations : String
 dimensionSizes : List Nat
 candidateIds : List String
 survivorId : String
 witnesses : List (String × Bool)

theorem Spec.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} (h : Spec.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Spec.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Spec.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} : Spec.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Spec.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  constructor
  · exact Spec.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    rfl

set_option genInjectivity false in
structure Explorer where
 specs : List Spec
 census : List CensusRow := []
 registrations : List (String × List String) := []

theorem Explorer.mk.inj {x0 x1 x2 y0 y1 y2} (h : Explorer.mk x0 x1 x2 = Explorer.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Explorer.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Explorer.mk x0 x1 x2 = Explorer.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Explorer.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def claimIds (e : Explorer) : List String := e.specs.map Spec.claimId
def spec (e : Explorer) (claimId : String) : Except String Spec :=
 match e.specs.find? (fun s => Text.equal s.claimId claimId) with
 | some s => .ok s
 | none => .error (Text.append "unknown registered Mathematics claim " (CalculatorCompleteController.quoted claimId))
-- Python dictionary construction retains the last row for each duplicate key.
def censusRow (e : Explorer) (claimId : String) : Option CensusRow :=
 e.census.reverse.find? (fun row => Text.equal row.claimId claimId)
def summary (e : Explorer) (claimId : String) : Except String Value := do
 let s ← spec e claimId
 let row := censusRow e claimId
 let hash := match row with | none => .null | some r => r.receiptHash
 let admitted := match row with | none => false | some r => r.modelAdmitted
 pure (.object [("claim_id",.text s.claimId),("title",.text s.title),("statement",.text s.statement),
 ("dependencies",.array (s.dependencies.map Value.text)),("grammar_boundary",.text s.grammarBoundary),
 ("exact_result",.text s.exactResult),("laws",.array (s.laws.map Value.text)),("limitations",.text s.limitations),
 ("candidate_count",.integer (.ofNat (s.dimensionSizes.foldl (·*·) 1))),
 ("receipt_hash",hash),("model_admitted",.boolean admitted)])
def summaries (e : Explorer) : Except String (List Value) := (claimIds e).mapM (summary e)
def dependencies (e : Explorer) (id : String) : List String :=
 match e.registrations.find? (fun row => Text.equal row.1 id) with
 | some row => row.2
 | none => match e.specs.find? (fun s => Text.equal s.claimId id) with
   | none => []
   | some s => s.dependencies
-- The explicit stack is the source recursive DFS: enter marks visited before
-- children; leave appends after children, including cycles and shared parents.
set_option genInjectivity false in
inductive Visit where
 | enter (id : String)
 | leave (id : String)

theorem Visit.enter.inj {id id_1 : String} (h : Visit.enter id = Visit.enter id_1) :
    id = id_1 := by
  cases h
  exact rfl

theorem Visit.enter.inj_iff {id id_1 : String} :
    Visit.enter id = Visit.enter id_1 ↔ id = id_1 := by
  constructor
  · exact Visit.enter.inj
  · rintro h0
    cases h0
    rfl

theorem Visit.leave.inj {id id_1 : String} (h : Visit.leave id = Visit.leave id_1) :
    id = id_1 := by
  cases h
  exact rfl

theorem Visit.leave.inj_iff {id id_1 : String} :
    Visit.leave id = Visit.leave id_1 ↔ id = id_1 := by
  constructor
  · exact Visit.leave.inj
  · rintro h0
    cases h0
    rfl

def chainLoop (e : Explorer) : Nat → List Visit → List String → List String → List String
 | 0,_,_,ordered => ordered
 | fuel+1,todo,seen,ordered => match todo with
   | [] => ordered
   | task::rest => match task with
     | .leave id => chainLoop e fuel rest seen (ordered ++ [id])
     | .enter id => if seen.any (Text.equal id) then chainLoop e fuel rest seen ordered
       else chainLoop e fuel (((dependencies e id).map Visit.enter) ++ [.leave id] ++ rest) (id::seen) ordered
def dependencyChain (e : Explorer) (id : String) : List String :=
 let edges := (e.registrations.map (fun r => r.2.length)).foldl (·+·) 0 + (e.specs.map (fun s => s.dependencies.length)).foldl (·+·) 0
 let nodes := 1 + e.registrations.length + e.specs.length + edges
 chainLoop e (1+2*nodes+edges) [.enter id] [] []
def replay (e : Explorer) (claimId : String) : Except String Value := do
 let s ← spec e claimId
 let survivors := s.candidateIds.filter (Text.equal s.survivorId)
 let hash := match censusRow e claimId with | none => .null | some r => r.receiptHash
 pure (.object [("kind",.text "calculator_law_replay_not_engine_admission"),("claim_id",.text claimId),
 ("candidate_count",.integer (.ofNat s.candidateIds.length)),("eliminated_count",.integer (.ofNat (s.candidateIds.length-survivors.length))),
 ("survivor_id",.text s.survivorId),("witness_results",.array (s.witnesses.map fun (n,b) => .array [.text n,.boolean b])),
 ("dependency_chain",.array ((dependencyChain e claimId).map Value.text)),("official_receipt_hash",hash),
 ("locally_replayed",.boolean (survivors.length==1 && s.witnesses.all Prod.snd)),("engine_admission_issued",.boolean false)])
def replayJSON (e : Explorer) (claimId : String) : Except String String := (replay e claimId).map CalculatorCompleteJSON.document
end SFT.Mathematics.CalculatorCompleteExplorer
