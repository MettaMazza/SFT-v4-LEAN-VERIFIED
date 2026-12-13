"""Render each new mathematical derivation in the cumulative manuscript's existing format."""
import ast,json,re
from functools import lru_cache
from pathlib import Path
d=Path('milestone2250');pin=Path('milestone1500/pinned')
def read(p):return json.loads(p.read_bytes())
@lru_cache(None)
def equations():
 out={};key=None
 for line in (d/'manuscript_equations.txt').read_text().splitlines():
  if re.fullmatch(r'\[\w+\]',line):key=line[1:-1];out[key]=[]
  elif line:out[key].append(line)

 return out
notes={
 2247:'The Lean worklist enumerates rewrites until its pending list is empty. For the registered exchange rule, a kernel-checked trace returns both the terminal and visited sets. The preservation theorem identifies these sets with the unrestricted worklist result.',
 2248:'The contraction rule has overlapping first reductions. The complete worklist returns a single terminal word. Lean also identifies the terminal and visited sets with those of the unrestricted search.',

 2035:'For this and the following entries the candidate identities have a common structural proof. Appending the separator to each coordinate name yields two tokens whose prefixes differ before the shorter token ends. Equal joined identifiers therefore select the same first coordinate. Left cancellation and induction fix all subsequent coordinates. The compiled entry checks this separation on its own dimensions and checks the single survivor against its own source specification.', 
 2012:'The primary predicate compares the canonical digest of the same custody record on both sides. The independent validator serializes its separately constructed package, parses the serialized text, and compares the two canonical digests.',
}
@lru_cache(None)
def law_source(path):
 tree=ast.parse((pin/path).read_text())
 vals={n.targets[0].id:n.value for n in tree.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
 obs={k.value:v for k,v in zip(vals['OBS'].keys,vals['OBS'].values)}
 for n in tree.body:
  if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Subscript) and getattr(n.targets[0].value,"id",None)=="OBS":obs[n.targets[0].slice.value]=n.value
 return obs
def section(i,mods):
 src=read(d/'review'/f'{i}-source.json');cid=src['id'];base=src['base'];family=base.split('_')[0];number=int(cid[-3:]);sec=i+261
 cert=read(pin/src['certificate']);folder=pin/'claims'/cid;reg=read(folder/'registration.json');emp=read(folder/'empirical_validation.json')
 law=next(m['path'] for m in src['manifest'] if '_laws_v' in m['path'])
 ex=law_source(law)[cid[-3:]]
 formula=equations()[family][number-7 if family=='linear' else number-1]
 spec=Path(next(p for p in mods if re.search(r'[A-Za-z]'+cid[-3:]+r'\.lean$',p) and 'Binding' not in p))
 def textfield(k):return json.loads(re.search(r'(?m)^  '+k+r' := (".*")$',spec.read_text())[1])
 ev=ex.elts[0].value
 note=notes.get(i)
 if family=='hand':note='The independent validator reads the obligation census, reconciliation and target registry. It requires counts of 262, 256 and 6 respectively before evaluating this observation.'
 if family=='valid':note=('The independent validator checks the 244-claim reconciliation, all 18 family names and all family sizes, then sums the selected families.' if number<=10 else 'The independent validator visits every reconciled row, matches the recorded receipt hash to the certificate, and counts the controls read from each claim. The control total is 976.')
 g=reg['candidate_grammar'];parts=[f"{sec}. {reg['title']}",cid,reg['statement'],ev[0].upper()+ev[1:]+'.',r'\['+'\n'+formula+'\n'+r'\]']
 if note:parts.append(note)
 parts.extend([f'{sec}.1. Candidate grammar and controls',g['generator'],g['boundary'],cert['exact_result'],
  r'\[ |\{0,1\}^{8}|=256,\qquad |\{c:\mathrm{Admitted}(c)\}|=1. \]',
  textfield('inductionBase')+' '+textfield('inductionStep'),textfield('limitations'),
  'The independent comparison reconstructs all 256 ordered identifiers, checks the decision map, requires one survivor and four passing controls, and tests the depth-independent scope and its own observation. Its reported candidate and survivor counts are fixed fields. The Lean product and uniqueness theorems give the scope of the finite grammar proof.',
  f'{sec}.2. Retained V3 measurements and falsification condition','The sealed prediction compares labels. The source records the exact observation separately in the measurement receipt.',
  '\n'.join(emp['measurements']),cert['falsification_condition'],'Registered dependencies','\n'.join(reg['dependencies']),
  'Source correspondence',src['pin'],src['execution'],src['validator'],'\n'.join(m['path'] for m in src['manifest'] if m['path'].startswith('sft/')),
  '\n'.join(mods),str(d/'review'/f'{i}-lineage.json'),'V3 derivation seal',cert['derivation_seal_hash'] if 'derivation_seal_hash' in cert else cert['seal_hash']])
 return '\n\n'.join(parts)+'\n'

def append_entry(i,mods):
 p=Path('ZENODO_PAPER_DRAFT.txt');body=p.read_text();entry=section(i,mods)
 title=entry.split('\n',1)[0]
 if '\n'+title+'\n' in body:
  assert entry in body,(i,'existing manuscript section differs')
  return
 with p.open('a') as f:f.write('\n\n'+entry)

