from pathlib import Path
import sys,json,ast,re
w=Path('work');r=w/'turn1064_recovery';stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.astronomy;sft.astronomy.__path__=[str(stage/'sft/astronomy')]+list(sft.astronomy.__path__)
import sft.astronomy.prior_return_external_v1 as source
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(z)for z in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(z)+')'for k,z in x.items())+']'
 raise TypeError(type(x))
tree=ast.parse((stage/'sft/astronomy/prior_return_external_v1.py').read_text());fn=next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name=='source_target');classes=next(ast.literal_eval(x.value)for x in fn.body if isinstance(x,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='classes'for t in x.targets))
s='''import SFT.Medicine.PlaceboFamilySource
namespace SFT.AstronomyCosmology.PriorReturnFamilySource
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.SourceExtraction (field)
open SFT.Medicine.PlaceboFamilySource (Snapshot JsonDocument readSnapshot readJson bytesHash requiredField asString asRows isFalse)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
s+='def observationPath : String := '+q(source.ROOT_DIR+'/'+source.OBS)+'\n'
s+='def expectedLabel : String := '+q(source.PREDICTION_LABEL)+'\n'
s+='def requirements : List (String × List String) := ['+','.join('('+q(k)+','+q(list(z))+')'for k,z in source.REQUIRED.items())+']\n'
s+='def resultClasses : Value := '+v(classes)+'\n'
s+='''structure WordDocument where
 path : String
 title : String
 abstractKeys : List String
def words (title : String) (abstractKeys : List String) : String :=
 Text.intercalate " " [title,Text.intercalate " " abstractKeys]
structure Document where
 row : Value
 corpus : String
structure Result where
 label : String
 extractionHash : String
 sourceIds : List String
 classes : Value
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
'''
(r/'SFT/AstronomyCosmology/PriorReturnFamilySource.lean').write_text(s)
s=(w/'build_placeboempirical2131_source.py').read_text().replace('2131','2137').replace('placeboempirical','astrofamily').replace('PlaceboFamilySource','PriorReturnFamilySource').replace('SFT/Medicine','SFT/AstronomyCosmology').replace('SFT.Medicine','SFT.AstronomyCosmology');(w/'build_astrofamily2137_source.py').write_text(s)
