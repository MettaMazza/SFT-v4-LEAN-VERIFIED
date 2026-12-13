import SFT.AstronomyCosmology.PriorReturnFamilySource
import SFT.Medicine.PlaceboFamilySource
namespace SFT.SocialCollectiveSystems.ExactSocialFamilySource
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.SourceExtraction (field)
open SFT.Medicine.PlaceboFamilySource (Snapshot JsonDocument readSnapshot readJson bytesHash requiredField asString asRows isFalse)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def observationPath : String := "evidence/external/social/exact_return_2026-07-28/observations.json"
def expectedLabel : String := "preferential-cumulative-advantage-and-inequality-observed-context-dependent__aggregation-can-coexist-with-controversy-dissent-and-polarization__boom-bust-and-financial-business-cycles-observed-with-hysteresis-and-synchronization-variation__all-adverse-broken-reversed-institutional-and-unresolved-rows-retained"
def requirements : List (String × List String) := [("W3209182915",["Preferential Attachment"]),("W4224865597",["Inequality and cooperation"]),("W2991820155",["controversy and consensus"]),("W4225006216",["Dissenting Voices"]),("W1998681109",["Booms Gone Bust"]),("W3032159678",["Hysteresis and Business Cycles"]),("W2958987598",["synchronization"])]
def resultClasses : Value := .object [("favorable",.array [.text "preferential attachment and cumulative inequality",.text "controversy and dissent within collective aggregation",.text "recurrent boom-bust and business/financial cycles"]),("heterogeneous_or_adverse",.array [.text "organizational and gender mechanisms",.text "cross-country and network context",.text "deliberation can succeed or fail",.text "cycles differ and synchronize imperfectly"]),("broken_reversed_intervened",.array [.text "mobility changes wealth inequality",.text "institutional design alters group decisions",.text "monetary policy and leverage alter crises",.text "hysteresis breaks simple periodic return"]),("unresolved",.array [.text "causal universality is not established",.text "exact Fold shares are normalized mechanisms rather than measured universal effect sizes"]),("nonpurpose_matched",.array [.text "all 21 identities retained"])]
abbrev WordDocument := SFT.AstronomyCosmology.PriorReturnFamilySource.WordDocument
abbrev words := SFT.AstronomyCosmology.PriorReturnFamilySource.words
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
 if !Text.equal (render (.text (bytesHash identityBytes))) (render expected) then throw "identity failure"
 let identity ← readJson json identityPath
 if !isFalse (field identity "target_content_present") then throw "identity failure"
 let selected ← requiredField identity "selected" >>= asRows
 let ids ← selected.mapM (fun row => requiredField row "openalex_id")
 let rows ← requiredField payload "documents" >>= asRows
 let docs ← rows.mapM fun row => do
  let path ← requiredField row "snapshot_path" >>= asString
  let id ← requiredField row "openalex_id"
  if !(ids.any (fun x => Text.equal (render x) (render id))) then throw "source failure"
  let bytes ← readSnapshot files path
  let hash ← requiredField row "snapshot_hash"
  if !Text.equal (render (.text (bytesHash bytes))) (render hash) then throw "source failure"
  match wordDocuments.find? (fun d => Text.equal d.path path) with
  | none => throw (Text.append "missing parsed source: " path)
  | some d => pure (⟨row,words d.title d.abstractKeys⟩ : Document)
 let _ ← requirements.mapM fun (id,fragments) => do
  match docs.reverse.find? (fun d => Text.equal (render (field d.row "openalex_id")) (render (.text id))) with
  | none => throw (Text.append "required Social observation absent " id)
  | some d =>
   if fragments.any (fun f => !Text.contains (SFT.Chemistry.SourceText.casefold d.corpus) (SFT.Chemistry.SourceText.casefold f)) then
    throw (Text.append "required Social observation absent " id)
   pure ()
 let identities ← docs.mapM fun d => do
  pure (Value.array [← requiredField d.row "openalex_id",← requiredField d.row "snapshot_hash",← requiredField d.row "class"])
 let sourceIds ← docs.mapM fun d => do
  pure (Text.append "OPENALEX:" (← requiredField d.row "openalex_id" >>= asString))
 let extraction := SFT.Host.Canonical.identity (.array [.text (bytesHash obsBytes),.text (bytesHash identityBytes),.array identities,resultClasses])
 pure ⟨expectedLabel,extraction,sourceIds,resultClasses⟩
def resultValue (r : Result) : Value := .array [.text r.label,.text r.extractionHash,.array (r.sourceIds.map Value.text),r.classes]
theorem sevenRequiredGroups : requirements.length=7 := rfl
theorem fiveResultClasses : (match resultClasses with | .object xs => xs.length | .null | .text _ | .integer _ | .boolean _ | .array _ => 0)=5 := rfl
theorem emptyAbstract (title : String) : words title []=Text.intercalate " " [title,""] := rfl
theorem orderedAbstract (title a b : String) : words title [a,b]=Text.intercalate " " [title,Text.intercalate " " [a,b]] := rfl
end SFT.SocialCollectiveSystems.ExactSocialFamilySource
