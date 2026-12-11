from pathlib import Path
import subprocess,sys
d=Path('milestone2000')
def adapt(old,new,sub):
 s=(d/old).read_text()
 for a,b in sub:
  assert a in s,a
  s=s.replace(a,b)
 (d/new).write_text(s)
common=[('Algebra','Geometry'),('alg_001_016','geom_001_016'),('1759','1787')]
adapt('algebra_specs.py','geometry_specs.py',common+[('SFT-MATH-LINEAR-MAP-COMPOSITION-002','SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001'),('SFT-MATH-ARITH-CONGRUENCE-010','SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003')])
s=(d/'algebra_execution.py').read_text()
a=s.index('inductive Tree');b=s.index("'''",a)
s=s[:a]+'def witness := Geometry.independentWitness\n'+s[b:]
for x,y in common+[('algebra','geometry'),('complete-alg-','complete-geom-'),("'ALG'","'GEOM'"),('complete finite operation enumeration','complete finite configuration enumeration')]:s=s.replace(x,y)
(d/'geometry_execution.py').write_text(s)
adapt('algebra_lineage.py','geometry_lineage.py',[('Algebra','Geometry'),('272:288','300:316'),('1759','1787'),('1758','1786'),('1774\n','1802\n'),('algebra-order','geometry-family')])
adapt('record_algebra.py','record_geometry.py',common+[('1787,1775','1787,1803'),('1758','1786'),('alg-001-016','geom-001-016')])
for fn in ['geometry_specs.py','geometry_execution.py','geometry_lineage.py']:
 subprocess.run([sys.executable,str(d/fn)],check=True)
