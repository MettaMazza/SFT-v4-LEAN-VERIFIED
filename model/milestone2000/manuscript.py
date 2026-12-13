"""Render each new mathematical derivation in the cumulative manuscript's existing format."""
import ast,json,re
from functools import lru_cache
from pathlib import Path
d=Path('milestone2000');pin=Path('milestone1500/pinned')
def read(p):return json.loads(p.read_bytes())
@lru_cache(None)
def equations():
 out={};key=None
 for line in (d/'manuscript_equations.txt').read_text().splitlines():
  if re.fullmatch(r'\[\w+\]',line):key=line[1:-1];out[key]=[]
  elif line:out[key].append(line)
 if sum(map(len,out.values()))!=250:raise ValueError('Expected 250 manuscript derivations')
 return out
notes={
 1751:'In natural coordinates the image is exactly the pairs (x,y) with y ≤ x. Subtracting y recovers the first coefficient and the second component fixes the other coefficient.',
 1763:'The primary computation counts the six permutations. The independent computation takes their set before counting. The recorded predicate concerns the cardinality of this finite action family.',
 1765:'The primary computation tests both distributive laws on the triples modulo three. The independent computation tests left distributivity.',
 1774:'The primary predicate equates the same nested tuple with itself. The independent predicate recursively flattens two distinct bracketings and checks both against the declared leaf order.',
 1775:'The primary and independent predicates test reflexivity and transitivity on the three listed words. The four quotient classes appear in the released observation.',
 1776:'The primary predicate checks reflexivity, antisymmetry and transitivity. The independent predicate checks antisymmetry.',
 1782:'The map sends 1 and 2 to 1, and 3 to 2. The two sides are compared on every pair from the two powersets.',
 1794:'The candidates retain their source order. The squared distances from (2,2) are 2, 2 and 18. Python’s minimum selects the first of the two tied candidates, (1,1). Lean preserves this tie rule in both computations.',
 1795:'The primary predicate compares both diagonal midpoints and the orientation totals. The independent predicate computes the increasing-diagonal midpoint and the same orientation inequality.',
 1803:'The empty family has the empty union and the whole carrier as its intersection. Both operations are evaluated for all eight subfamilies of the three opens.',
 1808:'The primary observation checks the six ordered pairs and the cardinality of the two quotient classes. The independent observation counts the ordered pairs.',
 1842:'The primary observation tests the fixed carrier and the sixteen distances. The independent computation checks the distances.',
 1925:'The source counts the outer components of the application and result terms. The primary predicate also tests the literal identity of A. The independent predicate compares the two lengths.',
}
@lru_cache(None)
def law_source(path):
 tree=ast.parse((pin/path).read_text())
 vals={n.targets[0].id:n.value for n in tree.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
 obs={k.value:v for k,v in zip(vals['OBS'].keys,vals['OBS'].values)}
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
 if family=='hand' and number<=5:note='The family law records True for this observation. The independent validator reads the hash-bound vector and checks the fields shown above.'
 if family=='valid' and number<=10:note='The independent validator checks the selected row’s claim count, its receipt-list length and the number of distinct receipt hashes against this expected count.'
 if family=='xint':
  assignments=ast.parse((pin/law).read_text()).body
  interfaces=ast.literal_eval(next(x.value for x in assignments if isinstance(x,ast.Assign) and getattr(x.targets[0],'id','')=='INTERFACES'))
  if number<=7:
   branch,math,downstream=interfaces[number-1];note='The '+branch+' row assigns '+', '.join(math)+' to mathematics. Its downstream fields are '+', '.join(downstream)+'. Both lists must be nonempty and disjoint.'
 if i==1757:note='The independent reconstruction counts the four ordered pairs and distinguishes its diagonal list from its off-diagonal list. The primary reconstruction counts two-element combinations.'
 if i==1758:note='The independent reconstruction additionally computes every component of 2P+Q.'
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

def upgrade_existing():
 p=Path('ZENODO_PAPER_DRAFT.txt');original=p.read_text();body=original
 cursor=read(Path('CONTINUATION_STATE.json'))['translation_cursor']['position']
 for i in range(1751,cursor+1):
  a=read(d/f'{i}.json');sec=a['section']
  if f'\n{sec}.1. Source grammar and empirical comparison\n' not in body:continue
  mods=[read(Path(k))['spec']['src'] for k in a['compiled']]
  formatted=section(i,mods)
  start=body.index('\n'+formatted.splitlines()[0]+'\n')+1
  end=body.index('.\n',body.index(' and SFT/MathematicsTranslation/',body.index('Earlier source routes and dependency paths:',start)))+2
  if i<=1758:
   header=body[start:body.index(f'\n{sec}.1.',start)].split('\n\n',2)[-1].strip()
   insert=formatted.index(f'\n{sec}.1.')
   formatted=formatted[:insert]+header+'\n\n'+formatted[insert:]
  body=body[:start]+formatted+body[end:]
 if body!=original:
  t=p.with_suffix('.working-update');t.write_text(body)
  assert p.read_text()==original,'Concurrent manuscript append; retry from fresh text'
  t.replace(p)
if __name__=='__main__':upgrade_existing()
