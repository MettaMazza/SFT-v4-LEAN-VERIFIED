"""Trace RED-3 through V2 and the two V3 quantum computation entries."""
import ast,collections,hashlib,itertools,json,re,subprocess,sys
from fractions import Fraction as Q
from formal_sources import here,root,snap,load,L,pin
from versions import digest
import history_paths
archive=here/'measurement-history.zip'
folder='sft/quantum_computation/'
def inspect(p,b):
 tree=ast.parse(b)
 if p.endswith('catalog.py'):
  rows={n.args[0].value:ast.unparse(n) for n in ast.walk(tree) if isinstance(n,ast.Call) and ast.unparse(n.func)=='T' and n.args and isinstance(n.args[0],ast.Constant) and n.args[0].value in ('SUPERPOSITION','MEASUREMENT')}
  assert len(rows)==2 and 'no selected actual branch before observation' in rows['SUPERPOSITION']
  return rows
 result={n.name:ast.unparse(n) for n in tree.body if isinstance(n,(ast.ClassDef,ast.FunctionDef)) and n.name in ('FoldQuantumState','complete_support','observe')}
 assert len(result)==3 and 'mapping[word] == retained_label' in result['observe']
 return result
history=(pin,'2723f9fd8ed3a952847f20b71cc4a35fdb69702d',[folder+'catalog.py',folder+'operations.py'],inspect)
module='SFT/Historical/MeasurementReturn.lean'
families={352:'Superposition',355:'Measurement'}
def prefix(i):return 'verification/TURN_'+str(i)+'_'
def driver(i):return prefix(i)+families[i]+'Program.lean'
def previous():
 out={}
 for repo,paths in [('SFT-v1',['secondary_investigation/wave_function_collapse'+s for s in ['.py','_findings.md']]+['sftoe/'+s+'.py' for s in ['core','discovery','proof','gate']]),('SFT-v2',['pure/'+s for s in ['MASTER.md','correspondence.py','selfmodel.py','compare.py','quantum.py','conventional/conventional_reference.py']])]:
  meta=json.loads((here.parent/'lineage'/(repo+'-audit.json')).read_bytes())
  for p in paths:
   f=snap/repo/p;b=(root/f).read_bytes()
   oid=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
   assert oid==meta['blobs'][p]
   out[str(f)]=dict(commit=meta['commit'],blob=oid)
   if p.endswith('collapse.py'):
    t=ast.parse(b);s=ast.unparse(L.one(t,'main'))
    assert 'build_preimage_tree(Fraction(3, 4), 3)' in s and 'run_sade_verification(Fraction(3, 8))' in s
    groups=[[str(Q(*[ast.literal_eval(v) for v in c.args])) for c in n.elts] for n in ast.walk(L.one(t,'main')) if isinstance(n,ast.List) and all(isinstance(c,ast.Call) and ast.unparse(c.func)=="Fraction" for c in n.elts)]
    assert groups==[forward,onebit]
    assert all('test_multi_step_recovery(Fraction('+x.replace('/',', ')+'), '+str(n)+')' in s for x,n in histories)
    assert 'x.value <= Fraction(1, 2)' in ast.unparse(L.one(t,'test_bit_recovery_from_M'))
   if p.endswith('selfmodel.py'):assert 'state + state >= ONE' in ast.unparse(L.one(ast.parse(b),'fold_bit'))
   if p.endswith('correspondence.py'):
    s=ast.unparse(L.one(ast.parse(b),'measurement_definite_outcome_and_born_forced'))
    assert 'N = s * s' in s and 's * s == N' in s
   if p.endswith('compare.py'):assert 'walsh_uncertainty(k)' in ast.unparse(L.one(ast.parse(b),'test_uncertainty'))
 return out
forward=['3/8','1/3','1/2','7/8','1/5','1','2/3','5/16']
onebit=['3/8','7/8','1/4','3/4','1/2','1','1/3','2/3','1/5','4/5']
histories=[('3/8',5),('7/16',4),('1/7',6)]
def fraction(x):return f'{x.numerator}/{x.denominator}'
def at(x,n):return (x*2**n)%1 or Q(1)
def source(y,w):return (int(w,2)+y)/2**len(w)
def words(n):return [format(i,'0'+str(n)+'b') for i in range(2**n)]
def comparison():
 for value in forward:
  x=Q(value)
  for _ in range(3):yield f'fold {fraction(x)} {fraction(at(x,1))}'
 y=Q(3,4)
 for n in range(1,4):
  for w in words(n):
   x=source(y,w[::-1])
   yield f'tree {n} {fraction(x)} {fraction(at(x,1))}'
 for value,n in [(v,1) for v in onebit]+histories:
  x=Q(value);end=at(x,n)
  rank=x*2**n-end
  assert rank.denominator==1
  w=format(int(rank),'0'+str(n)+'b')
  assert source(end,w)==x
  yield f'history {fraction(x)} {w} {fraction(end)}'
 for n in range(1,9):
  seen=set()
  for j in range(1,2**n+1):
   # Strict words index right endpoints from zero. The inclusive reading
   # changes the final zero of that word to one, if such a zero exists.
   strict=words(n)[j-1]
   i=strict.rfind('0')
   inc=strict if i<0 else strict[:i]+'1'+strict[i+1:]
   seen.add(inc)
   yield f'dyadic {n} {j} {strict} {inc}'
  assert seen=={w for w in words(n) if w.endswith('1')}
 for n in range(1,7):
  for w in words(n):
   x=source(y,w);assert at(x,n)==y
   yield f'branch {w} {fraction(x)}'
  for mode in range(3):
   groups={}
   for w in words(n):groups.setdefault([w,w[0],'all'][mode],[]).append(w)
   for label,ws in groups.items():yield f'chosen {n} {mode} {label} {",".join(ws)} {2**n}'
def walsh():
 # Character orthogonality on four bits. A coefficient vanishes exactly
 # when half the occupied positions have odd dot product with the row.
 negative=[sum(1<<j for j in range(16) if bin(i&j).count("1")%2) for i in range(16)]
 for mask in range(1,65536):
  a=bin(mask).count("1")
  b=sum(2*bin(mask&r).count("1")!=a for r in negative)
  assert a*b>=16
  yield mask,a,b
def distribution():
 counts=collections.Counter((a,b) for _,a,b in walsh())
 assert sum(counts.values())==65535 and {x for x in counts if x[0]*x[1]==16}=={(1,16),(2,8),(4,4),(8,2),(16,1)}
 return [dict(position=a,frequency=b,vectors=n) for (a,b),n in sorted(counts.items())]
def saved(i):
 p=prefix(i)
 names=[s.split()[-1] for s in (root/(p+'AllDeclarationsAudit.lean')).read_text().splitlines() if s.startswith('#print axioms ')]
 lines=(root/(p+'ALL_DECLARATIONS_AUDIT.log')).read_text().splitlines()
 assert lines==["'"+n+"' does not depend on any axioms" for n in names]
 parity=load(p+'PARITY_REPORT.json')
 assert parity['definitions_and_theorems']==len(names) and parity['axiom_dependencies']==0 and parity['status']=='PASS'
 return [n for n in names if n.startswith(tuple('SFT.QuantumComputation.'+x for x in ['ReversibleModel','ReversibleObservation',families[i]]))]
def fresh():
 return [ns+'.'+n for ns,body in re.findall(r'namespace (Historical\w+)\n(.*?)\nend \1',(root/module).read_text(),re.S) for n in re.findall(r'^theorem (\w+)',body,re.M)]
def queries():
 names=fresh()+sorted(set(saved(352)+saved(355)))
 return 'import SFT.Historical.MeasurementReturn\nimport SFT.QuantumComputation.SuperpositionEvidence\nimport SFT.QuantumComputation.MeasurementEvidence\n'+''.join('#print axioms '+n+'\n' for n in names)
def binding(i,raw):
 p=prefix(i);doc=load(p+'QUANTUM_COMPLETION.json');report=load(p+'PROGRAM_REPORT.json')
 k='SFT-QUANTUM-'+families[i].upper()+'-001';base='claims/'+k+'/'
 assert doc['claim_id']==k and doc['status']=='complete' and doc['source_commit']==report['source_commit']==pin
 assert report['status']=='PASS' and all(report[f] for f in ['all_census_trace_hashes_match','all_decision_proof_hashes_match','closure_and_controls_match','registration_fields_match','unknown_identifier_rejected'])
 files={}
 def read(path):
  b=raw(path);files[path]=digest(b);return b
 def obj(path):return json.loads(read(path))
 cert=obj(base+'certificate.json');receipt=obj(cert['engine_receipt_path'])
 assert receipt['model_admitted'] and receipt['claim_id']==k
 assert L.identity({a:b for a,b in receipt.items() if a!='receipt_hash'})==receipt['receipt_hash']==cert['engine_receipt_hash']
 w=cert.get('execution_file') or base+'execution.py'
 fn=L.one(ast.parse(read(w)),'build_execution')
 [seq]=[n.value for n in ast.walk(fn) if isinstance(n,ast.Assign) and ast.unparse(n.targets[0])=='source_files']
 paths=[]
 for v in seq.elts:
  assert isinstance(v.op,ast.Div) and ast.unparse(v.left)=='root'
  paths.append(ast.literal_eval(v.right))
 assert {w,*history[2]}<=set(paths)
 manifest=L.identity([dict(path=a,content_hash=digest(read(a))) for a in sorted(paths)])
 assert manifest==cert['source_manifest_hash']==report['source_manifest_hash']
 read(base+'independent_validator.py')
 output=load(p+'PROGRAM_OUTPUT.json')
 assert output.pop('unknown_id')=='StopIteration'
 reg=output['registration']
 assert reg['claim_id']==k and reg['source_hash']==manifest and reg['evidence_mode']=='formal'
 static=obj(base+'registration.json')['statement']
 for suffix,fields in [('candidate_census',output['census']),('elimination_receipt',{a:output[a] for a in ['decisions','closure']}),('controls',dict(controls=output['controls']))]:
  assert L.identity(dict(claim_id=k,**fields))==L.identity(obj(base+suffix+'.json'))
 ids=[x['candidate_id'] for x in output['census']['candidates']]
 assert len(set(ids))==len(ids)==256==report['candidate_lookup_decisions'] and ids==[x['candidate_id'] for x in output['decisions']]
 [winner]=[x['candidate_id'] for x in output['decisions'] if x['survives']]
 assert len(output['controls'])==4 and all(x['passed'] for x in output['controls'])
 payload=dict(engine_id=receipt['engine_id'],**output)
 seal=L.identity(payload)
 assert seal==cert['derivation_seal_hash']==receipt['derivation_seal_hash']
 for field in ['decisions','controls']:
  assert L.identity(dict(payload,**{field:output[field][1:]}))!=seal
 local=[driver(i),*[p+f for f in ['QUANTUM_COMPLETION.json','PARITY_REPORT.json','AllDeclarationsAudit.lean','ALL_DECLARATIONS_AUDIT.log','PROGRAM_REPORT.json','PROGRAM_OUTPUT.json']]]
 for m in ['ReversibleModel','ReversibleObservation',families[i],*[families[i]+s for s in ['Controls','Grammar','Evidence']]]:local.append('SFT/QuantumComputation/'+m+'.lean')
 return dict(claim=k,wrapper=w,manifest=manifest,seal=seal,winner=winner,statement=reg['statement'],static=static,result=cert['exact_result'],files=files,local={a:digest((root/a).read_bytes()) for a in local},saved=len(saved(i)))
def build(raw):
 hist=history_paths.verify(archive,*history)
 for versions in hist['versions'].values():assert all(v['content']==versions[0]['content'] for v in versions)
 lines=list(comparison())
 assert '3/8 hypothesis(3/8)' in (here.parent/'derivations.log').read_text().splitlines()
 return dict(previous=previous(),history=hist,entries=[binding(i,raw) for i in families],walsh=distribution(),reference=lines,
  saved_distinct=len(set(saved(352)+saved(355))),pending=fresh())
def verify(raw):
 assert build(raw)==L.read('measurement-evidence.json')
 assert queries()==(here/'MeasurementAudit.lean').read_text()
 print('RED-3 source cases, two V3 seals, 512 decisions, eight controls and both historical query logs checked. Fresh Lean pending.')
def evidence():
 for p in ['measurement_sources.py','history_paths.py','measurement-evidence.json']:yield here/p
 yield archive
 for p in ['ast_events.py','encoded_events.py','derivations.log']:yield here.parent/p
 x=L.read('measurement-evidence.json')
 for p in x['previous']:yield root/p
 for entry in x['entries']:
  for p in entry['local']:yield root/p
def replay(lean,tmp):
 names=[s.split()[-1] for s in queries().splitlines() if s.startswith('#print axioms ')]
 assert lean(here/'MeasurementAudit.lean').decode().splitlines()==["'"+n+"' does not depend on any axioms" for n in names]
 assert lean('--run',here/'MeasurementReplay.lean').decode().splitlines()==list(comparison())
 lines=lean('--run',here/'WalshReplay.lean').decode().splitlines()
 assert len(lines)==65535
 for line,expected in zip(lines,walsh()):assert tuple(map(int,line.split()))==expected
 for i,x in zip(families,L.read('measurement-evidence.json')['entries']):
  actual=json.loads(lean('--run',root/driver(i),x['manifest']))
  assert L.identity(actual)==L.identity(load(prefix(i)+'PROGRAM_OUTPUT.json'))
 # Replay the saved search collection including the requested 3/8 proof.
 # Only the Lean decoder evaluates the regenerated syntax.
 h=here.parent;source=tmp/'generated.py'
 assert lean('--run',h/'DerivationProgram.lean',source)==(h/'derivations.log').read_bytes()
 functions=ast.parse(source.read_bytes()).body
 assert len(functions)==43
 for script,driver_name,args in [('ast_events.py','GateProgram.lean',['generated.py','true']),('encoded_events.py','ReadGenerated.lean',[])]:
  path=tmp/(script+'.txt')
  path.write_bytes(subprocess.check_output([sys.executable,'-B',h/script,source]))
  lean('--run',h/driver_name,path,*args)
 print('Matched RED-3 and the generated search collection, all dyadic and branch cases, 65535 Walsh vectors and both later programs.')
