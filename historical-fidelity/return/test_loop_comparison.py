import unittest,json,zipfile
from fractions import Fraction as F
import loop_sources as m
class Loop(unittest.TestCase):
 def test_series(self):
  s=d=F(0)
  for k in range(1,65):
   s+=F(1,k*k);d+=F(1,2**k)
   r=m.series(k)
   self.assertEqual((F(r['s']),F(r['d'])),(s,d))
   self.assertEqual([r[t] for t in ['s_early','s_late','d_early','d_late']],[k>1,False,False,True])
 def test_scale(self):
  a,b,c,h,d=m.bands()
  for key in ['lo','hi']:
   self.assertEqual(F(h[key])*4,F(b[key]))
   self.assertEqual(F(d[key]),4*F(b[key]))
   self.assertLess(F(a[key]),F(b[key]))
   self.assertLess(F(b[key]),F(c[key]))
 def test_changes(self):
  with zipfile.ZipFile(m.here/'inputs.zip') as z:
   m.verify(z.read)
   for target in [m.record,m.base+m.pdf,m.claim,*m.laws]:
    def altered(p):return z.read(p)+(b' ' if p==target else b'')
    with self.assertRaises(AssertionError):m.verify(altered)
   r=json.loads(z.read(m.record))
   for k,x,y in m.controls(r):
    self.assertNotEqual(x,r)
    self.assertIn('identity changed',y[0])
if __name__=='__main__':unittest.main()
