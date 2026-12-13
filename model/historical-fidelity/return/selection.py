"""Reconstruct field selection without assigning scientific verdicts from words."""
from pathlib import Path
from collections import Counter
from fractions import Fraction
import json,re
here=Path(__file__).resolve().parent
terms=['unfavourable','unfavorable','non-overlap','mismatch','tension','not observed','not directly']
controls={'deliberately tampered unfavorable control rejected',
          'deliberately displaced unfavorable interval rejected',
          'Changing the external upper range to 300 keV rejects the prediction as an unfavorable control.'}
roles={
 'COSMO-COMPONENT-TRANSPORT-TERMINAL-032':'Physical tension and a separate DESI qualification',
 'PROTON-RADIUS-TERMINAL-029':'Historical interval disagreement',
 'STRONG-FIELD-NONLINEAR-FIXED-POINT-TERMINAL-014':'Physical string tension',
 'VALIDATION-COSMIC-TRANSPORT-MEASURED-VALUE-055':'Physical tension and alternative reconstructions',
 'VALIDATION-ELECTROWEAK-TERMINAL-003':'Mixed agreement across W comparisons',
 'VALIDATION-PROTON-ELECTRON-003':'Historical interval disagreement',
 'VALIDATION-QUARK-CKM-003':'Mixed agreement across CKM rows',
 'VALIDATION-THERMAL-HISTORY-MEASURED-VALUE-058':'Explicit exclusion from mismatch interpretation'}
def hits(text):
    return [t for t in terms if t in text.lower()]
def build():
    records=[json.loads(s)['record'] for s in (here/'physics.jsonl').read_text().splitlines()]
    versions=json.loads((here/'versions.json').read_text())['claims']
    out=[];counts=Counter();seen=set()
    for r in records:
        k=r['claim_id'];v=versions[k]
        fields={f:hits(r[f]) for f in ['registered_statement','exact_result']}
        old=bool(hits(r['registered_statement']+' '+r['exact_result']))
        assert old==any(fields.values())
        assert old==r['unfavorable_or_scope_boundary_retained']
        measurements=v.get('measurements',[])
        assert r['empirical']==('measurements' in v)
        found=[]
        for i,text in enumerate(measurements,1):
            words=hits(text)
            if not words:continue
            control=text in controls
            short=k.removeprefix('SFT-PHYS-')
            role='Deliberate rejection control' if control else roles[short]
            if not control:seen.add(short)
            found.append(dict(position=i,terms=words,control=control,interpretation=role,text=text))
        substantive=any(not m['control'] for m in found)
        counts.update(records=1,measurements=len(measurements),original=int(old),
                      original_empirical=int(old and r['empirical']),matched_lines=len(found),
                      controls=sum(m['control'] for m in found),any_field=int(old or bool(found)),
                      added_control_only=int(not old and bool(found) and not substantive),
                      added_other=int(not old and substantive))
        out.append(dict(id=k,empirical=r['empirical'],original=old,fields=fields,
                        measurements_checked=len(measurements),matches=found,
                        added_after_control_review=not old and substantive))
    assert seen==roles.keys() and counts['records']==347 and counts['measurements']==897
    return dict(terms=terms,counts=dict(counts),rows=out)

def verify():
    result=build()
    assert result==json.loads((here/'selection.json').read_text())
    print('Field comparison',result['counts'])
    return result

def check_sources(raw):
    root=here.parents[1]/'SFT/Physics'
    code=(root/'HistoricalCKM.lean').read_text()
    expected={k:[Fraction(int(n),int(d)) for n in (c,l,u)] for k,c,l,u,d in
              re.findall(r'\("(sin_theta\d+|jarlskog)",(\d+),(\d+),(\d+),(\d+)\)',code)}
    assert len(expected)==4
    import ast
    selector=ast.parse(raw('tools/build_physics_grand_lock_input.py'))
    assignments={n.targets[0].id:n.value for n in ast.walk(selector) if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
    combined=ast.unparse(assignments['combined'])
    assert "row.get('statement', '')" in combined and "certificate_record.get('exact_result', '')" in combined
    test=assignments['unfavorable']
    assert ast.unparse(test.func)=='any' and ast.unparse(test.args[0].elt)=='token in combined'
    assert list(ast.literal_eval(test.args[0].generators[0].iter))==terms
    bindings=[]
    for suffix,module in [('', 'MatterAuthoritativeRecords'),('-terminal','TerminalMatterRecords')]:
        path='experiments/external_sources/physics/snapshots/matter-flavour'+suffix+'-source-record.json'
        digest=re.search(r'def sourceHash : String := "(sha256:[0-9a-f]+)"',(root/(module+'.lean')).read_text())[1]
        record=json.loads(raw(path,digest))
        [src]=[s for s in record['sources'] if s['source_id']=='PDG-2025-CKM-MATRIX']
        bindings.append((src['snapshot_path'],src['snapshot_hash']))
        for k,values in expected.items():
            assert values==[Fraction(src['rows'][k][f]) for f in ['value','lower_uncertainty','upper_uncertainty']]
        if suffix:
            assert record['custody']['development_target_already_known'] is True
            assert record['custody']['blind_forward_discovery_claimed'] is False
    assert bindings[0]==bindings[1]
    for k in ['VALIDATION-QUARK-CKM-003','MATTER-CKM-TERMINAL-004']:
        raw('claims/SFT-PHYS-'+k+'/execution.py')
    for name in ['laws','validation','terminal_ckm_execution','terminal_ckm_laws','terminal_ckm_validation']:
        raw('sft/physics/matter_flavour_'+name+'_v1.py')
    print('Both pinned CKM snapshots specify the same reference and all twelve input numbers.')

def check_output(data):
    keys=['sin_theta12','sin_theta23','sin_theta13','jarlskog']
    expected={(a,b,str(w),k) for a in ['true','false'] for b in ['true','false'] for w in (1,2,3) for k in keys}
    targets={};predictions={}
    for line in data.decode().splitlines():
        a,b,w,k,lo,hi,left,right,hit=line.split()
        expected.remove((a,b,w,k))
        p=tuple(map(Fraction,(lo,hi)));t=tuple(map(Fraction,(left,right)))
        assert p[0]<=p[1] and t[0]<=t[1]
        assert targets.setdefault((w,k),t)==t and predictions.setdefault((a,b,k),p)==p
        assert hit==str(max(p[0],t[0])<=min(p[1],t[1])).lower()
    assert not expected
    for a in ['true','false']:
        assert predictions[a,'true',keys[0]]==predictions[a,'false',keys[0]]
    for k in keys:
        for w in [1,2]:
            a,b=targets[str(w),k];c,d=targets[str(w+1),k]
            assert c<a<=b<d

def check_controls(data):
    # Check the comparator and actual validator separately. A rejection for
    # malformed input is never evidence of sensitivity to a changed overlap.
    rows=data.decode().splitlines()
    assert len(rows)==6
    for line,(name,version,hit,accept) in zip(rows,[
        ('registered','earlier',False,True),('registered','successor',True,True),
        ('0.04050','earlier',True,False),('0.04050','successor',True,True),
        ('0.06000','earlier',False,True),('0.06000','successor',False,False)]):
        n,v,b,result=line.split(' ',3)
        assert (n,v,b)==(name,version,str(hit).lower())
        if accept:assert result=='accepted'
        elif version=='earlier':assert result=='rejected complete CKM support/tension pattern changed'
        else:
            assert result.startswith('rejected terminal CKM complete comparison failed')
            assert "'s23_squared': False" in result and result.count('True')==3

if __name__=='__main__':
    import sys
    verify()
    if len(sys.argv)>1:
        fn=check_controls if '--controls' in sys.argv else check_output
        fn(sys.stdin.buffer.read() if sys.argv[-1]=='-' else Path(sys.argv[-1]).read_bytes())
