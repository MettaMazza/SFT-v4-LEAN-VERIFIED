from pathlib import Path
import sys,json,subprocess,hashlib
w=Path('work');stage=(w/'pinned1312').resolve();v='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.biology;sft.biology.__path__=[str(stage/'sft/biology')]+list(sft.biology.__path__)
import sft.biology.prior_mechanisms_external_v1 as source
from sft.biology.sources import BIOLOGY_AUTHORITY_SOURCES,source_corpus
from sft.engine.canonical import canonical_value
files=[]
for row in BIOLOGY_AUTHORITY_SOURCES:
 p=stage/row.snapshot_path;p.parent.mkdir(parents=True,exist_ok=True);raw=subprocess.check_output(['git','-C',v,'show',pin+':'+row.snapshot_path])
 if p.exists():assert p.read_bytes()==raw
 else:p.write_bytes(raw)
 files.append(dict(path=row.snapshot_path,file=str(p),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest(),registered=row.snapshot_hash))
try:result={'ok':canonical_value(source._source_derived_target(stage))}
except Exception as e:result={'exception':type(e).__name__,'error':str(e)}
(w/'biofamily2127_original_target.json').write_text(json.dumps(result,indent=2)+'\n');(w/'biofamily2127_source_files.json').write_text(json.dumps(files,indent=2)+'\n')
print('Original extraction',result,'bytes',sum(f['bytes']for f in files))
q=lambda x:json.dumps(x,ensure_ascii=False)
ids=list(dict.fromkeys(x for x,_ in source.REQUIREMENTS))
formal=['SFT-BIO-ORIGIN-AUTOCATALYTIC-IGNITION-002','SFT-BIO-HOMOCHIRAL-AMPLIFICATION-002','SFT-BIO-SOMATIC-GERMLINE-ORBIT-SPLIT-002','SFT-BIO-NEURAL-HALF-ONE-THRESHOLD-002','SFT-BIO-DIFFERENTIATION-LOSS-CANCER-002','SFT-BIO-BOUNDED-ORBIT-ECOSYSTEM-002']
s='''import SFT.Biology.LifeOrganizationSource
namespace SFT.Biology.PriorMechanismFamily
open SFT.Host SFT.Host.Canonical
abbrev Snapshot := LifeOrganizationSource.Snapshot
abbrev Requirement := LifeOrganizationSource.Requirement
abbrev sources := LifeOrganizationSource.sources
abbrev corpus := LifeOrganizationSource.corpus
abbrev validateSources := LifeOrganizationSource.validateSources
abbrev readSnapshot := LifeOrganizationSource.readSnapshot
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
s+='def claimId : String := '+q(source.CLAIM_ID)+'\ndef expectedLabel : String := '+q(source.PREDICTION_LABEL)+'\n'
s+='def formalFamily : List String := '+q(formal)+'\n'
s+='def requirements : List Requirement := ['+','.join('⟨'+q(a)+','+q(b)+'⟩'for a,b in source.REQUIREMENTS)+']\n'
s+='''def sourceIds : List String := (requirements.map (fun r => r.sourceId)).foldl
 (fun acc value => if acc.any (Text.equal value) then acc else acc++[value]) []
def hasExternalValidator (cid : String) : Bool := Text.equal cid claimId
structure Result where
 label : String
 extractionHash : String
 sourceIds : List String
def extractRequirements (files : List Snapshot) : Except String Result := do
 let receipts ← requirements.mapM fun requirement => do
  let row ← match sources.find? (fun s => Text.equal s.sourceId requirement.sourceId) with
   | none => .error (Text.join ["'",requirement.sourceId,"'"])
   | some s => .ok s
  let bytes ← readSnapshot files row.path
  let folded := SFT.Chemistry.SourceText.casefold requirement.fragment
  if !(Text.contains (corpus bytes) folded) then
   throw (Text.join ["required Biology feature absent: ",requirement.sourceId," :: ",requirement.fragment])
  return Value.array [.text requirement.sourceId,.text row.digest,.text folded]
 return ⟨expectedLabel,identity (.array receipts),sourceIds⟩
def sourceDerivedTarget (files : List Snapshot) : Except String Result := do
 validateSources files
 extractRequirements files
def resultValue (result : Result) : Value := .array [.text result.label,.text result.extractionHash,.array (result.sourceIds.map Value.text)]
theorem sixFormalLaws : formalFamily.length=6 := rfl
theorem fourteenFragments : requirements.length=14 := rfl
theorem sevenSources : sourceIds.length=7 := rfl
theorem formalFamilyBeforeObservation : formalFamily.all (fun cid => !hasExternalValidator cid)=true := rfl
theorem familyHasObservation : hasExternalValidator claimId=true := rfl
theorem sourceChecksReused (files : List Snapshot) (checked : validateSources files=.ok ()) :
 sourceDerivedTarget files=extractRequirements files := by
 unfold sourceDerivedTarget
 rw [checked]
 rfl
end SFT.Biology.PriorMechanismFamily
'''
(w/'turn1064_recovery/SFT/Biology/PriorMechanismFamily.lean').write_text(s)
