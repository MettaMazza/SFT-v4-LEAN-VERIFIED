import SFT.MathematicsTranslation.ObligationIndependentChecks
import SFT.MathematicsTranslation.DerivationSteps
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationIndependentProof
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource DerivationSteps
abbrev hash := CanonicalExecutionChunks.identity
def truthAt (v : Value) (k : String) := sameValue (get v k) (.boolean true)
def falseAt (v : Value) (k : String) := sameValue (get v k) (.boolean false)
def allowed := ["dependency_composition","exact_source_extraction","validity_assumption","definition_elimination",
  "carrier_conflict","contradiction","negation_introduction","nontransfer"]

def visit (graph : List (String × List String)) : Nat → List String → List String → Except String (List String)
  | _, [], seen => .ok seen
  | 0, _::_, _ => .error "incomplete premise traversal"
  | n+1, x::pending, seen => do
    if seen.contains x then visit graph n pending seen
    else
      let some parents := graph.lookup x | throw "missing premise"
      visit graph n (parents.reverse ++ pending) (x::seen)

def certificate (kind : Kind) (spec : Value) : Except String Value := do
  let validity := kind == .sourceValidity
  let formulaKey := if validity then "sft_validity_proposition" else "native_formula"
  if validity then
    unless (← str spec "schema") == "sft-v3-openai-2026-source-validity-disproof/2" do throw "schema mismatch"
    unless (← str spec "proof_outcome") == "DISPROVED" && (← str spec "proof_kind") == "validity_contradiction" do throw "target outcome mismatch"
    unless falseAt spec "outcome_axis_present" && falseAt spec "native_reconstruction_used_as_validity_premise" do throw "outcome selection or native transfer present"
    unless SFT.Host.Text.contains (← str spec "registered_negation") (← str spec formulaKey) do throw "negated target mismatch"
    unless (← strings (← field spec "source_declared_axioms")) == ObligationIndependentChecks.axioms do throw "source axiom vector mismatch"
    unless sameValue (get spec "source_quantifier_and_conjunct_order") (get spec "quoted_quantifier_and_conjunct_order") do throw "quotation changed logical shape"
  let checks ← rows spec "checks"
  if checks.isEmpty || (validity && checks.length != 5) then throw "check count mismatch"
  let mut ids := []
  for row in checks do
    let name ← str row "check_id"
    if ids.contains name then throw "duplicate check identity"
    let passed ← if validity then ObligationIndependentChecks.validity row else ObligationIndependentChecks.check row
    unless passed do throw "executable check failed"
    ids := name :: ids
  let deps ← strings (← field spec "dependencies")
  if deps.isEmpty || deps.eraseDups.length != deps.length then throw "missing or duplicate dependency"
  if validity && !["SFT-FOUNDATION-ADMISSION-ENFORCEMENT-001","SFT-MATH-LOGIC-PROOF-001"].all deps.contains then throw "governing law missing"
  let steps ← rows spec "steps"
  if steps.isEmpty || (validity && steps.length != 10) then throw "step count mismatch"
  let mut graph : List (String × List String) := []
  let mut used : List String := []
  let mut rules : List String := []
  let mut terminals : List String := []
  for row in steps do
    let name ← str row "step_id"
    let rule := match get row "rule" with | .text s => s | _ => ""
    let parents ← strings (← field row "premises")
    if (!validity && name.isEmpty) || (graph.lookup name).isSome || (validity && !allowed.contains rule) then throw "step identity or rule mismatch"
    unless parents.all (fun k => (graph.lookup k).isSome) do throw "non-topological proof"
    unless (← strings (← field row "check_ids")).all ids.contains do throw "unknown check citation"
    let bound ← strings (← field row "dependency_claims")
    unless bound.all deps.contains do throw "unknown dependency citation"
    if !bound.isEmpty && rule != "dependency_composition" then throw "dependency introduced by wrong rule"
    if sameValue (get row "conclusion") (.text (terminal kind)) then terminals := name::terminals
    graph := (name,parents)::graph
    used := bound ++ used
    rules := rule :: rules
  unless deps.all used.contains do throw "incomplete dependency use"
  let some (last,_) := graph.head? | throw "missing proof rows"
  if terminals != [last] || (validity && rules.head? != some "nontransfer") then throw "terminal mismatch"
  if validity && !["validity_assumption","contradiction","negation_introduction","nontransfer"].all rules.contains then throw "actual contradiction chain incomplete"
  let reached ← visit graph (graph.foldl (fun n r => n+r.2.length) 1) [last] []
  unless graph.all (fun r => reached.contains r.1) do throw "orphan step"
  if !validity then
    unless (← str spec "proof_outcome") == "PROVED" && (← str spec "proof_kind") == "constructive_proof" do throw "proof outcome mismatch"
    unless falseAt spec "outcome_axis_present" && falseAt spec "upstream_proof_used_as_premise" do throw "forbidden authority"
    unless sameValue (get spec "source_quantifier_and_conjunct_order") (get spec "translated_quantifier_and_conjunct_order") do throw "logical shape mismatch"
  let base := [("claim_id",← field spec "claim_id"),("proof_outcome",Value.text (if validity then "DISPROVED" else "PROVED")),
    ("source_statement_hash",← field spec "source_statement_hash"),("dependency_count",.integer (.ofNat deps.length)),
    ("step_count",.integer (.ofNat steps.length)),("check_count",.integer (.ofNat checks.length)),("outcome_axis_present",.boolean false)]
  if validity then
    return .object (base ++ [("target_hash",.text (hash (← field spec formulaKey))),("negation_hash",.text (hash (← field spec "registered_negation"))),
      ("axiom_count",.integer 3),("actual_contradiction_derived",.boolean true),("native_reconstruction_transferred",.boolean false)])
  return .object (base ++ [("native_formula_hash",.text (hash (← field spec formulaKey))),("translation_hash",← field spec "translation_hash"),
    ("all_checks_passed",.boolean true),("all_steps_reach_terminal",.boolean true),("upstream_proof_used_as_premise",.boolean false)])

end SFT.MathematicsTranslation.ObligationIndependentProof
