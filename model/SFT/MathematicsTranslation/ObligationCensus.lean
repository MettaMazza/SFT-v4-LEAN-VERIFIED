import SFT.MathematicsTranslation.ObligationRoutes
import SFT.MathematicsTranslation.RegisteredDerivation
import SFT.MathematicsTranslation.GeneratedEvidence
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationCensus
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource DerivationSteps
abbrev digest := CanonicalExecutionChunks.identity

def dimensions : Kind → List Dimension
  | .reconstruction => ObligationRoutes.reconstruction
  | .sourceValidity => ObligationRoutes.sourceValidity

def generationRule : Kind → String
  | .reconstruction => "Compose the exact source binding, logical shape, native correspondence, pre-existing branch grammar, complete dependency trace, mathematical proof chain, executable certificates and SFT provenance. No outcome or verdict coordinate is generated."
  | .sourceValidity => "Compose the exact frozen artifact, exact source quotation, exposed source axiom and carrier evidence, pre-existing SFT laws, complete contradiction chain, executable checks and strict nontransfer boundary. No outcome or verdict coordinate is generated."

def boundary : Kind → String
  | .reconstruction => "Every SFT-admissible encoding of every source binder; every source hypothesis and conjunct; arbitrary-input base/successor closure or exhaustive existential witness grammar; actual predicate negation where present."
  | .sourceValidity => "The exact SFT-validity proposition for the frozen external artifact; its negation follows by assuming validity and deriving the registered axiom/domain contradiction."

def routeData (ds : List Dimension) : Value := .array (ds.map fun d =>
  .object [("key",.text d.key),("choices",.array (d.choices.map fun c =>
    .array [.text c.name,.boolean c.admitted,.text c.reason]))])

def exactResult (k : Kind) (spec : Value) : Except String String := do
  match k with
  | .reconstruction => return "PROVED: " ++ (← str spec "native_formula")
  | .sourceValidity => return "DISPROVED: " ++ (← str spec "sft_validity_proposition") ++ ". " ++ (← str spec "contradiction_summary")

def census (k : Kind) (spec proof : Value) : Except String SFT.Engine.CandidateCensus := do
  let cid ← field spec "claim_id"
  let ds := dimensions k
  let records := (product ds).map candidateOf
  let ids := texts (records.map Candidate.candidateId)
  let fields := [("claim_id",cid),("route_dimensions",routeData ds),("candidate_ids",ids),("proof_certificate",proof)]
  let complete := match k with
    | .reconstruction => .object (fields ++ [("product_exhaustion",.text "Every route choice occurs once with every choice in every other registered route dimension.")])
    | .sourceValidity => Value.object fields
  return {
    generationRule := generationRule k, grammarBoundary := boundary k,
    expectedCardinality := .ofNat records.length, completenessCertificateHash := digest complete,
    candidates := records.map fun r => ⟨r.candidateId,r.exactForm,digest (.object [("claim_id",cid),("record",record r)])⟩ }

def reason (ds : List Dimension) (r : Candidate) (success : String) : Except String String := do
  for d in ds do
    let some value := r.coordinates.lookup d.key | throw "missing route axis"
    if value != (← d.admittedChoice).name then
      let some c := d.choices.find? (fun choice => choice.name == value) | throw "unknown route choice"
      return c.reason
  return success

def decideCandidate (k : Kind) (spec proof : Value) (input : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let ds := dimensions k
  let r ← lookupRecord ((product ds).map candidateOf) input.candidateId
  let kept := input.candidateId == identityOf (← admittedCoordinates ds)
  let why ← reason ds r (← exactResult k spec)
  let hash := digest (.object [("claim_id",← field spec "claim_id"),("record",record r),
    ("dependencies",← field spec "dependencies"),("proof_certificate",proof),
    ("survives",.boolean kept),("reason",.text why)])
  return ⟨input.candidateId,kept,why,hash⟩

def closure (k : Kind) (spec proof : Value) (ds : List SFT.Engine.CandidateDecision) :
    Except String SFT.Engine.ClosureEvidence := do
  let cid ← field spec "claim_id"
  let decisions := Value.array (ds.map SFT.Engine.decisionValue)
  let steps ← field spec "steps"
  let (bound,ph,gh) ← match k with
    | .reconstruction => do
      let quant ← field spec "quantifier_mode"
      let arbitrary ← field spec "arbitrary_input_certificate"
      let cr := Value.object [("claim_id",cid),("proof_label",← field spec "proof_label"),
        ("quantifier_mode",quant),("witness_grammar",← field spec "witness_grammar"),("arbitrary_input_certificate",arbitrary),
        ("proof_certificate",proof),("exact_result",.text (← exactResult k spec))]
      pure ("The exact registered native proposition over every admissible encoding, with complete source binder and conjunct preservation and no imported theorem authority.",
        digest (.object [("closure",cr),("decisions",decisions)]),
        digest (.object [("claim_id",cid),("quantifier_mode",quant),("arbitrary_input_certificate",arbitrary),("steps",steps)]))
    | .sourceValidity => do
      pure (boundary k,digest (.object [("claim_id",cid),("target",← field spec "sft_validity_proposition"),
        ("negation",← field spec "registered_negation"),("proof",proof),("decisions",decisions)]),
        digest (.object [("claim_id",cid),("source_quantifiers",← field spec "source_quantifier_and_conjunct_order"),
          ("steps",steps),("nontransfer",← field spec "native_reconstruction_used_as_validity_premise")]))
  return {
    scope := .depthIndependent, exactBoundary := bound, minimalityPassed := true,
    namedShapeUniquenessPassed := true, proofHash := ph, generalityCertificateHash := gh }

end SFT.MathematicsTranslation.ObligationCensus
