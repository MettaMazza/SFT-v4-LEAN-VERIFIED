"""Shared fresh-build/audit helpers. No SFT Python source is executed."""
from pathlib import Path
import os,re,json,shutil,subprocess,tempfile
PROJECT=Path(__file__).resolve().parents[1]
LAKE=shutil.which('lake') or str(Path.home()/'.elan/bin/lake')
OUTPUT=PROJECT/'verification/current'
OUTPUT.mkdir(exist_ok=True)
def run(*args):
 try:
  return subprocess.check_output([LAKE,*args],cwd=PROJECT,text=True,stderr=subprocess.STDOUT)
 except subprocess.CalledProcessError as e:
  (OUTPUT/'FAILURE.log').write_text(e.output)
  raise RuntimeError(e.output) from e
def source():
 info=json.loads((PROJECT/'reference/SOURCE.json').read_text())
 path=Path(os.environ.get('SFT_V3_SOURCE',info['local_source'])).resolve()
 assert subprocess.check_output(['git','-C',str(path),'rev-parse','HEAD'],text=True).strip()==info['commit'],'V3 commit differs'
 return info,path
def validate_environment_report(rows, modules):
 """Fail closed on source declarations; retain labelled compiler auxiliaries in the inventory."""
 assert rows, 'Empty elaborated declaration audit'
 names=[r['name'] for r in rows]
 assert len(names)==len(set(names)), 'Duplicate audit declaration'
 assert all(r['module'] in modules for r in rows), 'Unexpected defining module'
 audited=[r for r in rows if not r['generated_auxiliary']]
 bad=[r for r in audited if r['axioms'] or r['unsafe'] or r['partial'] or r['kind']=='axiom']
 assert not bad, 'Untrusted declarations: '+json.dumps(bad)
 return {'definitions_and_theorems':sum(r['kind'] in ('definition','theorem','opaque') for r in audited),
         'native_theorems':sum(r['kind']=='theorem' for r in audited),
         'all_constants':len(rows),'audited_constants':len(audited),
         'generated_auxiliaries_in_inventory':len(rows)-len(audited),'axiom_dependencies':0}

def compile_support(relative):
 source=PROJECT/(relative+'.lean')
 target=PROJECT/'.lake/build/lib/lean'/(relative+'.olean')
 target.parent.mkdir(parents=True,exist_ok=True)
 run('env','lean','-o',str(target),str(source))

def environment_audit(modules):
 # Import the checked modules themselves: discovery uses module ownership, not namespaces.
 compile_support('verification/EnvironmentAudit')
 target=OUTPUT/'ELABORATED_DECLARATIONS.json'
 audit_source='import verification.EnvironmentAudit\n'+'\n'.join('import '+m for m in modules)+'\n'
 audit_source+='run_cmd do\n let report ← auditModuleDeclarations #['+','.join('`'+m for m in modules)+']\n'
 audit_source+=' IO.FS.writeFile '+json.dumps(str(target))+' report.compress\n'
 (OUTPUT/'AllDeclarationsAudit.lean').write_text(audit_source)
 audit=run('env','lean',str(OUTPUT/'AllDeclarationsAudit.lean'))
 (OUTPUT/'ALL_DECLARATIONS_AUDIT.log').write_text(audit)
 rows=json.loads(target.read_text())
 return rows,validate_environment_report(rows,set(modules))

def fresh_audit():
 build=run('build');(OUTPUT/'BUILD.log').write_text(build)
 info,src=source()
 correspondence=json.loads((PROJECT/'reference/CORRESPONDENCE.json').read_text())
 mapped={}
 for group in ['modules','host_modules','engine_modules','evidence_modules']:
  for m in correspondence.get(group,[]):
   module=m.get('module',m.get('lean_module'))
   assert module, 'Correspondence row has no module'
   mapped[module]=m
 import hashlib
 for module,m in mapped.items():
  if m.get('source_path'):
   original=subprocess.check_output(['git','-C',str(src),'show',info['commit']+':'+m['source_path']])
   if m.get('source_sha256'):
    assert hashlib.sha256(original).hexdigest()==m['source_sha256'],m['source_path']
  assert hashlib.sha256((PROJECT/module).read_bytes()).hexdigest()==m['lean_source_sha256'],module
  for extra in m.get('related_sources',[]):
   blob=subprocess.check_output(['git','-C',str(src),'show',info['commit']+':'+extra['path']])
   assert hashlib.sha256(blob).hexdigest()==extra['sha256'],extra['path']
 files={str(f.relative_to(PROJECT)) for f in (PROJECT/'SFT').rglob('*.lean') if not f.name.startswith('._')}
 assert files==set(mapped), 'Source/correspondence mismatch: '+str(sorted(files ^ set(mapped)))
 # Retain the original source policy guard; it is not declaration discovery.
 for f in files:
  assert not re.search(r'^\s*(axiom\s|sorry\b|admit\b|unsafe\s|partial\s)',(PROJECT/f).read_text(),re.M),f
 modules=sorted(f[:-5].replace('/','.') for f in files)
 rows,result=environment_audit(modules)
 # Retain explicit correspondence-name checks, but resolve against actual declarations.
 # The environment sweep additionally checks declarations not listed in older manifests.
 for module,m in mapped.items():
  mod=module[:-5].replace('/','.')
  names={r['name'] for r in rows if r['module']==mod}
  for declared in m.get('implemented',{}):
   assert any(n==declared or n.endswith('.'+declared) for n in names), module+': '+declared+' absent from environment'
 return result
