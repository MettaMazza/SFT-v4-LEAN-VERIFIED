"""Read pinned first-parent revisions and distinguish registration from final wording."""
import subprocess,json,os,hashlib
from pathlib import Path as P
os.chdir(P(__file__).resolve().parent)
b=json.loads(P('bindings.json').read_text())
rev=b['v3']
def git(*args):
 r=subprocess.run(['git','-C','../../ernos-labs-sft-platform',*args],capture_output=True,check=True)
 for line in r.stderr.decode().splitlines():
  if not line.startswith('error: non-monotonic index .git/objects/pack/._pack-'):raise RuntimeError(line)
 return r.stdout
paths=['audits/V1_V2_NOVEL_DERIVATION_RETURN_AUDIT_2026-07-28.md','audits/ACTIVE_NOVEL_RETURN_PROGRAMME_CHECKPOINT_2026-07-28.md','audits/consciousness_v1_v2_atomic_reconciliation.json','prior-work-ledger/README.md']
paths += ['claims/'+k+'/'+f+'.json' for k in b['candidates'] for f in ('registration','certificate')]
log=git('log','--first-parent','--format=@@%H%x09%aI%x09%an%x09%s','--name-only',rev,'--',*paths).decode()
events={p:[] for p in paths}
for line in log.splitlines():
 if line.startswith('@@'):
  commit,date,author,subject=line[2:].split('\t',3)
  event=dict(commit=commit,author_date=date,git_author=author,subject=subject)
 elif line in events:events[line].append(event)
assert all(events.values())
P('history.json').write_text(json.dumps(events,indent=2)+'\n')
print(len(events),len(set(e['commit'] for l in events.values() for e in l)),flush=True)
for p in paths[:2]:
 for e in events[p]:
  data=git('show',e['commit']+':'+p)
  P(e['commit'][:10]+'-'+P(p).name).write_bytes(data)
