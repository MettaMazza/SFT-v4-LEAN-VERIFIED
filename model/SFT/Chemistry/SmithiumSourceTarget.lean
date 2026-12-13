import SFT.Chemistry.SmithiumSourceText
import SFT.Chemistry.MultiSourceExtraction
import SFT.Materials.MaterialSource
namespace SFT.Chemistry.SmithiumSourceTarget
open SFT.Host SFT.Host.Canonical
open SourceExtraction (field textField)
open ExtendedExtraction (strValue truth isObject)
open MultiSourceExtraction (exactKeys)
abbrev Snapshot := SFT.Materials.MaterialSource.Snapshot
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def registryPath : String := "evidence/external/chemistry/smithium_2026-07-28/observations.json"
def targetId : String := "SMITHIUM-COMPLETE-OFFICIAL-STATUS-2026-07-28"
def schema : String := "sft-v3-smithium-source-derived-observations/1"
def readSource := SFT.Materials.MaterialSource.readSnapshot
def digest := SFT.Materials.MaterialSource.bytesHash

def requiredField (v : Value) (name : String) : Except String Value :=
 match v with
 | .object fields => match fields.find? (fun p => Text.equal p.1 name) with
  | some p => .ok p.2
  | none => .error (Text.join ["KeyError: '",name,"'"])
 | .null | .text _ | .integer _ | .boolean _ | .array _ => .error "TypeError: source row is not a dictionary"

def loadDocuments (files : List Snapshot) : List Value → List (String × String) → List Value → Except String (List (String × String) × List Value)
 | [],corpora,identities => .ok (corpora,identities)
 | doc::rest,corpora,identities => do
  if !isObject doc then throw "Smithium source document row is invalid"
  let path := strValue (← requiredField doc "snapshot_path")
  let bytes ← readSource files path
  let hash := digest bytes
  if !Text.equal (render (.text hash)) (render (field doc "snapshot_hash")) then
   throw "Smithium official source bytes differ from registration"
  let body := String.ofList (Text.decode bytes.size bytes.data.toList)
  if !(body.toUTF8.data.toList.map UInt8.toNat == bytes.data.toList.map UInt8.toNat) then throw "UnicodeDecodeError: invalid UTF-8 source"
  let name := String.ofList (((Text.chars path).reverse.dropWhile (fun c => c.toNat == 47)).takeWhile (fun c => c.toNat != 47)).reverse
  let corpus := SmithiumSourceText.normalize body
  let next := (corpora.filter (fun p => !Text.equal p.1 name))++[(name,corpus)]
  let identity : Value := .object [("path",.text path),("hash",.text hash)]
  loadDocuments files rest next (identities++[identity])

def extractFeatures (corpora : List (String × String)) : List Value → Except String (List String)
 | [] => .ok []
 | feature::rest => do
  if !exactKeys feature ["document","normalized_feature","required_fragment"] then
   throw "Smithium feature row is invalid"
  let name := strValue (field feature "document")
  let corpus ← match corpora.find? (fun p => Text.equal p.1 name) with
   | none => throw "Smithium feature names an unregistered source"
   | some p => pure p.2
  let fragment := SmithiumSourceText.normalize (strValue (field feature "required_fragment"))
  if !Text.contains (SourceText.casefold corpus) (SourceText.casefold fragment) then
   throw (Text.append "Smithium source does not reproduce registered fragment: " name)
  let tail ← extractFeatures corpora rest
  pure (strValue (field feature "normalized_feature")::tail)

def checkedStatus (registry : Value) : Except String Value := do
 let status := field registry "preserved_result_classes"
 if !exactKeys status ["absent","adverse","favorable_correspondence","unresolved"] then
  throw "Smithium result-class ledger is incomplete"
 if !truth (field status "absent") || !truth (field status "favorable_correspondence") || !truth (field status "unresolved") then
  throw "Smithium favorable, absent and unresolved records must all be retained"
 pure status

set_option genInjectivity false in
structure Result where
 label : String
 registryHash : String
 sourceIdentities : List Value
 resultClasses : Value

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


def sourceDerivedTarget (files : List Snapshot) (registry : Value) (registryBytes : ByteArray) : Except String Result := do
 if !Text.equal (render (field registry "schema")) (render (.text schema)) then
  throw "Smithium observation registry schema differs"
 if !Text.equal (render (field registry "target_id")) (render (.text targetId)) then
  throw "Smithium target identity differs"
 let documents ← match field registry "support_documents" with
  | .array xs => if xs.length == 3 then pure xs else throw "Smithium source family is incomplete"
  | .null | .text _ | .integer _ | .boolean _ | .object _ => throw "Smithium source family is incomplete"
 let (corpora,identities) ← loadDocuments files documents [] []
 let features ← match field registry "ordered_feature_extractions" with
  | .array xs => if xs.length == 6 then pure xs else throw "Smithium feature extraction is incomplete"
  | .null | .text _ | .integer _ | .boolean _ | .object _ => throw "Smithium feature extraction is incomplete"
 let labels ← extractFeatures corpora features
 let status ← checkedStatus registry
 pure ⟨Text.intercalate "__" labels,digest registryBytes,identities,status⟩

def resultValue (r : Result) : Value := .array [.text r.label,.text r.registryHash,.array r.sourceIdentities,r.resultClasses]

theorem statusRetained (registry result : Value) (h : checkedStatus registry = .ok result) : result = field registry "preserved_result_classes" := by
 unfold checkedStatus at h
 dsimp only at h
 cases g : exactKeys (field registry "preserved_result_classes") ["absent","adverse","favorable_correspondence","unresolved"] with
 | false => rw [g] at h; cases h
 | true =>
  rw [g] at h
  cases g2 : (!truth (field (field registry "preserved_result_classes") "absent") || !truth (field (field registry "preserved_result_classes") "favorable_correspondence") || !truth (field (field registry "preserved_result_classes") "unresolved")) with
  | true => rw [g2] at h; cases h
  | false => rw [g2] at h; exact (Except.ok.inj h).symm

theorem schemaRejection (files : List Snapshot) (registry : Value) (bytes : ByteArray)
 (h : Text.equal (render (field registry "schema")) (render (.text schema)) = false) :
 sourceDerivedTarget files registry bytes = .error "Smithium observation registry schema differs" := by
 unfold sourceDerivedTarget
 rw [h]
 rfl

theorem noDocumentDrops (corpora : List (String × String)) (identities : List Value) :
 loadDocuments [] [] corpora identities = .ok (corpora,identities) := rfl
end SFT.Chemistry.SmithiumSourceTarget
