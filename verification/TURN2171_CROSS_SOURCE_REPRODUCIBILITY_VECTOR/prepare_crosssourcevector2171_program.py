from pathlib import Path
import sys,json,dataclasses,subprocess,hashlib
w=Path('work');stage=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str((stage/'sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.valid_001_012_laws_v2 import SPECS,ValidationProgram as Program
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
cid='SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010';spec=SPECS[cid];pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';repo='/Volumes/One Touch/ernos-labs-sft-platform'
files=['sft/chemistry/valid_001_012_laws_v2.py','sft/chemistry/valid_001_012_external_v2.py','sft/chemistry/valid_001_012_execution_v2.py','sft/physics/structural_constants.py','census/chemistry_valid_001_012_dependency_registry_v2.json','experiments/external_sources/chemistry/valid_001_012_complete_empirical_vector_v2.json','claims/'+cid+'/execution.py']
rows=json.load(open(stage/'census/claims.json'))['claims']
def pinned(f):
 raw=subprocess.check_output(['git','-C',repo,'show',pin+':'+f]);p=stage/f;p.parent.mkdir(parents=True,exist_ok=True)
 if p.exists():assert p.read_bytes()==raw,f
 else:p.write_bytes(raw)
 return raw
for d in spec.dependencies:
 wanted=next(row['receipt_hash']for row in rows if row['claim_id']==d);matches=[]
 paths=subprocess.check_output(['git','-C',repo,'ls-tree','-r','--name-only',pin,'claims/'+d],text=True).splitlines()
 for f in paths:
  if Path(f).name.startswith('certificate')and f.endswith('.json'):
   raw=pinned(f)
   if json.loads(raw).get('engine_receipt_hash')==wanted:matches.append(f)
 assert len(matches)==1,(d,matches)
 files.extend(['claims/'+d+'/registration.json',matches[0]])
for f in files+['generated/chemistry/valid_001_012_validator_v2.py','claims/'+cid+'/certificate.json','claims/'+cid+'/empirical_validation.json']:pinned(f)
reg=json.load(open(stage/'census/chemistry_valid_001_012_dependency_registry_v2.json'));vec=json.load(open(stage/'experiments/external_sources/chemistry/valid_001_012_complete_empirical_vector_v2.json'));vr={x['claim_id']:x for x in vec['claims']};bound=[]
for d in spec.vector_claim_ids:
 for key in ['registration','certificate','controls','receipt']:
  row=vr[d];f=row[key+'_path'];h=row.get(key+'_sha256')or row['receipt_file_sha256'];p=stage/f
  if not p.exists()or'sha256:'+hashlib.sha256(p.read_bytes()).hexdigest()!=h:pinned(f)
  assert 'sha256:'+hashlib.sha256(p.read_bytes()).hexdigest()==h
  bound.append(dict(path=f,sha256=h))
manifestStage=w/'crosssourcevector2171_manifest_source'
for f in files:
 p=manifestStage/f;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes((stage/f).read_bytes())
manifest=build_source_manifest(manifestStage,[manifestStage/f for f in files]);cert=json.load(open(stage/'claims'/cid/'certificate.json'));assert manifest.manifest_hash==cert['source_manifest_hash'];program=Program(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
for name,value in [('original_program',expected),('spec',dataclasses.asdict(spec)),('program_manifest',canonical_value(manifest)),('member_files',bound)]: (w/f'crosssourcevector2171_{name}.json').write_text(json.dumps(value,indent=2)+'\n')
print('PASS v2original programme;',len(files),'manifest artifacts;',len(bound),'member files',flush=True)
