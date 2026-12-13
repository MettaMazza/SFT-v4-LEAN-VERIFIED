from pathlib import Path
import ast,json,hashlib
r=Path(__file__).resolve().parents[1];ref=r/'reference/applications/discovery-SFT-v2/pure';s=(ref/'correspondence.py').read_text();nodes={n.name:n for n in ast.parse(s).body if isinstance(n,ast.FunctionDef)}
def literal(fn,var):
 n=next(x for x in nodes[fn].body if isinstance(x,ast.Assign)and any(isinstance(t,ast.Name)and t.id==var for t in x.targets));return ast.literal_eval(n.value)
domains=literal('completeness_audit_forced','domains');predictions=literal('forced_prediction_ledger_forced','predictions');tree=ast.parse((ref/'claims_physics.py').read_text());v=next(n.value for n in tree.body if isinstance(n,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='CLAIMS'for t in n.targets));kinds=[ast.literal_eval(row.elts[1])for row in v.elts]
expect={'assembly_domains1614.txt':'\n'.join(domains)+'\n','assembly_predictions1614.tsv':'\n'.join('\t'.join(p)for p in predictions)+'\n','assembly_kinds1614.txt':'\n'.join(kinds)+'\n'}
for name,expected in expect.items():assert (r/'.lake/build/applications/discovery/work'/name).read_bytes()==expected.encode(),name
result=dict(status='PASS',original_programs_executed=False,domain_fields=len(domains),prediction_fields=2*len(predictions),kind_fields=len(kinds),fields=len(domains)+2*len(predictions)+len(kinds))
(r/'.lake/build/applications/discovery/assembly_source1614.json').write_text(json.dumps(result,indent=2)+'\n');print(result)
