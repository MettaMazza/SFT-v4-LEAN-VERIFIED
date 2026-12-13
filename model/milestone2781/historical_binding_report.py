"""Identify the exact source-binding report snapshot, its coverage and both source identities."""
from pathlib import Path
import subprocess,json,hashlib
p=Path('milestone2781/review')
g=['git','-C','../ernos-labs-sft-platform']
rev=subprocess.check_output(g+['rev-parse','f0b2379d']).decode().strip()
def historical(path):
    return subprocess.check_output(g+['show',rev+':'+path],stderr=subprocess.DEVNULL)
digest=lambda b:'sha256:'+hashlib.sha256(b).hexdigest()
report_path='generated/lean4_validation/reports/whole_model_validation.json'
report= json.loads(historical(report_path))
(p/'historical-whole-model-report.json').write_bytes(historical(report_path))
snap={}
for path,key in [('census/claims.json','census_file_hash'),('census/execution_manifest.json','execution_manifest_file_hash')]:
    b=historical(path);assert digest(b)==report[key]
    snap[key]={row['claim_id']:row for row in json.loads(b)['claims']}
res=[]
for i in range(2757,2769):
    evidence=json.loads((p/f'{i}-manifest-difference.json').read_bytes())
    cid=evidence['claim'];cert=json.loads(historical(evidence['certificate']))
    files=evidence['declared_files']
    assert snap['execution_manifest_file_hash'][cid]['execution_file']==evidence['wrapper']
    assert cert['engine_receipt_hash']==snap['census_file_hash'][cid]['receipt_hash']
    assert all(digest(historical(v['path']))==v['content_hash'] for v in files)
    res.append(dict(position=i,claim=cid,receipt=cert['engine_receipt_hash'],wrapper=evidence['wrapper'],
          required=cert['source_manifest_hash'],recovered=evidence['observed']))
out=dict(revision=rev,report_path=report_path,report_sha256=digest(historical(report_path)),
     census_sha256=report['census_file_hash'],execution_manifest_sha256=report['execution_manifest_file_hash'],
     archived_source_binding_passed=report['source_binding_passed_claim_count'],issues=report['issues'],entries=res,
     interpretation='The retained 2,777-claim report records a pass for the census and execution manifest containing these twelve current-lineage entries. The published file bytes at that revision reproduce the recoverable manifest digests listed here. The historical working-tree input bytes remain unresolved.')
(p/'historical-binding-snapshot.json').write_text(json.dumps(out,indent=2)+'\n')
