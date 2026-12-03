from pathlib import Path
import concurrent.futures,subprocess,os,json,hashlib
w=Path('work').resolve();r=w/'turn1064_recovery';c=Path('/Volumes/One Touch/SFT v4 Full model LEAN');tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';out=Path('/Volumes/One Touch/SFT native runtime/sector2109_direct_native');stage=Path('/Volumes/One Touch/SFT native runtime/sector2109_dependency_precompile');stage.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r}:{c}/.lake/build/lib/lean',LEAN_NUM_THREADS='1');H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
mods=['NuclearBindingScoresBatch15', 'NuclearBindingScoresBatch14', 'NuclearBindingScoresBatch13', 'NuclearBindingScoresBatch12', 'NuclearBindingScoresBatch11', 'NuclearBindingScoresBatch10', 'NuclearBindingScoresBatch09', 'NuclearBindingScoresBatch08', 'NuclearBindingScoresBatch07', 'NuclearBindingScoresBatch06']
def build(m):
 rel=f'SFT/Physics/{m}.lean';src=r/rel
 if not src.exists():src=c/rel
 module='SFT.Physics.'+m;target=out/(module+'.c');stamp=out/(module+'.c.source.json');digest=H(src)
 if target.exists() and stamp.exists() and json.loads(stamp.read_text())==dict(source=digest,generated=H(target)):return dict(module=module,status='already_available')
 gen=stage/(module+'.c');log=stage/(module+'.log')
 with log.open('w')as f:p=subprocess.run(['python3',str(w/'run_lean_guarded.py'),str(tc/'bin/lean'),'-j1','-M8192','-R',str(src.resolve().parents[2]),'-c',str(gen),str(src.resolve())],env=env,stdout=f,stderr=subprocess.STDOUT)
 if p.returncode:raise RuntimeError(str(log))
 assert H(src)==digest
 running=subprocess.check_output(['ps','-axo','command'],text=True)
 if str(target) in running or target.exists():return dict(module=module,status='retained_separately_main_builder_owns_target',source=digest,generated=H(gen),file=str(gen))
 tmp=target.with_suffix('.precompiled');tmp.write_bytes(gen.read_bytes());tmp.replace(target)
 st=stamp.with_suffix('.tmp');st.write_text(json.dumps(dict(source=digest,generated=H(target))));st.replace(stamp)
 return dict(module=module,status='published_hash_bound_C',source=digest,generated=H(target),file=str(target))
rows=[]
with concurrent.futures.ThreadPoolExecutor(max_workers=10)as pool:
 for row in pool.map(build,mods):rows.append(row);print(row['module'],row['status'],flush=True)
(w/'sector2109_dependency_precompile_scores_front.json').write_text(json.dumps(dict(status='PASS',workers=10,rows=rows),indent=2)+'\n')
