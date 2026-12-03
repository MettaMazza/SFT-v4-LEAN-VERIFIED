from pathlib import Path
import subprocess,time,hashlib,os,json
w=Path('work');r=w/'turn1064_recovery';src=r/'SFT/Physics/VacuumPositiveFloorEntryGrammar.lean';digest=hashlib.sha256(src.read_bytes()).hexdigest();pid=23702
while True:
 p=subprocess.run(['ps','-p',str(pid),'-o','command='],capture_output=True,text=True)
 if p.returncode or 'VacuumPositiveFloorEntryGrammar.lean' not in p.stdout:break
 time.sleep(3)
assert hashlib.sha256(src.read_bytes()).hexdigest()==digest
s=(w/'resume_vacuum2096_entry.py').read_text()
a=s.index(" with log.open('w') as f:subprocess.run(");b=s.index('\n assert hashlib.sha256',a)
original=s[a:b]
replacement=" if not (m=='VacuumPositiveFloorEntryGrammar' and src.with_suffix('.olean').exists() and gen.exists() and src.with_suffix('.olean').stat().st_mtime>=src.stat().st_mtime and gen.stat().st_mtime>=src.stat().st_mtime):\n"+'\n'.join(' '+line for line in original.splitlines())
s=s[:a]+replacement+s[b:]
exec(compile(s,'recovered2097','exec'),{})
print('PASS retained grammar output recovered/audited; remaining entry modules built',flush=True)
