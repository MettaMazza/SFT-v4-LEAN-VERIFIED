"""Verify old and refreshed receipt/certificate pairs without executing V3."""
from pathlib import Path as P
import json,zipfile,io,subprocess,hashlib,os
os.chdir(P(__file__).resolve().parent)
p=json.loads(P('provenance.json').read_text())
def read(path):return subprocess.check_output(['git','-C','../../ernos-labs-sft-platform','show',p['commit']+':'+path],stderr=subprocess.DEVNULL)
def sha(b):return 'sha256:'+hashlib.sha256(b).hexdigest()
def obj(path):return json.loads(read(path))
a=obj('audits/STALE_SOURCE_MANIFEST_CLEAN_READMISSION_2026-07-27.json')
g=obj('audits/PHYSICS_GRAND_LOCK_HISTORICAL_CERTIFICATE_PRESERVATION_2026-07-27.json')
raw=read(a['pre_readmission_archive_zip'])
assert sha(raw)==a['pre_readmission_archive_zip_sha256']
archive=zipfile.ZipFile(io.BytesIO(raw))
out={}
for k,x in p['alternates'].items():
 row=next(t for t in a['claims'] if t['claim_id']==k)
 entry=next(t for t in g['certificates'] if t['claim_id']==k)
 old=entry['canonical_certificate_path'];new=entry['versioned_refreshed_certificate_path']
 assert archive.read(old)==read(old)
 assert sha(read(old))==entry['historical_certificate_sha256']
 assert sha(read(new))==entry['versioned_refreshed_certificate_sha256']
 for path,stage in [(old,'old'),(new,'new')]:
  c=obj(path);e=obj(row[stage+'_receipt_path'])
  assert c['engine_receipt_hash']==row[stage+'_receipt_hash']==e['receipt_hash']
  assert all(c[f]==e[f] for f in ['derivation_seal_hash','external_validation_hash','empirical_validation_hash'])
  assert e['model_admitted']
 assert archive.read(row['old_receipt_path'])==read(row['old_receipt_path'])
 u,w=obj(old),obj(new)
 assert u['exact_result']==w['exact_result']
 differences={}
 for f in ['registration','candidate_census','elimination_receipt','controls','empirical_validation']:
  path='claims/'+k+'/'+f+'.json'
  before=json.loads(archive.read(path));after=obj(path)
  differences[f]=[key for key in sorted(set(before)|set(after)) if before.get(key)!=after.get(key)]
 out[k]=dict(historical=old,refreshed=new,certificate_changes=sorted(f for f in set(u)|set(w) if u.get(f)!=w.get(f)),archive_comparison=differences,exact_result_unchanged=True)
 print(k,differences)
P('readmission.json').write_text(json.dumps(dict(commit=p['commit'],archive=sha(raw),claims=out),indent=2)+'\n')
