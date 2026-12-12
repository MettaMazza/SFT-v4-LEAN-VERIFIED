"""Index retained earlier observations and proof evidence without executing any proof."""
from pathlib import Path
import json,collections
root=Path(__file__).resolve().parent.parent
r=root/'milestone2250/review'
early=root/'milestone1500/earlier'
def read(p):return json.loads(p.read_text())
def save(p,x):
 t=p.with_suffix('.pending');t.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n');t.replace(p)
links=read(root/'historical-fidelity/assembly/earlier-links.json')['entries']
coverage={c['claim_id']:c for c in read(root/'COVERAGE.json')['claims']}
order=read(r/'translation-order.json')['entries']
observations={}
for version,name,key,hashkey in [('V1','v1_theorem_manifest_observation_census','rows','source_row_sha256'),('V2','v2_407_step_observation_census','steps','source_block_sha256')]:
 p=early/'audits'/(name+'.json');data=read(p)
 for i,row in enumerate(data[key]):
  ident=version+' '+str(row.get('v1_claim_id',row.get('step')))
  if ident not in links or links[ident]['source_hash']!=row[hashkey]:
   matches=[k for k,v in links.items() if k.startswith(version+' ') and v['source_hash']==row[hashkey]]
   assert len(matches)==1,(ident,matches)
   ident=matches[0]
  assert ident not in observations
  observations[ident]=dict(census=str(p.relative_to(root)),row_index=i,source_identity=data['source_sha256'],record=row,branch_links=links[ident]['branch_links'])
assert set(observations)==set(links)
atoms=[]
for name,key,field,target in [('census/information_science_prior_obligations','source_entries','atomic_obligations','v3_claim_ids'),('census/mathematics_prior_obligations','source_entries','atomic_obligations','v3_claim_ids')]:
 p=early/(name+'.json')
 for i,row in enumerate(read(p)[key]):
  for j,atom in enumerate(row[field]):
   ident=row['source'].upper()+' '+str(row['source_entry'])
   if ident not in links or links[ident]['source_hash']!=row['source_hash']:
    matches=[k for k,v in links.items() if v['source_hash']==row['source_hash']]
    assert len(matches)==1,(ident,matches)
    ident=matches[0]
   atoms.append(dict(source=ident,ledger=str(p.relative_to(root)),row_index=i,atom_index=j,targets=atom[target],original_disposition=atom))
targets=set(t for a in atoms for t in a['targets'])
per=[]
for e in order:
 doc=read(r/f"{e['position']}-lineage.json")
 ancestors=set(doc['dependency_parent'])
 direct=[i for i,a in enumerate(atoms) if e['claim'] in a['targets']]
 inherited=[i for i,a in enumerate(atoms) if ancestors.intersection(a['targets'])]
 for link in doc['links']:targets.update(link['targets'])
 per.append(dict(position=e['position'],claim=e['claim'],direct_atom_indices=direct,inherited_atom_indices=inherited,lineage=f"{e['position']}-lineage.json"))
evidence={}
for k in sorted(targets):
 c=coverage[k]
 evidence[k]={a:c.get(a) for a in ['statement','receipt_hash','receipt_path','lean_status','lean_modules','verified_scope','remaining','completion_evidence','correspondence']}
summary=dict(observations=len(observations),branch_atoms=len(atoms),mapped_claims=len(evidence),direct_positions=sum(bool(x['direct_atom_indices']) for x in per),inherited_positions=sum(bool(x['inherited_atom_indices']) for x in per),recorded_statuses=dict(collections.Counter(str(c['lean_status']) for c in evidence.values())))
save(r/'earlier-evidence.json',dict(scope='Retained V1 and V2 census rows, original branch dispositions, mapped V3 claims and recorded V4 evidence. Indices start at zero. An inherited mapping establishes dependency only. No independent equivalence or new admission follows from the index.',summary=summary,observations=observations,branch_atoms=atoms,claims=evidence,positions=per))
print(summary)
