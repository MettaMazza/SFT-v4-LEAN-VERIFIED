import SFT.Biology.LifeOrganizationSource
import SFT.Chemistry.HtmlUnescapeLinear
import SFT.Chemistry.SourceExtraction
namespace SFT.Medicine.PlaceboFamilySource
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.SourceExtraction (field)
abbrev Snapshot := SFT.Biology.LifeOrganizationSource.Snapshot
abbrev readSnapshot := SFT.Biology.LifeOrganizationSource.readSnapshot
abbrev bytesHash := SFT.Biology.LifeOrganizationSource.bytesHash
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure JsonDocument where
 path : String
 value : Value

theorem JsonDocument.mk.inj {x0 x1 y0 y1} (h : JsonDocument.mk x0 x1 = JsonDocument.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem JsonDocument.mk.inj_iff {x0 x1 y0 y1} : JsonDocument.mk x0 x1 = JsonDocument.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact JsonDocument.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def observationPaths : List String := ["evidence/external/medicine/placebo_nocebo_2026-07-28/observations.json", "evidence/external/medicine/placebo_nocebo_2026-07-28_retry_1/observations.json", "evidence/external/medicine/placebo_nocebo_2026-07-28_retry_2/observations.json"]
def expectedLabel : String := "objective-placebo-physiology-observed__objective-nocebo-physiology-observed__effects-context-bounded-not-universal__report-and-objective-outcome-distinct__favorable-null-unresolved-and-nonpurpose-rows-retained"
def requirements : List (String × List String) := [("42469238",["Both techniques increase activity", "decrease activation", "partially distinct mechanisms"]),("41553203",["significant nocebo hyperalgesia", "autonomic arousal", "brain activity", "control comparator"]),("41544307",["no group differences in BAG", "subjective symptom improvement"]),("42056755",["objective endpoints", "statistically indistinguishable", "subjective endpoints"]),("41663169",["Clinical Trial Protocol", "salivary cortisol"]),("42320075",["cognitive and affective outcomes", "symptom intensity or frequency"])]
def resultClasses : Value := .object [("favorable",.array [.text "objective placebo-linked neural modulation",.text "objective nocebo autonomic and neurophysiological modulation"]),("adverse_or_null",.array [.text "no between-group brain-age difference",.text "objective placebo endpoints often small",.text "communication effects less consistent for symptom intensity"]),("unresolved",.array [.text "registered nocebo trial protocol has no outcome"]),("nonpurpose_matched_preserved",.array [.text "two active-drug placebo comparator trials",.text "one nonexperimental nocebo review"])]
def requiredField (value : Value) (key : String) : Except String Value :=
 match value with
 | .object fields => match fields.find? (fun p => Text.equal p.1 key) with
  | some row => .ok row.2
  | none => .error (Text.join ["'",key,"'"])
 | .null | .text _ | .integer _ | .boolean _ | .array _ => .error "source value is not a dictionary"
def asString : Value → Except String String
 | .text s => .ok s
 | .null | .integer _ | .boolean _ | .array _ | .object _ => .error "source value is not a string"
def asRows : Value → Except String (List Value)
 | .array xs => .ok xs
 | .null | .integer _ | .boolean _ | .text _ | .object _ => .error "source value is not a row array"
def readJson (documents : List JsonDocument) (path : String) : Except String Value :=
 match documents.find? (fun row => Text.equal row.path path) with
 | some row => .ok row.value
 | none => .error (Text.append "missing JSON source: " path)
def isFalse : Value → Bool
 | .boolean false => true
 | .boolean true | .null | .integer _ | .text _ | .array _ | .object _ => false
def normalize (bytes : ByteArray) : String :=
 let chars := Text.chars (SFT.Biology.LifeOrganizationSource.decodeReplace bytes)
 let stripped := String.ofList ((SFT.Biology.LifeOrganizationSource.stripTagsRev chars.length chars []).reverse)
 SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace (SFT.Chemistry.HtmlUnescapeLinear.unescape stripped)
set_option genInjectivity false in
structure Document where
 row : Value
 corpus : String

theorem Document.mk.inj {x0 x1 y0 y1} (h : Document.mk x0 x1 = Document.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Document.mk.inj_iff {x0 x1 y0 y1} : Document.mk x0 x1 = Document.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Document.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure Result where
 label : String
 extractionHash : String
 sourceIds : List String
 classes : Value

theorem Result.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Result.mk x0 x1 x2 x3 = Result.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def collectDocuments (files : List Snapshot) (json : List JsonDocument) : Except String (List String × List Document) := do
 observationPaths.foldlM (fun (state : List String × List Document) path => do
  let bytes ← readSnapshot files path
  let payload ← readJson json path
  let identityPath ← requiredField payload "target_identity_registration_path" >>= asString
  let identityBytes ← readSnapshot files identityPath
  let expected ← requiredField payload "target_identity_registration_hash"
  if !Text.equal (render (.text (bytesHash identityBytes))) (render expected) then
   throw "Medicine target identity registration changed"
  let identity ← readJson json identityPath
  if !isFalse (field identity "target_content_present") then
   throw "Medicine target content was present in identity registration"
  let selected ← requiredField identity "selected" >>= asRows
  let identities ← selected.mapM (fun row => requiredField row "pmid")
  let rows ← requiredField payload "documents" >>= asRows
  let documents ← rows.mapM fun row => do
   let pmid ← requiredField row "pmid"
   if !(identities.any (fun id => Text.equal (render id) (render pmid))) then
    throw "source not pre-registered"
   let sourcePath ← requiredField row "snapshot_path" >>= asString
   let sourceBytes ← readSnapshot files sourcePath
   let sourceHash ← requiredField row "snapshot_hash"
   if !Text.equal (render (.text (bytesHash sourceBytes))) (render sourceHash) then
    throw "Medicine source bytes changed"
   pure (⟨row,normalize sourceBytes⟩ : Document)
  pure (state.1++[bytesHash bytes],state.2++documents)) ([],[])

def sourceTarget (files : List Snapshot) (json : List JsonDocument) : Except String Result := do
 let (registryHashes,documents) ← collectDocuments files json
 let _ ← requirements.mapM fun (pmid,fragments) => do
  let found := documents.reverse.find? (fun d => Text.equal (render (field d.row "pmid")) (render (.text pmid)))
  match found with
  | none => throw (Text.append "required Medicine observation absent: " pmid)
  | some document =>
   if fragments.any (fun fragment => !Text.contains (SFT.Chemistry.SourceText.casefold document.corpus) (SFT.Chemistry.SourceText.casefold fragment)) then
    throw (Text.append "required Medicine observation absent: " pmid)
   pure ()
 let identities ← documents.mapM fun d => do
  pure (Value.array [← requiredField d.row "pmid",← requiredField d.row "snapshot_hash"])
 let sourceIds ← documents.mapM fun d => do
  let pmid ← requiredField d.row "pmid" >>= asString
  pure (Text.append "PMID:" pmid)
 let extraction := identity (.array [.array (registryHashes.map Value.text),.array identities,resultClasses])
 pure ⟨expectedLabel,extraction,sourceIds,resultClasses⟩
def resultValue (result : Result) : Value := .array [.text result.label,.text result.extractionHash,.array (result.sourceIds.map Value.text),result.classes]

theorem threeRegistries : observationPaths.length=3 := rfl
theorem sixRequiredGroups : requirements.length=6 := rfl
theorem numericZeroNotFalse : isFalse (.integer 0)=false := rfl
theorem explicitFalseAccepted : isFalse (.boolean false)=true := rfl
theorem missingContentFlagRejected : isFalse .null=false := rfl
theorem fourResultClasses : (match resultClasses with | .object rows => rows.length | .null | .boolean _ | .integer _ | .text _ | .array _ => 0)=4 := rfl
end SFT.Medicine.PlaceboFamilySource
