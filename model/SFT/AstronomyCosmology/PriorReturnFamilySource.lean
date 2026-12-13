import SFT.Medicine.PlaceboFamilySource
namespace SFT.AstronomyCosmology.PriorReturnFamilySource
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.SourceExtraction (field)
open SFT.Medicine.PlaceboFamilySource (Snapshot JsonDocument readSnapshot readJson bytesHash requiredField asString asRows isFalse)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def observationPath : String := "evidence/external/astronomy/prior_return_2026-07-28/observations.json"
def expectedLabel : String := "tipping-multibasin-hysteresis-observed-thresholds-system-specific__solar-radio-scale-frequency-and-atomic-transient-classes-observed-exponents-heterogeneous__binary-planetary-spacing-occurs-not-universal__lithium-below-primordial-with-stellar-depletion-and-factor-heterogeneity__protected-quake-parker-tully-ringdown-results-retained__all-adverse-absent-nonpurpose-unresolved-rows-retained"
def requirements : List (String × List String) := [("W3089791600",["Hysteresis of tropical forests", "hysteresis", "feedback"]),("W3030993727",["Interacting tipping elements", "thresholds", "uncertain"]),("W2071385158",["Frequency Distributions", "power-law", "1.50"]),("W4206329711",["Fast Radio Burst Catalog", "power-law", "distribution"]),("W3183569244",["bimodal burst energy distribution"]),("W2127113829",["Titius-Bode-like", "approximate", "architecture"]),("W4205989916",["similarity of multi-planet systems", "peas", "diversity"]),("W2013357310",["Spite plateau", "depletion", "primordial", "factor"])]
def resultClasses : Value := .object [("favorable",.array [.text "hysteretic multistability",.text "scale-frequency transient distributions",.text "sharp and repeating radio bursts",.text "binary-like spacing architecture",.text "stellar lithium depletion"]),("adverse_or_heterogeneous",.array [.text "solar and radio exponents are not one universal exact value",.text "burst distributions include repeating and bimodal populations",.text "planetary architectures are diverse",.text "lithium deficit is factor-of-few rather than one exact universal half"]),("unresolved",.array [.text "tipping thresholds and interactions uncertain",.text "transient source mechanisms incomplete",.text "stellar lithium mechanism and magnitude contested"]),("protected_prior",.array [.text "earthquake unit exponent",.text "Parker range correspondence",.text "Tully-Fisher fourth-power endpoint",.text "damped gravitational ringdown"]),("nonpurpose_matched",.array [.text "all 25 identity-first records retained regardless of relevance"])]
set_option genInjectivity false in
structure WordDocument where
 path : String
 title : String
 abstractKeys : List String

theorem WordDocument.mk.inj {x0 x1 x2 y0 y1 y2} (h : WordDocument.mk x0 x1 x2 = WordDocument.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem WordDocument.mk.inj_iff {x0 x1 x2 y0 y1 y2} : WordDocument.mk x0 x1 x2 = WordDocument.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact WordDocument.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def words (title : String) (abstractKeys : List String) : String :=
 Text.intercalate " " [title,Text.intercalate " " abstractKeys]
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

def sourceTarget (files : List Snapshot) (json : List JsonDocument) (wordDocuments : List WordDocument) : Except String Result := do
 let obsBytes ← readSnapshot files observationPath
 let payload ← readJson json observationPath
 let identityPath ← requiredField payload "target_identity_registration_path" >>= asString
 let identityBytes ← readSnapshot files identityPath
 let expected ← requiredField payload "target_identity_registration_hash"
 if !Text.equal (render (.text (bytesHash identityBytes))) (render expected) then throw "target identity changed"
 let identity ← readJson json identityPath
 if !isFalse (field identity "target_content_present") then throw "target content present before registration"
 let selected ← requiredField identity "selected" >>= asRows
 let ids ← selected.mapM (fun row => requiredField row "openalex_id")
 let rows ← requiredField payload "documents" >>= asRows
 let docs ← rows.mapM fun row => do
  let id ← requiredField row "openalex_id"
  if !(ids.any (fun x => Text.equal (render x) (render id))) then throw "unregistered source"
  let path ← requiredField row "snapshot_path" >>= asString
  let bytes ← readSnapshot files path
  let hash ← requiredField row "snapshot_hash"
  if !Text.equal (render (.text (bytesHash bytes))) (render hash) then throw "source changed"
  match wordDocuments.find? (fun d => Text.equal d.path path) with
  | none => throw (Text.append "missing parsed source: " path)
  | some d => pure (⟨row,words d.title d.abstractKeys⟩ : Document)
 let _ ← requirements.mapM fun (id,fragments) => do
  match docs.reverse.find? (fun d => Text.equal (render (field d.row "openalex_id")) (render (.text id))) with
  | none => throw (Text.append "required observation absent: " id)
  | some d =>
   if fragments.any (fun f => !Text.contains (SFT.Chemistry.SourceText.casefold d.corpus) (SFT.Chemistry.SourceText.casefold f)) then
    throw (Text.append "required observation absent: " id)
   pure ()
 let identities ← docs.mapM fun d => do
  pure (Value.array [← requiredField d.row "openalex_id",← requiredField d.row "snapshot_hash",← requiredField d.row "class"])
 let sourceIds ← docs.mapM fun d => do
  pure (Text.append "OPENALEX:" (← requiredField d.row "openalex_id" >>= asString))
 let extraction := SFT.Host.Canonical.identity (.array [.text (bytesHash obsBytes),.text (bytesHash identityBytes),.array identities,resultClasses])
 pure ⟨expectedLabel,extraction,sourceIds,resultClasses⟩
def resultValue (r : Result) : Value := .array [.text r.label,.text r.extractionHash,.array (r.sourceIds.map Value.text),r.classes]
theorem eightRequiredGroups : requirements.length=8 := rfl
theorem fiveResultClasses : (match resultClasses with | .object xs => xs.length | .null | .text _ | .integer _ | .boolean _ | .array _ => 0)=5 := rfl
theorem emptyAbstract (title : String) : words title []=Text.intercalate " " [title,""] := rfl
theorem orderedAbstract (title a b : String) : words title [a,b]=Text.intercalate " " [title,Text.intercalate " " [a,b]] := rfl
end SFT.AstronomyCosmology.PriorReturnFamilySource
