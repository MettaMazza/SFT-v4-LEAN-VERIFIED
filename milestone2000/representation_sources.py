from pathlib import Path
import subprocess,sys,json,ast
d=Path('milestone2000');out=Path('SFT/MathematicsTranslation');pin=Path('milestone1500/pinned')
base='symrep_001_014';start=1987;first=json.loads((d/'review/1987-source.json').read_text())
def write(script,s):p=d/script;p.write_text(s);return p
def rename(s,pairs):
 for a,b in pairs:
  assert a in s,a
  s=s.replace(a,b)
 return s
def run(p):subprocess.run([sys.executable,str(p)],check=True)
common=[('Algebra','Representation'),('alg_001_016',base),('1759','1987')]
s=rename((d/'algebra_specs.py').read_text(),common+[
 ('sft/mathematics','sft/information_science'),("assign['DEF']","assign['DEFINITIONS']"),("fn['dims']","fn['dimensions']"),("a.id=='rel'","a.id=='relation'"),
 ('SFT-MATH-LINEAR-MAP-COMPOSITION-002','SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006'),('SFT-MATH-ARITH-CONGRUENCE-010','SFT-INFO-QUANTUM-CORRESPONDENCE-001'),
 ("env=dict(n=n,cid=cid,title=title,rel=rel,statement=statement,text=obs[n],EX=ast.literal_eval(assign['EX']),deps=deps)","env=dict(number=n,claim_id=cid,title=title,relation=rel,statement=statement,observation=obs[n],EXCLUSIONS=ast.literal_eval(assign['EXCLUSIONS']),dependencies=deps)"),
 ("common.replace('RepresentationOperations','RepresentationObservations')","common.replace('RepresentationOperations','RepresentationObservations').replace('Translation.GeneratedEvidence','Translation.InformationKernel').replace('← registration s hash','← InformationKernel.registration s hash')"),
 ("template=template.split(", "template=template.replace('match candidateRecords spec','match InformationKernel.candidateRecords spec')\n template=template.split(")])
run(write('representation_specs.py',s))
s=(d/'algebra_execution.py').read_text()
a=s.index('inductive Tree');b=s.index("'''",a);s=s[:a]+s[b:]
s=rename(s,common+[("src/'sft/mathematics'", "src/('sft/information_science' if family.startswith('symrep') else 'sft/mathematics')"),
 ("'algebra-observation'","'symrep-observation'"),("'mathematics-algebra-observer-v1'","'information-science-symrep-observer-v1'"),("'complete-alg-'","'complete-symrep-'"),("'ALG'","'SYMREP'"),
 ("complete finite operation enumeration","complete finite alphabet, code"),("generated/mathematics/","generated/information_science/"),("=='REL'","=='RELATIONS'"),("=='surface'","=='generated_surface'"),("'complete_algebra_witness'","'complete_representation_witness'"),
 ("save('RepresentationExternal',s)","save('RepresentationExternal',s.replace('MATH-SYMREP','INFO-SYMREP').replace(' s.validate',' InformationKernel.validate s'))"),
 ("import SFT.MathematicsTranslation.RepresentationObservations","import SFT.MathematicsTranslation.RepresentationReconstruction"),
 ("t=load('LinearIndependent');","s+='def witness (i : Nat) := if i == 14 then relations.length == 14 && (List.range\\' 1 13).all RepresentationReconstruction.component else RepresentationReconstruction.component i\\n'\nt=load('LinearIndependent');")])
run(write('representation_execution.py',s))
p=out/'RepresentationExecution.lean';p.write_text(p.read_text().replace('import SFT.MathematicsTranslation.SourceAssembly','import SFT.MathematicsTranslation.ExtendedAssembly').replace('← SourceAssembly.assemble decode b','← ExtendedAssembly.assemble decode "sft/information_science/generated_law.py" [] b').replace('SourceAssembly.generatedProgram','InformationKernel.generatedProgram'))
s=rename((d/'algebra_lineage.py').read_text(),[('Algebra','Representation'),('272:288','500:514'),('1759','1987'),('1758','1986'),('1774\n','2000\n'),('algebra-order','representation-order')]);run(write('representation_lineage.py',s))
s=rename((d/'record_algebra.py').read_text(),common+[('sft/mathematics','sft/information_science'),('sft-mathematics-alg-001-016','sft-information-science-symrep-001-014'),('1987,1775','1987,2001'),('1758','1986'),("'GeneratedEvidence',","'GeneratedEvidence','ExtendedAssembly','InformationKernel','RepresentationReconstruction',")])
write('representation_record.py',s)
s=rename((d/'linear_bindings.py').read_text(),[('1751,1759','1987,2001'),('sft/mathematics','sft/information_science')]);run(write('representation_bindings.py',s))
