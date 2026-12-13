"""Bind the historical reading routes to actual exhibits and checked Lean sources."""
from pathlib import Path as P
import ast,os,re,json,hashlib,html,sys
from urllib.parse import quote
from fractions import Fraction
os.chdir(P(__file__).resolve().parent)
e=html.escape
read=lambda p:json.loads(P(p).read_text())
cases=read('cases.json')
notes=read('findings.json')
routes={k:v for k,*v in map(str.split,P('routes.txt').read_text().splitlines())}
assert len(cases)==len(routes)==41 and set(routes)==set(notes)=={x['id'] for x in cases}
root=P('../SFT/Historical.lean').read_text().splitlines()
audit=P('restored.log').read_text().splitlines()
assert audit==["'"+s.split()[-1]+"' does not depend on any axioms" for s in P('RestoredAudit.lean').read_text().splitlines()[1:]]
def sha(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
def link(p):return '<a href="'+quote(p)+'">'+e(P(p).name)+'</a>'
additional_sources={
 'B9':['reincarnation_orbit_matching.py'],
 'B4':['demon_topological_stabilization.py','maxwells_demon.py','maxwells_demon_findings.md'],
 'A9':['mental_temporal_manipulation.py','future_temporal_access.py'],
 'A8':['consciousness_matter_coupling.py'],
 'A7':['permanent_information_field.py','temporal_retrieval_engine.py'],
 'B5':['wave_function_collapse.py'],
 'B8':['black_hole_information.py','permanent_information_field.py','wave_function_collapse.py']}
v1=read('lineage/SFT-v1-audit.json')
snapshot=P('../publication/emergency/riemann-comparison/original-snapshots/SFT-v1')
def additional_source(name):
 relative='secondary_investigation/'+name
 path=snapshot/relative
 data=path.read_bytes()
 assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==v1['blobs'][relative],name
 return str(path)
tree=ast.parse(P(additional_source('black_hole_information.py')).read_text())
assignments={node.targets[0].id:node.value for node in ast.walk(tree)
             if isinstance(node,ast.Assign) and isinstance(node.targets[0],ast.Name)}
expected=[tuple(ast.literal_eval(a) for a in value.args) for value in assignments['test_states'].elts]
assert ast.unparse(assignments['steps'])=='k + L'
register=P('../SFT/Historical/MemoryRegister.lean').read_text()
battery=next(line for line in register.splitlines() if line.startswith('def battery :='))
assert [tuple(map(int,pair)) for pair in re.findall(r'R\((\d+),(\d+)\)',battery)]==expected
rows=[]
for x in cases:
 i=x['id']
 originals=['../'+p for p in x['originals']]
 originals.extend(additional_source(name) for name in additional_sources.get(i,[]))
 files=[]
 for f in routes[i]:
  if '.' not in f:
   assert 'import SFT.Historical.'+f in root
   f='../SFT/Historical/'+f+'.lean'
  files.append(f)
 rows.append(dict(id=i,title=x['title'].strip(),scope=notes[i],originals={p:sha(p) for p in originals},implementation={p:sha(p) for p in files}))
s='''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Restored historical derivations</title>
<style>body{max-width:850px;margin:4% auto;padding:0 1em;font:17px/1.55 system-ui;color:#162938}a{color:#006459}nav{display:flex;flex-wrap:wrap;gap:.6em}section{border-top:1px solid #bccacc;margin:2em 0}h1,h2{line-height:1.2}small{color:#465969}table{border-collapse:collapse;width:100%}th,td{padding:.35em;text-align:right;border-bottom:1px solid #bccacc}p{overflow-wrap:anywhere}</style>
<h1>Restored historical derivations</h1><p>Maria Smith · Smithian Fold Theory · V1 and V2</p>
<p>Each entry links the original claim to the mathematics and programs restored in Lean. The source retains the author's interpretation. The accompanying text states what the implementation establishes and where assumptions, missing observations or counterexamples affect the conclusion.</p>
<p>These 41 reading routes overlap. They are separate from the published V3 coverage count. A linked implementation can cover part of a claim. The focused checks do not certify a complete project build.</p>'''
s+='<p>'+str(len(audit))+' declarations checked without axiom dependencies. '+ ' · '.join(link(p) for p in ['../SFT/Historical.lean','restored.log','build-restored.sh','restoration.json'])+'</p>'
s+='<p>The derivation engine records every orbit hypothesis. Its search accepts a result only when verification recovers the target. '+ ' · '.join(link('../SFT/Historical/'+m+'.lean') for m in ['Derivation','Bidirectional','Generated'])+' · '+link('derivations.log')+'</p>'
s+='<p>VI-4 · '+link('../SFT/Historical/LoopReturn.lean')+' restores the quarter-scale folds and the twenty reciprocal squares, including the twenty-first term. The separate '+link('../SFT/Historical/LoopBound.lean')+' proves the bound for every positive depth. The later dyadic example differs already at the first term.</p>'
s+='<p><a href="return/Restored.html">Restored physics comparisons and complete 347-record index</a> · '+link('../SFT/Historical/PhysicsReturn.lean')+' · '+link('return/physics-axioms.log')+'</p>'
s+='<nav>' +''.join('<a href="#'+r['id']+'">'+r['id']+'</a>' for r in rows)+'</nav>'
for r in rows:
 s+='<section id="'+r['id']+'"><h2>'+r['id']+' '+e(r['title'].replace(chr(96),''))+'</h2><p>'+e(r['scope'])+'</p>'
 if r['id'] in ('A5','B9'):
  s+='<p>See Cross-host identity in the <a href="return/Restored.html">comparison report</a> for the original ten-state test, the complete orbit comparison and the later lineage rule. The supplementary Host files await Lean verification.</p>'
 if r['id']=='B5':
  s+='<p>See Quantum measurement in the <a href="return/Restored.html">comparison report</a> for the five original tests, the V2 midpoint change, the support calculation and the V3 observation argument. The supplementary proofs await Lean.</p>'
 if r['id']=='B4':
  s+='<p>The <a href="return/Restored.html">physics review</a> compares both V1 programs with the later resets. The supplemental Demon files await Lean verification and are outside the saved declaration count above.</p>'
 if r['id']=='A28':
  s+='<p>Both original survey regions reconstruct the exact input to the pooled run. The <a href="return/Restored.html">physics review</a> gives the regional counts and distinguishes the later prediction.</p>'
 if r['id']=='A9':
  import access_evidence
  access_evidence.verify()
  s+='<h3>What the searches established</h3><p>The first program (lines 36–87) starts with C, M and ONE. It allows Fold and strictly ordered Take. Every pair reached all 20 future positions at depth six or less. None reached any of the 62 predecessor candidates across lookbacks one to five. The second program (lines 31–67 and 261–287) adds Rotate. Its 12-pair scan also uses depth six. The findings label the scan depth eight, which the program uses for the worked example. The last row below separately checks the steering example from the findings.</p>'
  s+='<p>My Lean comparison added a second search from M and ONE. All 20 positions remained reachable. This answers the necessity question for those targets only. It cannot measure how many other states C makes accessible. Repeated positions count separately, as they did in the original loops.</p>'
  s+='<h3>Projection cost and minimum search depth</h3><p>Applying Fold t times always constructs the requested future value in t steps. A search can find the same value sooner. From 3/8, Fold gives 3/4, then 1/2, then ONE. The third value is already a seed at depth zero. This also explains why the separate source derivation for that target starts from ONE. The saved search records establish target values and minimum depths. They do not reproduce the original generated code or its syntax check.</p>'
  s+='<h3>Steering from 3/31 with control 1/7</h3><p>All five published coupled ranks agree with the saved trace on denominator 217. They are 104, 115, 44, 150 and 207. The plain orbit repeats after five steps. The fixed coupled orbit visits 35 matter values over a 105-step cycle. That is a sevenfold increase in distinct values.</p>'
  s+='<p>Allowing a fresh choice of operands and operation reaches all 217 grid points in the saved depth-eight search. The original ratio 217/5 = 43.4 compares that entire grid with the plain orbit. Holding free choice fixed instead gives 217/31 = 7 for unrestricted construction. Starting from ranks 3 and 31 on denominator 31, subtracting 3 repeatedly from 31 reaches 1. Subtracting 1 from each preceding rank then fills that grid. No permitted operation leaves it. The other published grid sizes, 24 and 310, also reproduce. Grid size includes fractions that reduce to smaller denominators.</p>'
  s+='<h3>General derivations awaiting Lean verification</h3><p>TemporalAccess formalizes construction with actual rational Fold, guarded Take and optional Rotate. Repeated strict subtraction generates the greatest common divisor of the seed ranks and the grid size. When this is one, descending from ONE by one rank constructs the entire grid. This argument gives eventual reachability. The finite depth figures below come from the saved runs. The new AccessPaths replay prints one shortest construction per future position with and without C, and every reachable predecessor. It awaits execution. Tied paths may differ from the original program’s choice.</p>'
  s+='<p>For odd control denominator and even reduced matter denominator, use the product of the two denominators as a common grid. The matter rank is odd. Every expression remains on that grid and every Fold output has even rank. No positive lookback can return the initial matter value. For odd reduced matter denominator, Fold is periodic from the start. Moving forward around that cycle supplies a predecessor at every requested lookback. The five hits in the final row are consistent with this boundary. A mathematical predecessor need not identify a unique historical event.</p>'
  s+='<div style="overflow-x:auto"><table><caption>Saved Lean scans. Each depth string lists minimum construction depths in time order from 1 to 20. Zero means a seed. Past hits count lookback and value pairs. The second scan’s past column is an additional Lean check.</caption><thead><tr>'+''.join('<th scope="col">'+v+'</th>' for v in ['Search','C','M','Depth limit','Reached / grid','Future with C','Future without C','Past hits','Minimum depths'])+'</tr></thead><tbody>'
  for x in read('access-comparisons.json'):
   scan=('Rotate allowed' if x['rotate'] else 'Fold and Take') if x['depth']==6 else x['source']
   cells=[scan,x['C'],x['M'],x['depth'],str(x['reachable'])+' / '+str(x['grid']),len(x['minimum_depths']),x['future_without_C'],x['past_hits'],' '.join(map(str,x['minimum_depths']))]
   s+='<tr>'+''.join('<td>'+e(str(v))+'</td>' for v in cells)+'</tr>'
  s+='</tbody></table></div>'
 if r['id']=='A8':
  import coupling_evidence
  coupling_evidence.verify()
  s+='<h3>What changed under coupling</h3><p>The program compares two lists of 50 samples. One unequal pair proves that the lists differ. The saved Lean prefixes supply that pair below. On an equality stop the program leaves the comparison unset, even when earlier samples differ. Times begin at zero.</p>'
  s+='<p>For C = 1/3 and M = 1/4, Rotate gives 1/6 at step 1 while the plain path gives 1/2. Both reach ONE at step 3. This refutes the stronger claim of separation at every positive time. The program’s list comparison still succeeds. Take starts with 1/4, 1/6, ONE, 1/3, 2/3, 2/3. At step 5 both inputs equal 2/3 and the guard stops the run. Using the plain first step of 1/2 in the written example changes that calculation.</p>'
  s+='<p>The original count takes distinct matter values at steps 25 through 49. For the same Rotate example there are three values and the shortest repeating sequence has length six. A window can also include the transient. For C = 1/31 and M = 3/10, Take enters its joint cycle at step 33. The window contains 22 values and the matter period is 20. The saved rational run tests each cyclic shift independently.</p>'
  s+='<p><strong>New derivation awaiting Lean verification.</strong> On a common denominator q, write c and m for the initial ranks, with q representing ONE. Folding doubles the rank modulo q. Rotate adds the current control before doubling. Induction gives control 2ᵗc and matter 2ᵗ(m + tc) modulo q. The plain matter rank is 2ᵗm. The paths agree exactly when q divides 2ᵗtc. When c/q = 1/d with d odd, cancelling c and the power of two gives exactly the multiples of d. For the five tested denominators this predicts immediate separation and a first return at d.</p>'
  s+='<p>The witnesses below come from saved Lean output. WholeLists.lean repeats the full list comparison and the final update guard. That new replay is pending.</p><div style="overflow-x:auto"><table><caption>All 70 comparisons. The coupled count or stop agrees with the published cell in every row. The witness gives the earliest differing sample, plain then coupled. Cycle start refers to the pair.</caption><thead><tr>'+''.join('<th scope="col">'+v+'</th>' for v in ['C','M','Operation','Lists differ','Witness','Stop time','Plain count','Coupled count','Cycle start','Cycle values','Matter period'])+'</tr></thead><tbody>'
  for x in read('coupling-comparisons.json'):
   witness=f"t = {x['first_difference']}, {x['plain_value']} → {x['coupled_value']}"
   cells=[x['C'],x['M'],x['operation'],'Yes' if x['altered'] else 'Unset',witness,x['collision'],x['plain_window'],x['reported'],x['first_cycle_index'],x['distinct_in_cycle'],x['matter_period']]
   s+='<tr>'+''.join('<td>'+e(str(v) if v is not None else '—')+'</td>' for v in cells)+'</tr>'
  s+='</tbody></table></div>'
 if r['id']=='A7':
  s+='<p>The original programs store a one at both half and ONE. A recorded one therefore identifies two possible predecessors when the new state is ONE. The programs choose half. The RED-3 program assigns zero to half and one to ONE. Both rules retain the complete sequence of emitted bits. The distinction concerns what a bit identifies.</p>'
  s+='<p>MemoryRegister represents the single fraction M by C = 1 − M, so empty memory has C = 1. Storing one gives C/2. Storing zero gives (C + 1)/2. The new argument uses these two exact preimages to recover both the earlier memory and the earlier state. See <a href="#B8">the eight source cases</a>.</p>'
 if r['id']=='B8':
  s+='<p>The source runs each state for its transient length plus one period. The table gives the exact targets in allEight, awaiting compilation. M is displayed in the original convention. The Lean tuple stores its complement.</p>'
  s+='<table><thead><tr><th>Start</th><th>Steps</th><th>Final state</th><th>M</th><th>Decoded start</th></tr></thead><tbody>'
  table=register.split('theorem allEight :',1)[1].split(':= rfl',1)[0]
  def fraction(value):
   if value=='one':return Fraction(1)
   return Fraction(*map(int,value[2:-1].split(',')))
  part=r'(one|R\(\d+,\d+\))'
  pattern=r'\((\d+),(\d+),'+part+','+part+','+part+r',(true|false)\)'
  targets=re.findall(pattern,table)
  assert len(targets)==len(expected)==8
  for start,(k,period,final,complement,recovered,passed) in zip(expected,targets):
   initial=Fraction(*start)
   assert (initial==fraction(recovered))==(passed=='true')
   cells=(initial,int(k)+int(period),fraction(final),1-fraction(complement),fraction(recovered))
   s+='<tr>'+''.join('<td>'+str(value)+'</td>' for value in cells)+'</tr>'
  s+='</tbody></table><p>The quarter emits 0, 1, 1. Reading those three bits backwards from ONE gives half, three quarters and three eighths. RED-3 emits 0, 0, 1 and decodes ONE, half and a quarter. For the other seven inputs the two conventions agree at every depth.</p>'
 for label,key in [('Restored work','implementation'),('Original exhibits','originals')]:
  s+='<p><b>'+label+'</b><br>'+' · '.join(map(link,r[key]))+'</p>'
 s+='</section>'
s+='</html>\n'
for p,data in [('Restored.html',s),('restoration.json',json.dumps(dict(scope='Historical restoration outside the V3 census',rows=rows),ensure_ascii=False,indent=2)+'\n')]:
 if '--write' in sys.argv:P(p).write_text(data)
 else:assert P(p).read_text()==data,p+' needs regeneration'
print('Verified 41 source and implementation routes')
