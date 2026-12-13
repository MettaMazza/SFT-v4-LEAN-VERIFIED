import SFT.Materials.MaterialSource
namespace SFT.EngineeringTranslation.Source
open SFT.Host SFT.Host.Canonical SFT.Materials.MaterialSource
abbrev Snapshot := SFT.Materials.MaterialSource.Snapshot
-- Pinned V3 engineering_translation/empirical_program.py; decoded JSON and file bytes
-- are the existing host boundary, with original keys and failure order retained.
def preSourcePath : String := "experiments/sealed_predictions/engineering_translation_foundation_complete_pre_source.json"
def targetsPath : String := "experiments/engineering_translation/external_targets.json"
private def objectEntries : Value → Except String (List (String × Value))
 | .object xs => .ok xs
 | .null | .text _ | .boolean _ | .integer _ | .array _ => .error "source object expected"
private def required (payload : Value) (key : String) : Except String Value := do
 let entries ← objectEntries payload
 match entries.find? (fun pair => Text.equal pair.1 key) with
 | some pair => pure pair.2
 | none => throw (Text.append "KeyError: " key)
private def isTrue : Value → Bool
 | .boolean b => b
 | .null | .text _ | .integer _ | .array _ | .object _ => false

def verifiedPayload (payload : Value) (key relative : String) : Except String Value := do
 let claimed ← required payload key
 let entries ← objectEntries payload
 let content := Value.object (entries.filter (fun pair => !Text.equal pair.1 key))
 if !Text.equal (identity content) (string claimed) then
  throw (Text.append "Engineering evidence identity mismatch: " relative)
 return payload

-- Initial portion of build_specs, through sealed-file verification. Unlike
-- Earth, the original Engineering code does not add census/feature-audit checks.
def validatePreSourceSeal (payload : Value) (files : List Snapshot) : Except String Value := do
 let sealRecord ← verifiedPayload payload "complete_branch_pre_source_seal_hash" preSourcePath
 let _ ← ["external_source_identities_selected","external_source_content_opened","external_outcomes_opened"].mapM fun key => do
  let value ← required sealRecord key
  let opened := match value with
   | .boolean b => b
   | .null => false
   | .integer (.ofNat n) => n != 0
   | .integer (.negSucc _) => true
   | .text t => !t.isEmpty
   | .array xs => !xs.isEmpty
   | .object xs => !xs.isEmpty
  if opened then throw "Engineering pre-source order changed"
  pure ()
 let sealed ← required sealRecord "sealed_files" >>= objectEntries
 let _ ← sealed.mapM fun (relative,wanted) => do
  let bytes ← readSnapshot files relative
  if !Text.equal (bytesHash bytes) (string wanted) then
   throw (Text.append "Engineering pre-source file changed: " relative)
  pure ()
 return sealRecord

-- The adapter-specific suffix of EngineeringSpec.validate, after blueprint.validate.
-- Blueprint validation and build_specs assembly remain at their entry bindings.
def validateTargetRecord (dimensionCount : Nat) (targetRows : List Value)
 (claimId expectedLabel relative : String) (payload : Value) : Except String Unit := do
 if !(dimensionCount == 8) || targetRows.isEmpty then
  throw "Engineering adapter lost grammar or evidence"
 let row ← verifiedPayload payload "target_row_hash" relative
 let actualClaim ← required row "claim_id"
 if !Text.equal (string actualClaim) claimId then throw "Engineering target record changed"
 let observed ← required row "observed_label"
 if !Text.equal (string observed) expectedLabel then throw "Engineering target record changed"
 let matched ← required row "exact_match"
 if !(isTrue matched) then throw "Engineering application or performance selected the structural survivor"
 let _ ← ["external_evidence_selected_survivor","application_or_performance_selected_law","successful_performance_relabelled_scientific_proof","failed_implementation_relabelled_scientific_falsification","simulation_or_demonstration_relabelled_observation"].mapM fun key => do
  let value ← required row key
  if !(isFalse value) then throw "Engineering application or performance selected the structural survivor"
  pure ()
 pure ()

set_option genInjectivity false in
structure Choice where
 name : String
 properties : List String
 explanation : String

theorem Choice.mk.inj {x0 x1 x2 y0 y1 y2} (h : Choice.mk x0 x1 x2 = Choice.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Choice.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Choice.mk x0 x1 x2 = Choice.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Choice.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Dimension where
 key : String
 requiredProperty : String
 choices : List Choice

theorem Dimension.mk.inj {x0 x1 x2 y0 y1 y2} (h : Dimension.mk x0 x1 x2 = Dimension.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Dimension.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Dimension.mk x0 x1 x2 = Dimension.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Dimension.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Blueprint where
 claimId : String
 title : String
 family : String
 statement : String
 dependencies : List String
 generationRule : String
 grammarBoundary : String
 dimensions : List Dimension
 exactResult : String
 inductionBase : String
 inductionStep : String
 exclusions : List String
 operationalWitnesses : List (String × String × Bool)
 experimentId : String
 predictedObservationLabel : String
 falsificationCondition : String

theorem Blueprint.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} (h : Blueprint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Blueprint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Blueprint.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} : Blueprint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Blueprint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  constructor
  · exact Blueprint.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩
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
    cases h12
    cases h13
    cases h14
    cases h15
    rfl


def validateDimension (d : Dimension) : Except String Unit := do
 let names := d.choices.map Choice.name
 if !(d.choices.length == 2) || !(names.eraseDups.length == 2) then
  throw "invalid Engineering dimension"
 if !((d.choices.filter (fun c => c.properties.any (Text.equal d.requiredProperty))).length == 1) then
  throw "Engineering dimension lacks one preserving choice"

def candidateForms (bp : Blueprint) : List (List Choice) :=
 bp.dimensions.foldr (fun d tails => d.choices.flatMap (fun c => tails.map (fun tail => c::tail))) [[]]
def candidatePreserves (bp : Blueprint) (form : List Choice) : Bool :=
 form.length == 8 && (bp.dimensions.zip form).all (fun (d,c) => c.properties.any (Text.equal d.requiredProperty))
def uniqueSurvivor (bp : Blueprint) : Except String (List Choice) :=
 match (candidateForms bp).filter (candidatePreserves bp) with
 | [form] => .ok form
 | [] | _::_::_ => .error "Engineering grammar did not yield one survivor"
def validateBlueprint (bp : Blueprint) : Except String Unit := do
 if !(Text.isPrefix "SFT-ENG-".toUTF8.data.toList bp.claimId.toUTF8.data.toList) || !(bp.dimensions.length == 8) then
  throw "invalid Engineering blueprint"
 let _ ← bp.dimensions.mapM validateDimension
 if !(bp.operationalWitnesses.all (fun (_,_,ok) => ok)) then
  throw "Engineering witness failed"
 let survivor ← uniqueSurvivor bp
 if !Text.equal bp.exactResult (Text.intercalate "__" (survivor.map Choice.name)) then
  throw "Engineering survivor changed"

set_option genInjectivity false in
structure AdaptedChoice where
 name : String
 preserves : Bool
 explanation : String

theorem AdaptedChoice.mk.inj {x0 x1 x2 y0 y1 y2} (h : AdaptedChoice.mk x0 x1 x2 = AdaptedChoice.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem AdaptedChoice.mk.inj_iff {x0 x1 x2 y0 y1 y2} : AdaptedChoice.mk x0 x1 x2 = AdaptedChoice.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact AdaptedChoice.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure AdaptedDimension where
 key : String
 choices : List AdaptedChoice

theorem AdaptedDimension.mk.inj {x0 x1 y0 y1} (h : AdaptedDimension.mk x0 x1 = AdaptedDimension.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem AdaptedDimension.mk.inj_iff {x0 x1 y0 y1} : AdaptedDimension.mk x0 x1 = AdaptedDimension.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact AdaptedDimension.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure ExternalTarget where
 targetId : String
 sourceId : String
 registeredLocator : String
 observedLabel : String

theorem ExternalTarget.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : ExternalTarget.mk x0 x1 x2 x3 = ExternalTarget.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem ExternalTarget.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : ExternalTarget.mk x0 x1 x2 x3 = ExternalTarget.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact ExternalTarget.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Spec where
 blueprint : Blueprint
 dimensions : List AdaptedDimension
 targetRows : List ExternalTarget
 sourceSnapshotPath : String
 sourceSnapshotHash : String
 empiricalDisposition : String
 directness : String

theorem Spec.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Spec.mk x0 x1 x2 x3 x4 x5 x6 = Spec.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Spec.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Spec.mk x0 x1 x2 x3 x4 x5 x6 = Spec.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Spec.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def adapt (bp : Blueprint) : List AdaptedDimension :=
 bp.dimensions.map fun d => ⟨d.key,d.choices.map fun c =>
  ⟨c.name,c.properties.any (Text.equal d.requiredProperty),c.explanation⟩⟩
private def arrayEntries : Value → Except String (List Value)
 | .array xs => .ok xs
 | .null | .text _ | .boolean _ | .integer _ | .object _ => .error "source array expected"
private def decodedRecord (records : List (String × Value)) (relative : String) : Except String Value :=
 match records.find? (fun pair => Text.equal pair.1 relative) with
 | some pair => .ok pair.2
 | none => .error (Text.append "FileNotFoundError: " relative)

-- records are the decoded JSON view of the same supplied snapshot files.
def buildSpecs (blueprints : List Blueprint) (records : List (String × Value))
 (files : List Snapshot) : Except String (List Spec) := do
 let sealPayload ← decodedRecord records preSourcePath
 let _ ← validatePreSourceSeal sealPayload files
 let targetPayload ← decodedRecord records targetsPath
 let targets ← verifiedPayload targetPayload "targets_hash" targetsPath
 let rows ← required targets "targets" >>= arrayEntries
 -- Python's dictionary comprehension keeps the last row for a repeated claim key.
 let indexed ← rows.mapM fun row => do
  let claim ← required row "claim_id"
  pure (string claim,row)
 blueprints.mapM fun bp => do
  let row ← match indexed.reverse.find? (fun pair => Text.equal pair.1 bp.claimId) with
   | some pair => pure pair.2
   | none => throw (Text.append "KeyError: " bp.claimId)
  let relative := string (← required row "target_record_path")
  let payload ← decodedRecord records relative
  let target ← verifiedPayload payload "target_row_hash" relative
  let evidence ← required target "source_evidence" >>= arrayEntries
  let rec captured : List Value → Except String Value
   | [] => .error "StopIteration"
   | first::rest => do
    let status ← required first "transport_status"
    if Text.equal (string status) "captured" then pure first else captured rest
  let first ← captured evidence
  let targetId := string (← required target "target_id")
  let sourceId := string (← required first "source_id")
  let locator := string (← required first "registered_locator")
  let observed := string (← required target "observed_label")
  let bytes ← readSnapshot files relative
  let disposition := string (← required target "empirical_disposition")
  let directness := string (← required target "directness")
  pure ⟨bp,adapt bp,[⟨targetId,sourceId,locator,observed⟩],relative,bytesHash bytes,disposition,directness⟩

def validateSpec (spec : Spec) (records : List (String × Value)) : Except String Unit := do
 validateBlueprint spec.blueprint
 -- The original arity/nonempty guard precedes reading the target record.
 if !(spec.dimensions.length == 8) || spec.targetRows.isEmpty then
  throw "Engineering adapter lost grammar or evidence"
 let payload ← decodedRecord records spec.sourceSnapshotPath
 validateTargetRecord spec.dimensions.length (spec.targetRows.map (fun _ => .null))
  spec.blueprint.claimId spec.blueprint.predictedObservationLabel spec.sourceSnapshotPath payload

end SFT.EngineeringTranslation.Source
