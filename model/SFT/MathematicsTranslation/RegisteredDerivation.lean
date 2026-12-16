import SFT.MathematicsTranslation.DerivationSteps
import SFT.Chemistry.HandoffSource

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.RegisteredDerivation
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
open DerivationSteps

def names (v : Value) (k : String) := field v k >>= strings
def falseAt (v : Value) (k : String) := sameValue (get v k) (.boolean false)
def expectString (v : Value) (k s : String) := sameValue (get v k) (.text s)

def readStep (kind : Kind) (v : Value) : Except String Step := do
  let fields ← object v
  let deps ← match fields.lookup "dependency_claims" with
    | none => pure []
    | some value => strings value
  let conclusion ← match kind with
    | .reconstruction => str v "conclusion"
    | .sourceValidity => pure (match get v "conclusion" with | .text s => s | _ => "")
  return ⟨← str v "step_id",← str v "rule",← names v "premises",← names v "check_ids",deps,conclusion⟩

def validate (kind : Kind) (v : Value) (routeKeys allowedRules : List String)
    (evaluate : Value → Except String Bool) : Except String Value := do
  let (schema,outcome,proofKind,transferKey,formulaKey,quoteKey) := match kind with
    | .reconstruction => ("sft-v3-openai-2026-native-derivation/1","PROVED","constructive_proof",
        "upstream_proof_used_as_premise","native_formula","translated_quantifier_and_conjunct_order")
    | .sourceValidity => ("sft-v3-openai-2026-source-validity-disproof/2","DISPROVED","validity_contradiction",
        "native_reconstruction_used_as_validity_premise","sft_validity_proposition","quoted_quantifier_and_conjunct_order")
  unless expectString v "schema" schema && expectString v "proof_outcome" outcome &&
      expectString v "proof_kind" proofKind do throw "unexpected registered schema, outcome or proof kind"
  unless falseAt v "outcome_axis_present" && falseAt v transferKey do throw "forbidden verdict or transfer premise"
  if routeKeys.any (fun k => k == "outcome" || k == "verdict") then throw "verdict coordinate in route grammar"
  let formula ← str v formulaKey
  if (SFT.Host.Text.chars formula).all Char.isWhitespace then throw "registered proposition missing"
  if kind == .sourceValidity then
    let negation ← str v "registered_negation"
    if (SFT.Host.Text.chars negation).all Char.isWhitespace || !SFT.Host.Text.contains negation formula then throw "registered statement is not the named validity negation"
  let quantifiers ← rows v "source_quantifier_and_conjunct_order"
  unless !quantifiers.isEmpty && sameValue (.array quantifiers) (← field v quoteKey) do throw "logical shape changed"
  if kind == .sourceValidity then
    unless (← names v "source_declared_axioms") == ["propext","Classical.choice","Quot.sound"] do throw "unexpected frozen source axiom vector"
  let deps ← names v "dependencies"
  if deps.isEmpty || deps.eraseDups.length != deps.length then throw "dependencies missing or duplicated"
  if kind == .sourceValidity then
    unless ["SFT-FOUNDATION-ADMISSION-ENFORCEMENT-001","SFT-MATH-LOGIC-PROOF-001"].all deps.contains do throw "pre-existing admission/proof laws are missing"
  let checks ← rows v "checks"
  if checks.isEmpty then throw "executable checks missing"
  let mut checkIds := []
  for check in checks do
    let name ← str check "check_id"
    if checkIds.contains name then throw ("duplicate check: " ++ name)
    unless ← evaluate check do throw ("failed check: " ++ name)
    checkIds := name :: checkIds
  let steps ← (← rows v "steps").mapM (readStep kind)
  DerivationSteps.validate kind allowedRules deps checkIds steps
  let base := [("claim_id",← field v "claim_id"),("proof_outcome",Value.text outcome),
    ("source_statement_hash",← field v "source_statement_hash"),("dependency_count",.integer (.ofNat deps.length)),
    ("step_count",.integer (.ofNat steps.length)),("check_count",.integer (.ofNat checks.length)),
    ("outcome_axis_present",.boolean false)]
  let formulaHash := Value.text (CanonicalExecutionChunks.identity (.text formula))
  match kind with
  | .reconstruction =>
    let grammar ← names v "witness_grammar"
    if grammar.isEmpty || grammar.eraseDups.length != grammar.length then throw "witness grammar missing or duplicated"
    if (SFT.Host.Text.chars (← str v "arbitrary_input_certificate")).all Char.isWhitespace then throw "arbitrary-input or exhaustive-witness certificate missing"
    return .object (base ++ [("native_formula_hash",formulaHash),("translation_hash",← field v "translation_hash"),
      ("all_checks_passed",.boolean true),("all_steps_reach_terminal",.boolean true),("upstream_proof_used_as_premise",.boolean false)])
  | .sourceValidity =>
    let negationHash := CanonicalExecutionChunks.identity (← field v "registered_negation")
    return .object (base ++ [("target_hash",formulaHash),("negation_hash",.text negationHash),
      ("axiom_count",.integer (.ofNat (← names v "source_declared_axioms").length)),
      ("actual_contradiction_derived",.boolean true),("native_reconstruction_transferred",.boolean false)])

end SFT.MathematicsTranslation.RegisteredDerivation
