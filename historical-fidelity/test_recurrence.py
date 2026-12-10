"""Archive integrity fixtures only. No validator or proof program is executed."""
import copy, io, json, unittest, zipfile
from unittest.mock import patch
from pathlib import Path
import recurrence_review as review
from compare_vacuum import digest, expected_cases, compare

class Records(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        root = review.root
        path = root/'return/inputs.zip'
        if not path.exists():
            with zipfile.ZipFile(root.parent/'peer-review/Restored-derivations.zip') as outer:
                path = io.BytesIO(outer.read('historical-fidelity/return/inputs.zip'))
        cls.archive = zipfile.ZipFile(path)
        cls.addClassCleanup(cls.archive.close)
        cls.specs = json.loads((root/'vocabulary.json').read_text())
        cls.work = json.loads(cls.archive.read('recurrence-manifests.json'))
        cls.prior = json.loads((root/'vacuum-comparison.json').read_text())['claims']

    def get(self,path):
        return json.loads(self.archive.read(path))

    def inputs(self,s):
        k=s['id']
        base='claims/'+k+'/'
        cert=self.get(base+'certificate.json')
        receipt=self.get(cert['engine_receipt_path'])
        receipt.pop('receipt_hash')
        records={key:self.get(base+key+'.json') for key in ('candidate_census','elimination_receipt','controls')}
        return [s,self.work[k],cert,receipt,records,self.archive.read]

    def test_bindings(self):
        actual=[review.historical(*self.inputs(s)) for s in self.specs]
        self.assertEqual(actual,json.loads((review.root/'recurrence-evidence.json').read_text()))

    def test_changes(self):
        for s in self.specs:
            for kind in ('order','decision','control','receipt','seal','wrapper','log','driver'):
                with self.subTest(claim=s['id'],change=kind):
                    args=self.inputs(s)
                    records=args[4]
                    if kind=='order':records['candidate_census']['candidates'].reverse()
                    if kind=='decision':records['elimination_receipt']['decisions'][-1]['survives']=1
                    if kind=='control':records['controls']['controls'][0]['passed']=1
                    if kind=='receipt':args[3]['engine_id']='changed'
                    if kind=='seal':args[2]['derivation_seal_hash']='changed'
                    if kind=='wrapper':
                        args[5]=lambda p:self.archive.read(p).replace(b'return _build(',b'return other(') if p==args[1]['wrapper'] else self.archive.read(p)
                    original=Path.read_bytes
                    original_text=Path.read_text
                    def read(p,*a,**kw):
                        return original(p,*a,**kw)+(b' ' if kind=='driver' and p.name.endswith('Program.lean') else b'')
                    def read_text(p,*a,**kw):
                        return '' if kind=='log' and p.suffix=='.axioms' else original_text(p,*a,**kw)
                    with patch.object(Path,'read_bytes',read),patch.object(Path,'read_text',read_text),self.assertRaises(AssertionError):
                        review.historical(*args)

    def test_comparison_contract_with_synthetic_cases(self):
        rows=[self.inputs(s)[4] for s in self.specs]
        checks=[]
        for s in self.specs:
            cases=expected_cases(s['tag']=='SPEC')
            self.assertEqual(len(cases),29)
            checks.append(dict(self.prior[s['id']]['validation'],cases=cases,
                               adverses_rejected=list(cases.values()).count('reject')))
        compare(rows,checks,self.work,self.get)
        wrong=copy.deepcopy(checks)
        wrong[0]['cases']['winner one']='error'
        with self.assertRaises(AssertionError):compare(rows,wrong,self.work,self.get)
        wrong=copy.deepcopy(rows)
        wrong[0]['controls']['controls'][0]['passed']=1
        self.assertEqual(wrong,rows)
        self.assertNotEqual(digest(wrong),digest(rows))
        with self.assertRaises(AssertionError):compare(wrong,checks,self.work,self.get)

if __name__=='__main__':
    unittest.main()
