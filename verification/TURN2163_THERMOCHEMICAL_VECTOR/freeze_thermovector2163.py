from pathlib import Path
import json,hashlib,shutil
w=Path('work');r=w/'turn1064_recovery';receipt='verification/TURN2163_THERMOCHEMICAL_VECTOR_COMPLETION.json';e=r/'verification/TURN2163_THERMOCHEMICAL_VECTOR';audit=json.load(open(w/'thermovector2163_full_audit_report.json'));inputRel='reference/v3/census/chemistry_valid_001_012_dependency_registry_v2.json';p=r/inputRel;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(w/'pinned1312/census/chemistry_valid_001_012_dependency_registry_v2.json',p)
paths=list(audit['source_sha256'])+['ThermoVectorEntryProgram2163.lean','SFT.lean','Audit.lean','reference/CORRESPONDENCE.json','COVERAGE.json','README.md','docs/assets/sft-banner.svg','TIMELINE.txt','ZENODO_PAPER_DRAFT.txt','CONTINUATION_STATE.json',receipt,inputRel,'ThermoVectorValidationProgram2163.lean']+[str(p.relative_to(r))for p in e.iterdir()if p.is_file()]
paths += [str(p.relative_to(r))for p in (r/'verification/TURN2162_PUSH_CONTINUATION').iterdir()if p.is_file()]
frozen=Path('/Volumes/One Touch/SFT native runtime/checkpoint2163_files');manifest=[]
for rel in dict.fromkeys(paths):
 b=(r/rel).read_bytes();p=frozen/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);manifest.append(dict(path=rel,file=str(p),bytes=len(b),sha=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()))
(w/'checkpoint2163_manifest.json').write_text(json.dumps(manifest,indent=2));print('Frozen',len(manifest),'paths')
