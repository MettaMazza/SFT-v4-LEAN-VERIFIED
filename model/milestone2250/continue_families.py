"""Continue at the persisted dependency cursor; one registrar owns the milestone."""
import fcntl,json,subprocess,sys,time
from pathlib import Path
d=Path('milestone2250');cur=Path('CONTINUATION_STATE.json')
def position():return json.loads(cur.read_bytes())['translation_cursor']['next_position']
lock=(d/'continuation.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
while position()<=2012:
 time.sleep(5)
order=json.loads((d/'review/translation-order.json').read_text())['entries']
while position()<=2250:
 i=position();e=order[i-2001];stem=e['module'].split('.')[-1][:-12];short=e['claim'].split('-')[2].lower()
 script=d/(short+'_record.py')
 if not script.is_file():raise RuntimeError(f'Pending native family {i} {short}')
 with (d/(short+'.log')).open('a') as log:
  subprocess.run([sys.executable,str(d/'run_family.py'),stem,short],stdout=log,stderr=subprocess.STDOUT,check=True)
 if position()==i:raise RuntimeError(i)
