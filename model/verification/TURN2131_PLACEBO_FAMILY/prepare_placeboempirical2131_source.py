from pathlib import Path
import sys,json,ast
w=Path('work');r=w/'turn1064_recovery';stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.medicine;sft.medicine.__path__=[str(stage/'sft/medicine')]+list(sft.medicine.__path__)
import sft.medicine.placebo_nocebo_external_v1 as source
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(z)for z in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(z)+')'for k,z in x.items())+']'
 raise TypeError(type(x))
tree=ast.parse((stage/'sft/medicine/placebo_nocebo_external_v1.py').read_text());fn=next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name=='source_target');classes=next(ast.literal_eval(x.value)for x in fn.body if isinstance(x,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='classes'for t in x.targets))
s='''import SFT.Biology.LifeOrganizationSource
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
structure JsonDocument where
 path : String
 value : Value
'''
s+='def observationPaths : List String := '+q([source.ROOT_DIR+'/'+f for f in source.OBSERVATION_FILES])+'\n'
s+='def expectedLabel : String := '+q(source.PREDICTION_LABEL)+'\n'
s+='def requirements : List (String × List String) := ['+','.join('('+q(k)+','+q(list(z))+')'for k,z in source.REQUIRED.items())+']\n'
s+='def resultClasses : Value := '+v(classes)+'\n'
s+='''def requiredField (value : Value) (key : String) : Except String Value :=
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
structure Document where
 row : Value
 corpus : String
structure Result where
 label : String
 extractionHash : String
 sourceIds : List String
 classes : Value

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
'''
(r/'SFT/Medicine/PlaceboFamilySource.lean').write_text(s)
s=(w/'build_placeborecord2130.py').read_text().replace('placeborecord2130','placeboempirical2131').replace('2130','2131').replace('PlaceboClinicalRecord','PlaceboFamilySource');(w/'build_placeboempirical2131_source.py').write_text(s)
