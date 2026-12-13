from pathlib import Path
import json,time,subprocess,datetime,shutil
w=Path('work');r=w/'turn1064_recovery'
p=w/'crosssourcevector2171_empirical_adverse_report.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
subprocess.run(['python3','work/register_crosssourcevector2171.py'],check=True)
with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write((w/'crosssourcevector2171_paper_section.txt').read_text())
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN2171 — '+datetime.datetime.now(datetime.timezone.utc).isoformat()+': Continued original cross-source reproducibility VALID-010 after polymer completion1481. Bound 129original member identities and preceding polymer vector,267manifest artifacts and516member file hashes. Reused shared zero-axiom V2source/experiment operations and existing native objects. Instantiated exact membership/count/uniqueness/value-free witnesses, original256candidate grammar, controls, native programme and full empirical adapter with source number010. Initial core and witness-wrapper compilations reached the default Lean recursion-depth limit. Preserved both failed logs, set local maxRecDepth10000, and retried only those required compilation stages; proof statements, complete enumeration and8GiB memory limit unchanged. Core and entry131declared audit scope includes28retained shared declarations; all empty axiom dependencies. Full original programme and independent validator/three adverses PASS; complete original source check/empirical receipt and unchanged protected tree PASS; three original evidence-tampering guard comparisons PASS. Registered1481→1482 immediately, adding103new audited declarations and52theorems. Appended equations, full 129-member evidence rows and original source/Lean/timeline correspondence to cumulative manuscript. Continue actual cursor toward1500 review pause.\n')
while not(w/'canonical2170_checkpoint_sync.json').exists():time.sleep(3)
e=r/'verification/TURN2170_PUSH_CONTINUATION';e.mkdir(exist_ok=True)
for n in ['checkpoint2170_verified.json','canonical2170_checkpoint_sync.json']:shutil.copyfile(w/n,e/n)
commit=json.load(open(w/'checkpoint2170_verified.json'))['commit']
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN2170 PUSH OUTCOME — '+datetime.datetime.now(datetime.timezone.utc).isoformat()+': GitHub '+commit+' and canonical frozen checkpoint verified.\n')
subprocess.run(['python3','work/freeze_crosssourcevector2171.py'],check=True)
