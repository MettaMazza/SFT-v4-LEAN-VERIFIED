"""Test the reference comparison and rejection of incomplete or altered output."""
import unittest,json,hashlib
import selection_binding as b
class Binding(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.data=json.loads(b.report.read_bytes())
  cls.lines=list(b.lines(cls.data['ids'],cls.data['selected']))
 def test_complete(self):
  self.assertEqual(len(self.lines),4887)
  self.assertEqual(len(set(self.lines)),4887)
  self.assertEqual(hashlib.sha256(('\n'.join(self.lines)+'\n').encode()).hexdigest(),self.data['expected_output_sha256'])
  b.compare(self.lines)
 def test_missing(self):
  with self.assertRaises(ValueError):b.compare(self.lines[:-1])
 def test_duplicate(self):
  with self.assertRaises(ValueError):b.compare(self.lines[:-1]+self.lines[:1])
 def test_wrong_verdict(self):
  changed=self.lines.copy();changed[1]=changed[1].replace('false','true')
  with self.assertRaises(ValueError):b.compare(changed)
 def test_changed_identity(self):
  changed=self.lines.copy();changed[0]+='-altered'
  with self.assertRaises(ValueError):b.compare(changed)
 def test_pairs(self):
  selected=self.data['selected'];other=set(self.data['ids'])-set(selected)
  pairs=set()
  for kind,xs in b.cases(self.data['ids'],selected):
   if kind!='substitute':continue
   [(old,new)]=[(a,c) for a,c in zip(selected,xs) if a!=c]
   pairs.add((old,new))
  self.assertEqual(pairs,{(a,c) for a in selected for c in other})
if __name__=='__main__':unittest.main()
