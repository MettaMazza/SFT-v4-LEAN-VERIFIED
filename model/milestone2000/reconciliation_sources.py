from pathlib import Path
import ast,json,subprocess,sys
d=Path('milestone2000');out=Path('SFT/MathematicsTranslation');pin=Path('milestone1500/pinned')
def cons(v):
 if isinstance(v,bool):return '.boolean '+str(v).lower()
 if isinstance(v,int):return '.integer '+str(v)
 if isinstance(v,str):return '.text '+json.dumps(v,ensure_ascii=False)
 if isinstance(v,list):return '(.array ['+', '.join(cons(x) for x in v)+'])'
 if isinstance(v,dict):return '(.object ['+', '.join('('+json.dumps(k)+','+cons(x)+')' for k,x in v.items())+'])'
 if v is None:return '.null'
 raise TypeError(v)
for start,short,fam,checker in [(1969,'valid','Validation','countWitness'),(1981,'hand','MathHandoff','handWitness')]:
 x=json.loads((d/'review'/f'{start}-source.json').read_text());base=x['base']
 ext=ast.parse((pin/f'sft/mathematics/{base}_external_v1.py').read_text())
 c={t.targets[0].id:t.value.value for t in ext.body if isinstance(t,ast.Assign) and isinstance(t.value,ast.Constant)}
 # Use the same three-field definition and generated statement as the source.
 code=(d/'family_sources.py').read_text().replace('for p in [spec,execution,lineage]:', '''data=spec.read_text().replace('for i,(n,(cid,title,rel,statement))', 'for i,(n,(cid,title,rel))')
stmt=next(n.value for n in make.body if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='statement')
assert isinstance(stmt,ast.JoinedStr) and ast.unparse(stmt.values[0].value)=='title'
data=data.replace(' pos=', ' statement=title+'+repr(stmt.values[1].value)+'\\n pos=')
spec.write_text(data)
for p in [spec,execution,lineage]:''')
 path=d/'make_reconciliation.py';path.write_text(code)
 subprocess.run([sys.executable,str(path),str(start),fam],check=True)
 vector=json.loads((pin/c['VECTOR']).read_text());check='ReconciliationWitness.'+checker
 obs='import SFT.MathematicsTranslation.ReconciliationWitness\nnamespace SFT.MathematicsTranslation.'+fam+'\nopen SFT.Host.Canonical\n'
 if short=='valid':
  obs+='def counts := [55,26,30,28,42,22,16,28,28,22,8,305]\ndef observation : Nat → Bool\n'
  for i,v in enumerate(['27+18+10','12+14','14+16','12+16','14+12+16','12+10','16','16+12','16+12','12+10'],1):obs+=f' | {i} => counts[{i-1}]! == {v}\n'
  obs+=' | 11 => counts[10]! == 8 && counts[11]! == 305\n | 12 => (counts.take 11).sum == counts[11]!\n | _ => false\n'
 else:obs+='def observation : Nat → Bool\n | 1 | 2 | 3 | 4 | 5 => true\n | 6 => 317+6 == 323\n | _ => false\n'
 obs+='def vectorFields : Value := '+cons({k:v for k,v in vector.items() if k=='boundary_record_count'})+'\n'
 obs+='def observationRow : Nat → Value\n'
 for i,r in enumerate(vector['records'],1):obs+=f' | {i} => '+cons(r['exact_observation'])+'\n'
 obs+=' | _ => .null\ndef independentWitness (i : Nat) := ('+check+' i vectorFields (observationRow i)).toOption == some true\nend SFT.MathematicsTranslation.'+fam+'\n'
 (out/(fam+'Observations.lean')).write_text(obs)
 p=out/(fam+'External.lean');s=p.read_text().replace('== vectorHash do throw','== vectorHash &&\n     fileHash (← fileBytes files '+json.dumps(c['RECONCILIATION'])+') == '+json.dumps(c['RECONCILIATION_HASH'])+' do throw')
 if short=='valid':s=s.replace('  let measurements :=','  let boundaryCount ← field vector "boundary_record_count"\n  let measurements :=').replace('" records; all rows preserved"','" records and " ++ scalarText boundaryCount ++ " boundary rows; all preserved"')
 p.write_text(s)
 p=out/(fam+'Independent.lean');s=p.read_text().replace('(sealedDoc : Value) :','(sealedDoc : Value) (readWitness : Nat → Except String Bool) :').replace('let w := witness i','let w ← readWitness i');p.write_text(s)
 p=out/(fam+'Execution.lean');s=p.read_text().replace('import SFT.MathematicsTranslation.SourceAssembly','import SFT.MathematicsTranslation.ExtendedAssembly').replace('← SourceAssembly.assemble decode b','← ExtendedAssembly.assemble decode "sft/mathematics/generated_law.py" ['+json.dumps(c['RECONCILIATION'])+'] b').replace('reconstruct s.claimId sealedDoc','reconstruct s.claimId sealedDoc (fun i =>\n      ReconciliationWitness.readWitness '+check+' i decode files '+fam+'External.vectorPath '+fam+'External.vectorHash)');p.write_text(s)
 p=d/(short+'_record.py');p.write_text(p.read_text().replace("'GeneratedEvidence',","'GeneratedEvidence','ExtendedAssembly','ReconciliationWitness',"))
