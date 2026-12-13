"""Compare saved Lean outputs and the source table without running an archived engine."""
from pathlib import Path
from fractions import Fraction
import json,re

def comparisons():
    h=Path(__file__).resolve().parent
    src=h.parent/'publication/emergency/riemann-comparison/original-snapshots/SFT-v1/secondary_investigation'
    table={}
    for d,p,b,t,r in re.findall(r'\| 1/(\d+) \| (\d+)/(\d+) \| (FAILED|\d+) \| (FAILED|\d+) \|',
                              (src/'consciousness_matter_coupling_findings.md').read_text()):
        for op,value in [('take',t),('rotate',r)]:
            key=(d,p,b,op)
            assert key not in table
            table[key]=value
    rational={}
    for line in (h/'rational.log').read_text().splitlines():
        fields=line.split()
        key=tuple(fields[:4])
        assert key not in rational
        rational[key]=fields[4:]
    assert rational.pop(('7','3','31','rotate'))==['0','105','105','none']
    traces={}
    for line in (h/'temporal.log').read_text().splitlines():
        if line.startswith('trajectory '):
            _,d,p,b,q,op,w,a,j,m,n,c,t=line.split(' ',12)
            key=(d,p,b,op)
            assert key not in traces and t.startswith('#')
            traces[key]=(int(q),w,a,j,m,n,c,json.loads(t[1:]))
    rows=[]
    for old in json.loads((h/'phase-comparison.json').read_text())['trajectories']:
        d=old['C'].split('/')[1]
        p,b=old['M'].split('/')
        op=old['operation']
        key=(d,p,b,op)
        q,w,a,j,m,n,c,t=traces[key]
        base=traces[d,p,b,'plain']
        assert q==base[0] and Fraction(t[0],q)==Fraction(old['M'])==Fraction(base[-1][0],q)
        assert table.pop(key)==w==old['reported']==old['window'] and old['matches']
        stopped=c!='none'
        assert stopped==(w=='FAILED')
        if stopped:
            assert op=='take' and 0<=int(c)<50 and len(t)==min(11,int(c)+1)
        else:
            assert len(t)==11 and int(m)>0
        cycle=[None]*4 if stopped else list(map(int,[a,j,m,n]))
        assert cycle==[old[k] for k in ('first_cycle_index','joint_period','matter_period','distinct_in_cycle')]
        assert old['collision']==(int(c) if stopped else None)
        assert rational.pop(key)==[str(x).lower() for x in cycle[:3]]+[c]
        i=next(i for i,(x,y) in enumerate(zip(base[-1],t)) if x!=y)
        rows.append(dict(**old,plain_window=int(base[1]),altered=None if stopped else True,
                         first_difference=i,plain_value=str(Fraction(base[-1][i],q)),
                         coupled_value=str(Fraction(t[i],q))))
    assert not table and not rational and len(rows)==70 and len(traces)==105
    assert sum(x['altered'] is True for x in rows)==52
    assert sum(x['altered'] and str(x['matter_period'])!=x['window'] or False for x in rows)==50
    return rows

def verify():
    path=Path(__file__).with_name('coupling-comparisons.json')
    assert json.loads(path.read_text())==comparisons()
    print('Checked 70 archived coupling outcomes, including 52 trajectory differences and 18 equality stops.')

def check_lists(output):
    expected={(x['C'],x['M'],x['operation']):x for x in comparisons()}
    for line in output.decode().splitlines():
        d,p,b,op,plain,changed,count,stop,i,q,a,z=line.split()
        row=expected.pop(('1/'+d,p+'/'+b,op))
        assert changed==('unset' if row['altered'] is None else 'true')
        assert (int(plain),count,stop)==(row['plain_window'],row['reported'],str(row['collision']).lower())
        assert int(i)==row['first_difference']
        assert [str(Fraction(int(v),int(q))) for v in (a,z)]==[row['plain_value'],row['coupled_value']]
    assert not expected

if __name__=='__main__':
    import sys
    verify()
    if len(sys.argv)==2:
        check_lists(Path(sys.argv[1]).read_bytes())
