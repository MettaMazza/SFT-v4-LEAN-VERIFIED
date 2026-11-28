from pathlib import Path
import subprocess,os,json,ast,re,time,signal
r=Path('work/turn1064_recovery').resolve();out=Path('work/usde_cli1640').resolve();out.mkdir(exist_ok=True)
script=r/'applications/discovery/run_usde.sh';env=dict(os.environ,SFT_USDE_OUTPUT=str(out/'reports'))
cases=[('help',[],0),('help_precedence',['--help','--max-denom','bad'],0),('bad_limit',['--sweep','--max-denom'],1),('unknown',['--unknown'],0),('sweep',['--sweep','--max-denom','10'],0),('closed',['--closed','--max-denom','10'],0),('prove',['--prove','--max-denom','10'],0),('align',['--align','--max-denom','10'],0),('generative',['--discovery-sweep','--max-denom','3'],0),('null',['--null-baseline','--max-denom','3'],0),('report',['--report','--max-denom','10'],0),('negative_report',['--report','--max-denom','-3'],0),('missing_ollama',['--ollama'],1),('verify',['--verify-corpus'],0)]
records=[]
for name,args,code in cases:
 start=time.monotonic()
 result=subprocess.run([str(script)]+args,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
 (out/(name+'.stdout')).write_bytes(result.stdout);(out/(name+'.stderr')).write_bytes(result.stderr)
 assert result.returncode==code,(name,result.returncode,result.stdout[-600:],result.stderr[-600:])
 records.append(dict(case=name,exit=code,elapsed=round(time.monotonic()-start,3)));print('PASS',name,flush=True)
 if name=='report':(out/'report_positive.md').write_bytes((out/'reports/discovery_atlas.md').read_bytes())
src=(r/'reference/applications/discovery-SFT-v2/run_usde.py').read_text();tree=ast.parse(src);fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name=='print_help');helptext=ast.literal_eval(fn.body[0].value.args[0])+'\n'
assert (out/'help.stdout').read_text()==helptext
assert (out/'help_precedence.stdout').read_text()==helptext
assert (out/'bad_limit.stdout').read_text()=='Error: --max-denom requires an integer argument.\n'
assert (out/'unknown.stdout').read_text()==''
assert 'Sweep Limit Depth N: -3\n' in (out/'reports/discovery_atlas.md').read_text()
assert 'Found 11 alignments:\n' in (out/'align.stdout').read_text()
rows=json.loads(Path('work/usde_physics1640.json').read_text())
expected='Running eigenvalue solver and cross-referencing against live PDG databases...\nFound 11 alignments:\n'+''.join(f"  Sector m={m['sector']} -> Match: {m['name']} (calculated: {m['calculated']:.6f}, measured: {m['measured']:.6f}, dev: {m['deviation_pct']:.4f}%)\n"for m in rows)
assert (out/'align.stdout').read_text()==expected
for path in [Path('work/usde_physics1640.json'),Path('work/usde_sweep1640.json'),out/'reports/usde_discoveries_sweep.json']:
 text=path.read_text();assert json.dumps(json.loads(text),indent=2)==text,path
# Only our native child process group is signalled, after its first recorded step.
daemon=out/'daemon';daemon.mkdir(exist_ok=True);de=dict(env,SFT_USDE_OUTPUT=str(daemon))
with (out/'daemon.stdout').open('wb')as stdout,(out/'daemon.stderr').open('wb')as stderr:
 process=subprocess.Popen([str(script),'--daemon'],env=de,stdout=stdout,stderr=stderr,start_new_session=True)
 try:
  deadline=time.monotonic()+15
  while not (daemon/'usde_discoveries.json').exists():
   assert process.poll()is None,'daemon exited before first native step'
   assert time.monotonic()<deadline,'daemon first step timeout'
   time.sleep(.1)
  os.killpg(process.pid,signal.SIGINT)
  assert process.wait(timeout=10)==0
 finally:
  if process.poll()is None:os.killpg(process.pid,signal.SIGTERM);process.wait(timeout=5)
assert 'USDE Daemon stopped by user.' in (out/'daemon.stdout').read_text()
records.append(dict(case='daemon_interrupt_after_first_native_step',exit=0))
Path('work/usde_cli_verification1640.json').write_text(json.dumps(dict(status='PASS',cases=records,help_source_literal_equal=True,alignment_console_source_format_equal=True,json_source_indent_equal=True,live_llm_requests=0,original_programs_executed=False),indent=2)+'\n');print('PASS complete CLI batch and controlled native daemon interrupt',flush=True)
