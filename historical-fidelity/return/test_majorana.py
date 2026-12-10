"""Check the source bindings, enclosure arithmetic and strict comparison of replay output."""
import json,unittest,zipfile
from fractions import Fraction as F
import majorana_sources as m
class Paired(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.data=json.loads(m.report.read_bytes())
 def test_square_witnesses(self):
  for row in self.data['grid'].values():
   w=list(map(F,row['weights']));assert sum(w)==1 and min(w)>0
   a=[];b=[]
   for q,(l,u),t in zip(row['squares_eV2'],row['root_brackets_eV'],w):
    l,u=F(l),F(u)
    self.assertTrue(0<=l<=u and l*l<=F(q)<=u*u)
    a.append(l*t);b.append(u*t)
   for k,(l,u) in zip(row['bins'],[(a[1]-b[0]-b[2],b[1]-a[0]-a[2]),(sum(a),sum(b))]):
    self.assertTrue(0<k<=l*10**7<=u*10**7<k+1)
 def test_matched_changes(self):
  g=self.data['grid']
  for i,signs in enumerate([(1,1),(-1,1),(1,-1),(1,1)]):
   pairs=[(x,g[k[:i]+'1'+k[i+1:]]) for k,x in g.items() if len(k)==4 and k[i]=='0']
   self.assertEqual(len(pairs),8)
   for a,b in pairs:
    for x,y,s in zip(a['bins'],b['bins'],signs):self.assertGreater((y-x)*s,1)
 def test_conventions(self):
  r={k:F(v) for k,v in self.data['ratios'].items()}
  self.assertEqual(r['table31'],r['table32']/(1+r['table32']))
  self.assertEqual(r['model31'],r['model32']/(1+r['model32']))
  self.assertTrue(F('.029')<r['table31']<r['model31']<r['table32']<r['model32']<F('.032'))
 def test_controls(self):
  c=self.data['controls']
  self.assertEqual(len(c),12)
  for a,b in zip(c[:6],c[6:]):
   self.assertEqual(a[1:-1],b[1:-1])
   self.assertEqual(b[-1],'zero-nu observation status changed')
  self.assertEqual(c[5][3],'false')
  self.assertEqual(c[5][-1],'retained')
 def test_incomplete_or_changed_output(self):
  lines=m.expected(self.data);m.compare(lines)
  for altered in [lines[:-1],lines[::-1],lines[:1]+lines,lines[:-1]+[lines[-1]+'!']]:
   with self.assertRaises(ValueError):m.compare(altered)
 def test_source_changes(self):
  with zipfile.ZipFile(m.here/'inputs.zip') as z:
   for path in [m.record,self.data['snapshot'],m.validator]:
    def changed(k):return z.read(k)+(b' ' if k==path else b'')
    with self.assertRaises(AssertionError):m.verify(changed)
if __name__=='__main__':unittest.main()
