"""Independent checks on reference intervals, provenance and replay completeness."""
import json,unittest,zipfile
from fractions import Fraction as F
import proton_sources as p
class Proton(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.data=json.loads(p.report.read_bytes())
 def test_grid(self):
  starts=[i for i in range(1,999) if p.poly(F(i,1000))*p.poly(F(i+1,1000))<0]
  self.assertEqual(starts,[13,193,793])
  delta=F(1,2000*2**60)
  for index,mid in zip(starts,map(F,self.data['root_midpoints'])):
   self.assertLessEqual(F(index,1000),mid-delta)
   self.assertLessEqual(mid+delta,F(index+1,1000))
   self.assertEqual((mid/(2*delta))%1,F(1,2))
   p.sign_pair(mid-delta,mid+delta)
 def test_precision(self):
  for k,row in self.data['results'].items():
   if not k.startswith('fine '):continue
   coarse=self.data['results'][k.replace('fine ','coarse ')]
   a,b=map(F,coarse['bounds']);l,u=map(F,row['bounds'])
   self.assertTrue(a<=l<u<=b and u-l<b-a)
   self.assertEqual((row['overlap'],row['contained']),(coarse['overlap'],coarse['contained']))
 def test_separate_couplings(self):
  self.assertEqual(p.inverse(1),F(34259,250))
  self.assertEqual(p.inverse(4),F(503846395469,3676744786))
  self.assertEqual(len({p.inverse(i) for i in range(1,5)}),4)
  for i in range(1,5):
   self.assertTrue(self.data['results']['fine full '+str(i)]['contained'])
   self.assertFalse(self.data['results']['fine leading '+str(i)]['overlap'])
 def test_external_scale(self):
  value=F(self.data['results']['external']['bounds'][0])
  self.assertEqual(value,2*F('918.076336945'))
  self.assertLess(abs(value-F(self.data['fallback'])),F('0.000001'))
  self.assertFalse(self.data['results']['external']['overlap'])
 def test_gate_directions(self):
  c=self.data['controls']
  self.assertEqual(c[2]['earlier'],[True,False])
  self.assertEqual(c[3]['later'],[True,False])
  self.assertEqual(c[4]['labels'],['rejected','retained'])
  self.assertEqual(c[5]['labels'],['retained','rejected'])
  self.assertEqual(p.flags((1,2),(2,3)),[True,False])
  self.assertEqual(p.flags((2,3),(2,3)),[True,True])
  with self.assertRaises(ValueError):p.interval(1,-1)
 def test_exact_output(self):
  lines=self.data['expected'];p.compare(lines)
  for altered in [lines[:-1],lines[::-1],lines+[lines[-1]],['wrong']+lines[1:]]:
   with self.assertRaises(ValueError):p.compare(altered)
 def test_pinned_sources(self):
  with zipfile.ZipFile(p.here/'inputs.zip') as z:
   for path in self.data['sources']:
    def changed(k):return z.read(k)+(b' ' if path==k else b'')
    with self.assertRaises(AssertionError):p.verify(changed)
if __name__=='__main__':unittest.main()
