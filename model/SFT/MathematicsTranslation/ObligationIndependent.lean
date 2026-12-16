import SFT.Host.Utf8Read
import SFT.MathematicsTranslation.ObligationIndependentProof
import SFT.MathematicsTranslation.GeneratedEvidence

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource DerivationSteps
abbrev hash := CanonicalExecutionChunks.identity
abbrev Axis := String × List String × String
def fixedAxes : List Axis := [
  ("source_binding",["stale-or-paraphrased-artifact", "exact-frozen-artifact"],"exact-frozen-artifact"),
  ("quotation",["weakened-or-substituted-proposition", "exact-statement-and-quantifier-quotation"],"exact-statement-and-quantifier-quotation"),
  ("axiom_evidence",["axiom-vector-hidden-or-assumed-empty", "nonempty-source-axiom-vector-exposed"],"nonempty-source-axiom-vector-exposed"),
  ("carrier_evidence",["necessary-source-component-omitted", "necessary-source-component-exposed"],"necessary-source-component-exposed"),
  ("governing_law",["invented-validity-rule", "preexisting-admission-and-domain-laws"],"preexisting-admission-and-domain-laws"),
  ("contradiction_chain",["inadmissibility-asserted-without-negated-target", "assume-valid-and-derive-actual-contradiction"],"assume-valid-and-derive-actual-contradiction"),
  ("execution",["unexecuted-or-sampled-evidence", "complete-executable-evidence"],"complete-executable-evidence"),
  ("transfer_boundary",["native-proof-transferred-to-source", "native-reconstruction-kept-distinct"],"native-reconstruction-kept-distinct")]
def dynamicAxes (spec : Value) : Except String (List Axis) := do
  let dims ← rows spec "route_dimensions"
  if dims.length != 8 then throw "route dimensions missing"
  dims.mapM fun dimension => do
    let key ← str dimension "key"
    if ["outcome","verdict"].contains key then throw "outcome axis present"
    let choices ← rows dimension "choices"
    if choices.length != 2 then throw "bad route dimension"
    let vals ← choices.mapM fun v => do
      let xs ← array v
      let some first := (xs.drop 0).head? | throw "missing choice name"
      let some b := (xs.drop 1).head? | throw "missing choice flag"
      return (← text first,sameValue b (.boolean true))
    let [accepted] := vals.filter Prod.snd | throw "route dimension not unique"
    return (key,vals.map Prod.fst,accepted.1)

def surface (axes : List Axis) :=
  let rows := axes.foldl (fun (acc : List Coordinates) (key,options,_) =>
    acc.flatMap fun row => options.map fun v => row ++ [(key,v)]) [[]]
  (rows.map candidateOf, SFT.Host.Text.intercalate "__" (axes.map fun (_,_,winner) => winner))

def verify (kind : Kind) (claim : String) (decode : ByteArray → Except String Value) (files : List File)
    (sealedDoc : Value) : Except String Value := do
  let validity := kind == .sourceValidity
  let load := fun path => do decode (← fileBytes files path)
  let dir := "claims/" ++ claim ++ "/"
  let spec ← load (dir ++ (if validity then "derivation_spec_v2.json" else "derivation_spec_v1.json"))
  let registry ← load (if validity then "census/openai_ten_advances_2026_sft_source_validity_registry_v2.json"
                        else "census/openai_ten_advances_2026_sft_obligation_registry_v1.json")
  let census ← load "census/claims.json"
  unless ← bound spec "derivation_identity" do throw "derivation identity mismatch"
  let registryRows ← rows registry "rows"
  let some reg := registryRows.find? (fun v => sameValue (get v "claim_id") (.text claim)) | throw "missing registry row"
  if validity then
    let binding ← load (dir ++ "source_binding_v2.json")
    let target ← load (dir ++ "source_validity_target_v2.json")
    unless (← bound registry "registry_identity") && sameValue (get registry "registry_identity") (get spec "registry_identity") do throw "registry identity mismatch"
    unless sameValue (← field reg "source_statement_hash") (← field spec "source_statement_hash") &&
      sameValue (← field reg "registered_negation") (← field target "registered_negation") do throw "registry target mismatch"
    let sourceRecord ← load (← str binding "source_statement_path")
    if hash sourceRecord != (← str spec "source_statement_hash") then throw "source statement hash mismatch"
    let sourceBytes ← fileBytes files (← str binding "source_file_path")
    if fileHash sourceBytes != (← str spec "source_file_sha256") then throw "source file hash mismatch"
    let some text := SFT.Host.Utf8Read.fromBytes sourceBytes | throw "invalid source encoding"
    let tokens ← strings (← field spec "required_source_tokens")
    unless tokens.all (fun (token : String) => SFT.Host.Text.contains text token) do throw "source token missing"
    unless sameValue (get sourceRecord "upstream_declared_axioms") (.array (ObligationIndependentChecks.axioms.map Value.text)) &&
      ObligationIndependentChecks.numeric (get sourceRecord "upstream_sorry_count") == some 0 do throw "source manifest evidence mismatch"
  else
    let source ← load (dir ++ "source_statement.json")
    let translation ← load (dir ++ "translation.json")
    if hash source != (← str spec "source_statement_hash") || !sameValue (get reg "source_statement_hash") (get spec "source_statement_hash") then throw "source statement mismatch"
    if hash translation != (← str spec "translation_hash") || !sameValue (get translation "native_formula") (get spec "native_formula") then throw "translation mismatch"
  let admitted ← ((← rows census "claims").filter fun row => sameValue (get row "model_admitted") (.boolean true)).mapM (str · "claim_id")
  unless (← strings (← field spec "dependencies")).all admitted.contains do throw "unadmitted dependency"
  let proof ← ObligationIndependentProof.certificate kind spec
  unless sameValue proof (← field spec "primary_preflight_certificate") do throw "independent proof certificate differs from preflight"
  let axes ← if validity then pure fixedAxes else dynamicAxes spec
  let (records,survivor) := surface axes
  let expected := records.map Candidate.candidateId
  let sc ← field sealedDoc "census"
  let actual ← rows sc "candidates"
  let ids ← actual.mapM (str · "candidate_id")
  if ids != expected || ids.length != 256 || (!validity && ids.eraseDups.length != ids.length) then throw "candidate product mismatch"
  for (a,r) in actual.zip records do
    if (← str a "exact_form") != r.exactForm || (← str a "trace_hash") != hash (.object [("claim_id",.text claim),("record",record r)]) then throw "candidate evidence mismatch"
  let ds ← rows sealedDoc "decisions"
  if (← ds.mapM (str · "candidate_id")) != expected then throw "decision coverage mismatch"
  let kept ← (ds.filter fun r => sameValue (get r "survives") (.boolean true)).mapM (str · "candidate_id")
  if kept != [survivor] then throw "survivor mismatch"
  if !validity && !(← countEq sc "expected_cardinality" 256) then throw "gate evidence mismatch"
  let controls ← rows sealedDoc "controls"
  if controls.length != 4 || !controls.all (fun r => sameValue (get r "passed") (.boolean true)) then throw "control failure"
  if (← str (← field sealedDoc "closure") "scope") != "depth_independent" || (← str sealedDoc "claim_id") != claim then throw "closure mismatch"
  let result ← if validity then pure ("DISPROVED: " ++ (← str spec "sft_validity_proposition") ++ ". " ++ (← str spec "contradiction_summary"))
               else pure ("PROVED: " ++ (← str spec "native_formula"))
  let base := [("claim_id",Value.text claim),("derivation_identity",← field spec "derivation_identity"),
    ("source_statement_hash",← field spec "source_statement_hash"),("proof_outcome",← field proof "proof_outcome"),
    ("proof_steps",← field proof "step_count"),("executable_checks",← field proof "check_count"),
    ("candidate_count",.integer 256),("unique_survivor_count",.integer 1),("exact_result_hash",.text (hash (.text result))),
    ("all_dependencies_prior_and_admitted",.boolean true),("outcome_axis_present",.boolean false)]
  let extra ← if validity then pure [("all_source_evidence_recomputed",Value.boolean true),
    ("complete_contradiction_graph_reconstructed",.boolean true),("actual_contradiction_derived",.boolean true),("native_reconstruction_transferred",.boolean false)]
    else pure [("translation_hash",← field spec "translation_hash"),("all_checks_recomputed",.boolean true),("complete_graph_reconstructed",.boolean true),("upstream_proof_used_as_premise",.boolean false)]
  return .object [("validated_seal_hash",← field sealedDoc "seal_hash"),("recomputed_from_declared_inputs",.boolean true),("passed",.boolean true),("certificate",.object (base ++ extra))]

end SFT.MathematicsTranslation.ObligationIndependent
