from compile_new import module
import time,fcntl
from guard import d
with open(d/"lock","a") as lock:
 fcntl.flock(lock,fcntl.LOCK_EX)
from pathlib import Path
import runpy
def compile_new(name):
 p=Path('SFT/MathematicsTranslation')/(name+'.lean')
 while True:
  before=p.stat().st_mtime_ns
  try:module('SFT.MathematicsTranslation.'+name);return
  except RuntimeError as e:
   print(e,flush=True)
   for _ in range(90):
    time.sleep(1)
    if before!=p.stat().st_mtime_ns:break
   else:raise
if True:
 for n in ['ReversibleTail','ReversibleTailIndependent','ReversibleTailExecution']:
  compile_new(n)
 for i in range(2503,2507):
  tag=f'ReversibleQuantumForms{i-2488:03}'
  for n in [f'Binding{i}',tag,tag+'Execution']:compile_new(n)
  # The recorder stops immediately after the requested row.
  script=Path(__file__).with_name('revx_record.py').read_text().replace('range(2501,2507)',f'range({i},{i+1})')
  exec(compile(script,'revx_record.py','exec'),{})
 for n in ['QuantumStateOperations','QuantumStateWitnesses']:compile_new(n)
