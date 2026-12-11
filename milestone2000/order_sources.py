from pathlib import Path
import subprocess,sys
d=Path('milestone2000')
def adapt(old,new,sub):
 s=(d/old).read_text()
 for a,b in sub:
  assert a in s,a
  s=s.replace(a,b)
 (d/new).write_text(s)
common=[('Algebra','Order'),('alg_001_016','order_001_012'),('1759','1775')]
adapt('algebra_specs.py','order_specs.py',common+[('SFT-MATH-LINEAR-MAP-COMPOSITION-002','SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015'),('SFT-MATH-ARITH-CONGRUENCE-010','SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007')])
s=(d/'algebra_execution.py').read_text()
a=s.index('inductive Tree');b=s.index("'''",a)
s=s[:a]+'def witness := Order.independentWitness\n'+s[b:]
for x,y in common+[('algebra','order'),('complete-alg-','complete-order-'),("'ALG'","'ORDER'"),('complete finite operation enumeration','complete finite comparison enumeration')]:s=s.replace(x,y)
(d/'order_execution.py').write_text(s)
adapt('algebra_lineage.py','order_lineage.py',[('Algebra','Order'),('272:288','288:300'),('1759','1775'),('1758','1774'),('1774\n','1786\n'),('algebra-order','order-family')])
adapt('record_algebra.py','record_order.py',common+[('1775,1775','1775,1787'),('1758','1774'),('alg-001-016','order-001-012')])
for fn in ['order_specs.py','order_execution.py','order_lineage.py']:
 subprocess.run([sys.executable,str(d/fn)],check=True)
