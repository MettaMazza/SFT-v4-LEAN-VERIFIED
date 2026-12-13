"""Check both Grand Lock versions against the retained records without invoking Lean."""
import json,re
import pending as p
r=p.root
d=p.here
old=d/'grand-original'
v=r/'verification'
later=v/'TURN1755_REVIEW_HARDENING'
pairs=[(v/('TURN_1132_GRAND_LOCK'+tag+'_COMPLETION.json'),v/('TURN_1132_grandlock'+suffix+'1132_entry_audit.log')) for tag,suffix in [('',''),('_OBSERVATION','observation')]]
reg=v/'ReviewRegression.lean'
fixture=v/'fixtures/GrandLockOriginalVector.lean'
logs=[b for a,b in pairs]+[later/'REVIEW_REGRESSION.log',later/'GRAND_LOCK_FULL_CERTIFICATE.log']
def evidence():
 return [d/'GrandControls.txt',*old.glob('*'),reg,fixture,*logs,*(a for a,b in pairs),later/'REVIEW_HARDENING.json',later/'ELABORATED_DECLARATIONS.json']
def reports(f):
 return re.findall(r"(?m)^'([^']+)' does not depend on any axioms$",f.read_text())
def changes():
 # Require exact patch context in both directions, including unchanged lines.
 out={}
 for section in (old/'review.diff').read_text().split('--- a/')[1:]:
  path,header,body=section.split('\n',2)
  p.check(header=='+++ b/'+path,path)
  orig=old/(r/path).name
  lines=orig.read_text().splitlines(True);new=[];i=0
  chunks=re.split(r'(?m)^@@ -(\d+),(\d+) \+(\d+),(\d+) @@[^\n]*\n',body)
  for j in range(1,len(chunks),5):
   a,b,c,e=map(int,chunks[j:j+4]);h=chunks[j+4].splitlines(True)
   before=[x[1:] for x in h if x.startswith((' ','-'))]
   after=[x[1:] for x in h if x.startswith((' ','+'))]
   new.extend(lines[i:a-1])
   p.check(len(before)==b and len(after)==e and len(new)==c-1 and lines[a-1:a-1+b]==before,path)
   new.extend(after);i=a-1+b
  p.check(''.join(new+lines[i:])==(r/path).read_text(),path)
  out[path]=dict(reconstructed=p.digest(orig),current=p.digest(r/path))
 return out
def build():
 changed=changes();modules=[];names=[];records=[]
 for (a,b),count in zip(pairs,[277,214]):
  doc=json.loads(a.read_bytes());ns=doc['audited_declarations']
  p.check(len(ns)==count and sorted(ns)==sorted(reports(b)) and doc['axiom_dependencies']==[],str(b))
  paths=doc['lean_source_sha256'];diff=[]
  for path,sha in paths.items():
   if path in changed:diff.append(path)
   p.check(sha==(changed[path]['reconstructed'] if path in changed else p.digest(r/path)),path)
   modules.append(path)
  names.extend(ns);records.append(dict(completion=p.rel(a),log=p.rel(b),names=len(ns),files=len(paths),changed=diff))
 p.check([len(x['changed']) for x in records]==[4,0],'Unexpected source history')
 p.check(fixture.read_text()==(old/'GrandLockVector.lean').read_text().replace('GrandLockVector','ReviewOriginalVector'),'Fixture drift')
 extra=['SFT.Physics.GrandLockVector.generatorProbeVector']+['SFT.Physics.GrandLockProbe.'+x for x in ['sourceProbeWithHeld','heldValuesEqual','heldProbe']]
 imports=['import '+x[:-5].replace('/','.') for x in sorted(set(modules))]
 # Inline the namespace-renamed original so the portable runner needs only SFT imports.
 source=[x for x in fixture.read_text().splitlines() if not x.startswith(('import ','#print '))]
 regression=[x for x in reg.read_text().splitlines() if not x.startswith('import ')]
 p.check([x.split()[-1] for x in regression if x.startswith('#print axioms')]==reports(logs[2]),'Regression coverage')
 p.check(reports(logs[3])==['SFT.Physics.GrandLockCertificateProof.originalComplete'],'Certificate evidence')
 query='\n'.join(imports+source+regression+[(d/'GrandControls.txt').read_text()]+['#print axioms '+n for n in dict.fromkeys(names+extra)])+'\n'
 meta=dict(commit='71ef3df301261459a48cdf74417cf3329e793acf',records=records,changes=changed,
  scope='The four physics originals match the completion hashes. Canonical was reconstructed from the patch. Historical reports do not certify revised imports.',
  evidence={p.rel(f):p.digest(f) for f in sorted(evidence())})
 return {d/'GrandAudit.lean':query,d/'grand-history.json':json.dumps(meta,indent=2)+'\n'}
def verify_original(raw):
 import ast
 tree=ast.parse(raw('sft/physics/grand_lock_terminal_law_v1.py'))
 fixed=ast.parse('{"binary_fibre": Fraction(1,2), "space_rank": 3, "boundary_rank": 2}',mode='eval').body
 [assignment]=[n for n in ast.walk(tree) if isinstance(n,ast.Assign) and n.lineno==247]
 p.check(ast.unparse(assignment.targets[0])=='held' and ast.dump(assignment.value)==ast.dump(fixed),'V3 held assignment changed')
 [value]=[val for node in ast.walk(tree) if isinstance(node,ast.Dict) for key,val in zip(node.keys,node.values) if isinstance(key,ast.Constant) and key.value=='generator_independent_values_hold' and val.lineno==259]
 p.check(isinstance(value,ast.Compare) and ast.unparse(value.left)=='held' and len(value.ops)==1 and isinstance(value.ops[0],ast.Eq) and ast.dump(value.comparators[0])==ast.dump(fixed),'V3 held comparator changed')
def verify():
 for f,s in build().items():p.check(f.read_text()==s,'Grand Lock evidence differs '+str(f))
if __name__=='__main__':verify()
