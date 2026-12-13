from pathlib import Path
import json,struct,math,subprocess,hashlib,os
w=Path('work');d=json.loads((w/'raman2025_source_views.json').read_text());bits=lambda v:struct.unpack('>Q',struct.pack('>d',v))[0]
inputs=dict(coefficients=[[bits(x)for x in cs]for cs in d['coefficient_columns']],rows=[dict(shift=bits(row['shift_float']),observed=[bits(x)for x in row['curve_floats']])for row in d['worksheet_rows']]);(w/'raman2026_replay_inputs.json').write_text(json.dumps(inputs))
expected=[];maximum=0.
for row in d['worksheet_rows']:
 shift=row['shift_float']
 for cs,observed in zip(d['coefficient_columns'],row['curve_floats']):
  height,width,rho,location,slope,intercept=cs
  value=height*math.exp((-math.log(2)/math.log(rho)**2)*math.log(((float(shift)-location)*(rho**2-1)/(width*rho))+1)**2)+slope*float(shift)+intercept
  error=abs(value-float(observed));maximum=max(maximum,error);expected.append(str(bits(value))+','+str(bits(error)))
expected.append('MAX,'+str(bits(maximum))+','+repr(maximum))
cmd=['python3','work/run_lean_guarded.py',str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean'),'-j1','-M8192','--run','work/RamanExternalReplay2026.lean']
env=dict(os.environ,LEAN_PATH=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/lib/lean')+':'+str((w/'turn1064_recovery').resolve())+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean');p=subprocess.run(cmd,capture_output=True,text=True,env=env);(w/'raman2026_replay.log').write_text(p.stdout+p.stderr);assert p.returncode==0,p.stdout+p.stderr
actual=p.stdout.splitlines();assert actual==expected,[(i,a,b)for i,(a,b)in enumerate(zip(actual,expected))if a!=b][:10]
(w/'raman2026_replay_result.json').write_text(json.dumps(dict(maximum_bits=bits(maximum),maximum_repr=actual[-1].split(',',2)[2],within_source_bound=maximum<=1e-12),indent=2)+'\n')
(w/'raman2026_replay_report.json').write_text(json.dumps(dict(status='PASS',scope='Source external numerical replay only; no zero-axiom claim for Float library',curves=len(expected)-1,all_replay_and_error_bits_equal=True,maximum_error=repr(maximum),maximum_bits=bits(maximum),source_sha256=hashlib.sha256((w/'RamanExternalReplay2026.lean').read_bytes()).hexdigest()),indent=2)+'\n');print('PASS',len(expected)-1,'Lean replay/absolute-error binary64 comparisons',repr(maximum),flush=True)
