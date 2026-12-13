from pathlib import Path as P
import json,re,os
os.chdir(P(__file__).resolve().parent)
src=P('../publication/emergency/riemann-comparison/original-snapshots/SFT-v1/secondary_investigation')
table={}
for line in (src/'consciousness_matter_coupling_findings.md').read_text().splitlines():
 m=re.fullmatch(r'\| 1/(\d+) \| (\d+)/(\d+) \| (FAILED|\d+) \| (FAILED|\d+) \|',line.strip())
 if m:
  d,p,b,t,r=m.groups()
  table[d,p,b,'take']=t
  table[d,p,b,'rotate']=r
rows=[];grids=[]
for line in P('temporal.log').read_text().splitlines():
 if line.startswith('trajectory '):
  _,d,p,b,q,mode,window,start,period,least,distinct,stop,trace=line.split(' ',12)
  if mode=='plain':continue
  original=table.pop((d,p,b,mode))
  rows.append(dict(C='1/'+d,M=p+'/'+b,operation=mode,reported=original,window=window,matches=original==window,first_cycle_index=int(start) if int(period) else None,joint_period=int(period) or None,matter_period=int(least) or None,distinct_in_cycle=int(distinct) or None,collision=None if stop=='none' else int(stop)))
 if line.startswith('grid '):
  _,d,p,b,rot,depth,q,count,alone,past,depths=line.split(' ',10)
  grids.append(dict(C='1/'+d,M=p+'/'+b,rotate=rot=='true',depth=int(depth),grid=int(q),reachable=int(count),future_without_C=int(alone),past_hits=int(past),minimum_depths=json.loads(depths)))
assert len(rows)==70 and not table and len(grids)==30
assert all(x['future_without_C']==20 and 999 not in x['minimum_depths'] for x in grids)
assert all(x['past_hits']==0 for x in grids if not x['rotate'])
print('window matches',sum(x['matches'] for x in rows),'of',len(rows))
print('finite numeric rows',sum(x['window']!='FAILED' for x in rows),'different from true period',sum(x['window']!='FAILED' and str(x['matter_period'])!=x['window'] for x in rows))
P('phase-comparison.json').write_text(json.dumps(dict(trajectories=rows,grids=grids),indent=2)+'\n')
expected={}
for x in rows:
 key=tuple([x['C'].split('/')[1],*x['M'].split('/'),x['operation']])
 expected[key]=[str(x[t]).lower() for t in ['first_cycle_index','joint_period','matter_period','collision']]
expected['7','3','31','rotate']=['0','105','105','none']
for line in P('rational.log').read_text().splitlines():
 fields=line.split()
 assert expected.pop(tuple(fields[:4]))==fields[4:],line
assert not expected
print('All 70 trajectory outcomes and the 217-grid period independently reproduced.')
