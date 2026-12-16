import SFT.MathematicsTranslation.GeneratedEvidence
import SFT.Engine.RegistrationGate
import SFT.Translation1500Sources
import SFT.Chemistry.CapabilityTraceChunks

import SFT.Host.ListIteration
import SFT.Host.Text
set_option backward.match.sparseCases false
open scoped SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Text.append⟩
namespace SFT.MathematicsTranslation.SourceAssembly
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
open SFT.Translation1500Sources

set_option genInjectivity false in
structure Binding where
  laws : String
  externalFile : String
  execution : String
  registry : String
  vector : String
  wrapper : String
  validator : String
  validatorHash : String
  manifestHash : String

theorem Binding.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Binding.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Binding.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Binding.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Binding.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Binding.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Binding.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


def sourcePaths (b : Binding) (deps : List String) (census : Value)
    (certs : List Certificate) : Except String (List String) := do
  let fixed := ["sft/mathematics/generated_law.py",b.laws,b.externalFile,b.execution,
    b.registry,b.vector,b.wrapper]
  return (fixed ++ (← dependencies deps census certs)).eraseDups

def assemble (decode : ByteArray → Except String Value) (b : Binding)
    (deps : List String) (files : List File) : Except String Value := do
  let census ← decode (← fileBytes files "census/claims.json")
  let mut certs : List Certificate := []
  for f in files do
    if deps.any (fun cid => SFT.Host.Text.isPrefix ("claims/" ++ cid ++ "/certificate").toUTF8.data.toList f.path.toUTF8.data.toList &&
        SFT.Host.Text.isPrefix ".json".toUTF8.data.toList.reverse f.path.toUTF8.data.toList.reverse && (SFT.Host.Text.chars f.path).count (Char.ofNat 47) == 2) then
      certs := ⟨f.path,← decode f.bytes⟩ :: certs
  let paths ← sourcePaths b deps census certs.reverse
  let pairs ← paths.mapM fun p => do return (p,fileHash (← fileBytes files p))
  let manifest := Value.array ((sortFields pairs).map fun p =>
    .object [("path",.text p.1),("content_hash",.text p.2)])
  unless CanonicalExecutionChunks.identity manifest == b.manifestHash do
    throw "current certificates or source bytes differ from pinned manifest"
  unless fileHash (← fileBytes files b.validator) == b.validatorHash do
    throw "independent validator identity changed"
  return manifest

end SFT.MathematicsTranslation.SourceAssembly

namespace SFT.MathematicsTranslation.SourceAssembly
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def sealedDerivation (body : Value) (sealHash : String) : Except String Value := do
 let registration ← field body "registration"
 return .object [("claim_id",← field registration "claim_id"),("source_hash",← field registration "source_hash"),
   ("census",← field body "census"),("decisions",← field body "decisions"),("closure",← field body "closure"),
   ("controls",← field body "controls"),("seal_hash",.text sealHash)]

def literalTrue : Value → Bool
 | .boolean true => true
 | _ => false

set_option genInjectivity false in
structure ArchivedValidator where
 name : String
 implementationHash : String

theorem ArchivedValidator.mk.inj {x0 x1 y0 y1} (h : ArchivedValidator.mk x0 x1 = ArchivedValidator.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ArchivedValidator.mk.inj_iff {x0 x1 y0 y1} : ArchivedValidator.mk x0 x1 = ArchivedValidator.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ArchivedValidator.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def independentReview (identity : ArchivedValidator) (sealedDoc response : Value) :
    Except String (Value × List Value) := do
 let expected ← str sealedDoc "seal_hash"
 let source ← str sealedDoc "source_hash"
 let actual ← str response "validated_seal_hash"
 let cert := CanonicalExecutionChunks.identity (← field response "certificate")
 let recomputed := literalTrue (← field response "recomputed_from_declared_inputs")
 let passed := literalTrue (← field response "passed")
 let record := Value.object [("validator_id",.text identity.name),("implementation_hash",.text identity.implementationHash),
   ("validated_seal_hash",.text actual),("certificate_hash",.text cert),
   ("recomputed_from_declared_inputs",.boolean recomputed),("passed",.boolean passed)]
 let issues := SFT.Engine.collectViolations [
   (SFT.Engine.blank identity.name,"independent validator identity is missing"),
   (!SFT.Engine.isSha256Identity identity.implementationHash,"independent implementation hash is invalid"),
   (identity.implementationHash == source,"independent validator is not implementation-distinct"),
   (actual != expected,"independent validator checked the wrong derivation seal"),
   (!SFT.Engine.isSha256Identity cert,"independent certificate hash is invalid"),
   (!recomputed,"independent validator did not recompute from declared inputs"),
   (!passed,"independent validation failed")]
 return (record,issues.map Value.text)

set_option genInjectivity false in
inductive ReviewStep (σ : Type) where
  | halt (record : Value)
  | proceed (beginExperiment : σ → Except String (σ → Except String Value))

theorem ReviewStep.halt.inj {σ : Type} {a b} (h : @ReviewStep.halt σ a = @ReviewStep.halt σ b) : a = b := by cases h; rfl
theorem ReviewStep.halt.inj_iff {σ : Type} {a b} : @ReviewStep.halt σ a = @ReviewStep.halt σ b ↔ a = b := ⟨ReviewStep.halt.inj,congrArg _⟩
theorem ReviewStep.proceed.inj {σ : Type} {a b} (h : @ReviewStep.proceed σ a = @ReviewStep.proceed σ b) : a = b := by cases h; rfl
theorem ReviewStep.proceed.inj_iff {σ : Type} {a b} : @ReviewStep.proceed σ a = @ReviewStep.proceed σ b ↔ a = b := ⟨ReviewStep.proceed.inj,congrArg _⟩

-- Preserve the raw native reply even when the command status prevents admission.
-- Delay empirical preparation until the independent response has passed.
def afterIndependent {σ : Type} (sealedDoc manifest : Value)
    (independent : Value) (status : Nat) (validator : ArchivedValidator)
    (prepare : σ → Except String (σ → Except String Value)) :
    Except String (ReviewStep σ) := do
  let base : List (String × Value) :=
    [("sealed",sealedDoc),("independent",independent),
     ("independent_exit",.integer (.ofNat status)),("manifest",manifest)]
  if status != 0 then
    return .halt (.object (base ++ [("halt",.text "independent_validation"),
      ("violations",.array [.text ("validator raised: external validator exited " ++ toString status ++ ": ")])]))
  let (review,violations) ← independentReview validator sealedDoc independent
  let evidence := base ++ [("certificate_hash",← field review "certificate_hash"),
    ("external_validation_with_archived_identity",review),
    ("external_validation_hash_with_archived_identity",.text (CanonicalExecutionChunks.identity review))]
  unless violations.isEmpty do
    return .halt (.object (evidence ++ [("halt",.text "independent_validation"),
      ("violations",.array violations)]))
  return .proceed fun before => do
    let finish ← prepare before
    return fun after => do
      let empirical ← finish after
      return .object (evidence ++ [("empirical",empirical)])
end SFT.MathematicsTranslation.SourceAssembly

namespace SFT.MathematicsTranslation.SourceAssembly
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def boolAt (v : Value) (k : String) : Except String Bool := do
 let .boolean b ← field v k | throw ("expected Boolean " ++ k)
 return b

def readCensus (v : Value) : Except String SFT.Engine.CandidateCensus := do
 let .integer n ← field v "expected_cardinality" | throw "expected integer cardinality"
 let cs ← (← rows v "candidates").mapM fun x => do
   return SFT.Engine.Candidate.mk (← str x "candidate_id") (← str x "exact_form") (← str x "trace_hash")
 return ⟨← str v "generation_rule",← str v "grammar_boundary",n,← str v "completeness_certificate_hash",cs⟩

def readDecision (v : Value) : Except String SFT.Engine.CandidateDecision := do
 return ⟨← str v "candidate_id",← boolAt v "survives",← str v "reason",← str v "proof_hash"⟩

def readClosure (v : Value) : Except String SFT.Engine.ClosureEvidence := do
 let scope : SFT.Engine.ClosureScope ← match ← str v "scope" with
   | "conditional_grammar" => pure .conditionalGrammar
   | "finite_complete" => pure .finiteComplete
   | "depth_independent" => pure .depthIndependent
   | _ => throw "unknown closure scope"
 let general ← match ← field v "generality_certificate_hash" with
   | .null => pure none
   | .text h => pure (some h)
   | _ => throw "invalid generality certificate field"
 return ⟨scope,← str v "exact_boundary",← boolAt v "minimality_passed",
   ← boolAt v "named_shape_uniqueness_passed",← str v "proof_hash",general⟩

def readControl (v : Value) : Except String SFT.Engine.ControlResult := do
 let kind : SFT.Engine.ControlKind ← match ← str v "kind" with
   | "false_premise" => pure .falsePremise
   | "tampered_source" => pure .tamperedSource
   | "tampered_artifact" => pure .tamperedArtifact
   | "boundary" => pure .boundary
   | _ => throw "unknown control kind"
 return ⟨kind,← boolAt v "passed",← str v "expected_behavior",← str v "observed_behavior",← str v "receipt_hash"⟩

def preSealHalt (body : Value) (stage : String) (issues : List String) : Value :=
 .object [("program",body),("halt",.text stage),("violations",.array (issues.map Value.text))]

def evidenceHalt (body : Value) : Except String (Option Value) := do
 let census ← readCensus (← field body "census")
 let enumeration := SFT.Engine.censusViolations census
 unless enumeration.isEmpty do return some (preSealHalt body "enumeration" enumeration)
 let decisions ← (← rows body "decisions").mapM readDecision
 let forcing := SFT.Engine.decisionViolations census.candidates decisions
 unless forcing.isEmpty do return some (preSealHalt body "forcing" forcing)
 let closure := SFT.Engine.closureViolations (← readClosure (← field body "closure"))
 unless closure.isEmpty do return some (preSealHalt body "form_closure" closure)
 let controls := SFT.Engine.controlViolations (← (← rows body "controls").mapM readControl)
 unless controls.isEmpty do return some (preSealHalt body "controls" controls)
 return none
end SFT.MathematicsTranslation.SourceAssembly

namespace SFT.MathematicsTranslation.SourceAssembly
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def readProvenance : String → Except String SFT.Engine.ProvenanceClass
 | "direct_forcing" => pure .directForcing
 | "forward_forcing" => pure .forwardForcing
 | "constitutional_relation" => pure .constitutionalRelation
 | "observational_derivation" => pure .observationalDerivation
 | _ => throw "unknown provenance class"

def readRegistration (v : Value) : Except String SFT.Engine.ClaimRegistration := do
 let mode : SFT.Engine.EvidenceMode ← match ← str v "evidence_mode" with
   | "formal" => pure .formal
   | "empirical" => pure .empirical
   | _ => throw "unknown evidence mode"
 return ⟨← str v "claim_id",← str v "title",← str v "branch",← str v "statement",mode,
   ← strings (← field v "root_theorems"),← strings (← field v "dependencies"),
   ← strings (← field v "axioms"),← strings (← field v "free_parameters"),
   ← (← strings (← field v "provenance")).mapM readProvenance,← str v "source_hash"⟩

def preSealReview (body : Value) (authority : List String) (executed : String) :
    Except String (Option Value) := do
 let reg ← readRegistration (← field body "registration")
 let issues := SFT.Engine.registrationViolations authority.contains reg (some executed)
 unless issues.isEmpty do return some (preSealHalt body "registration" issues)
 evidenceHalt body

def admittedReceipt (cid expected : String) (v : Value) : Except String Bool := do
 unless (← str v "claim_id") == cid && (← str v "receipt_hash") == expected &&
     (← str v "engine_id") == "sft-v3-single-admission-engine/1" &&
     (← boolAt v "accepted_evidence") && (← boolAt v "model_admitted") &&
     sameValue (← field v "halted_stage") .null && (← rows v "violations").isEmpty do return false
 for gate in ← rows v "gate_results" do
   unless ← boolAt gate "passed" do return false
 let payload := Value.object ((← object v).filter (fun p => p.1 != "receipt_hash"))
 return CanonicalExecutionChunks.identity payload == expected
/-- Run each source callback only after its predecessor gate accepts. The error
    carries the partial program, failing stage and original ordered violations. -/
def generatedProgram (spec : LawSpec) (reg : SFT.Engine.ClaimRegistration)
    (executed : String) (authority : List String) : Except Value Value := do
 let header : List (String × Value) := [("engine_id",.text "sft-v3-single-admission-engine/1"),
   ("registration",SFT.Engine.registrationValue reg)]
 let checkGate := fun (fields : List (String × Value)) stage (issues : List String) =>
   if issues.isEmpty then Except.ok () else .error (preSealHalt (.object fields) stage issues)
 checkGate header "registration" (SFT.Engine.registrationViolations authority.contains reg (some executed))
 let cs ← (census spec).mapError fun e => preSealHalt (.object header) "enumeration" ["candidate generator raised: " ++ e]
 let enumerated := header ++ [("census", SFT.Engine.censusValue cs)]
 checkGate enumerated "enumeration" (SFT.Engine.censusViolations cs)
 let ds ← (cs.candidates.mapM (decideCandidate spec)).mapError fun e =>
   preSealHalt (.object enumerated) "forcing" ["candidate decision raised: " ++ e]
 let decided := enumerated ++ [("decisions",.array (ds.map SFT.Engine.decisionValue))]
 checkGate decided "forcing" (SFT.Engine.decisionViolations cs.candidates ds)
 let evidence ← (closure spec ds).mapError fun e =>
   preSealHalt (.object decided) "form_closure" ["closure proof raised: " ++ e]
 let closed := decided ++ [("closure",SFT.Engine.closureEvidenceValue evidence)]
 checkGate closed "form_closure" (SFT.Engine.closureViolations evidence)
 let checks ← (runControls spec executed).mapError fun e =>
   preSealHalt (.object closed) "controls" ["control execution raised: " ++ e]
 let fields := closed ++ [("controls", checks)]
 let controls ← (array checks >>= List.mapM readControl).mapError fun e =>
   preSealHalt (.object fields) "controls" [e]
 checkGate fields "controls" (SFT.Engine.controlViolations controls)
 return .object fields

end SFT.MathematicsTranslation.SourceAssembly
