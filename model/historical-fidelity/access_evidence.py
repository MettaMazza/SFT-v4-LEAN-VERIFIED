"""Bind the two distinct archived scans to their saved Lean output."""
from pathlib import Path
from fractions import Fraction
from math import gcd,lcm
import ast,json,re
h=Path(__file__).resolve().parent
src=h.parent/'publication/emergency/riemann-comparison/original-snapshots/SFT-v1/secondary_investigation'

def seeds(tree,name):
    [values]=[n.value.elts for n in ast.walk(tree) if isinstance(n,ast.Assign)
              and any(isinstance(t,ast.Name) and t.id==name for t in n.targets)]
    assert all(ast.unparse(x.func)=='Fraction' for x in values)
    return [str(Fraction(*(ast.literal_eval(a) for a in x.args))) for x in values]

def evidence():
    scans={}
    for rot,base,controls,matter in [(False,'mental_temporal_manipulation','c_states','m_states'),
                                    (True,'future_temporal_access','consciousness_states','matter_states')]:
        tree=ast.parse((src/(base+'.py')).read_text())
        findings=(src/(base+'_findings.md')).read_text()
        pairs={(c,m) for c in seeds(tree,controls) for m in seeds(tree,matter)}
        if rot:
            assert any(ast.unparse(n)=='bfs_reachable({c, m, ONE_frac}, max_depth=6)' for n in ast.walk(tree) if isinstance(n,ast.Call))
            published=re.findall(r'(?m)^\| (1/\d+) \| \d+ \| (\d+/\d+) \| 20 \| 20 \|',findings)
        else:
            assert any(ast.unparse(n.iter)=='range(1, 7)' for n in ast.walk(tree) if isinstance(n,ast.For))
            published=re.findall(r'(?m)^\| (1/\d+) \| (\d+/\d+) \| All 20 .*? \| None \|',findings)
        assert len(published)==len(pairs)==(12 if rot else 16) and set(published)==pairs
        for c,m in pairs:scans[c,m,rot,6]=base
    scans['1/7','3/8',True,8]='worked example'
    scans['1/7','3/31',True,8]='steering comparison'
    data=json.loads((h/'phase-comparison.json').read_text())['grids']
    lines=(h/'temporal.log').read_text().splitlines()
    raw=[s for s in lines if s.startswith('grid ')]
    assert len(raw)==len(data)==30
    for x,line in zip(data,raw):
        _,d,p,b,r,k,q,n,alone,past,depths=line.split(' ',10)
        assert r in ('true','false')
        key=('1/'+d,p+'/'+b,r=='true',int(k))
        assert key==(x['C'],x['M'],x['rotate'],x['depth'])
        x['source']=scans.pop(key)
        assert list(map(int,[q,n,alone,past]))==[x[t] for t in ['grid','reachable','future_without_C','past_hits']]
        assert int(q)==lcm(int(d),int(b))==int(n)
        assert gcd(gcd(int(q)//int(d),int(p)*(int(q)//int(b))),int(q))==1
        assert json.loads(depths)==x['minimum_depths'] and len(x['minimum_depths'])==20
        assert all(0<=t<=int(k) for t in x['minimum_depths']) and int(alone)==20
        assert int(past)==(5 if b=='31' else 0)
    assert not scans
    [trace]=[s for s in lines if s.startswith('steering ')]
    prefix,values=trace.split('#')
    assert prefix.split()==['steering','19','0','105','105','35','none']
    published=re.findall(r'(?m)^\| ([1-5]) \| \$\d+/31\$ \| \$(\d+)/217\$ .*YES',findings)
    assert [(int(i),int(a)) for i,a in published]==list(enumerate(json.loads(values)[1:6],1))
    return data

def verify():
    rows=evidence()
    assert rows==json.loads((h/'access-comparisons.json').read_text())
    print('Checked both source scans, two worked grids, 600 minimum depths and five published steering values.')

def expression_depth(text,seeds,rot):
    # Inspect the emitted tree only. The recreated Lean driver does arithmetic.
    arity={'Fold':1,'Take':2}
    if rot:arity['Rotate']=2
    def visit(node):
        if isinstance(node,ast.BinOp) and isinstance(node.op,ast.Div):
            assert isinstance(node.left,ast.Constant) and isinstance(node.right,ast.Constant)
            assert Fraction(node.left.value,node.right.value) in seeds
            return 0
        assert isinstance(node,ast.Call) and isinstance(node.func,ast.Name) and not node.keywords
        assert node.func.id in arity and len(node.args)==arity[node.func.id]
        return 1+max(visit(a) for a in node.args)
    return visit(ast.parse(text,mode='eval').body)

def check_paths(output):
    """Compare a fresh rational replay with the saved common-grid results."""
    lines=iter(output.decode().splitlines())
    for row in evidence():
        _,d,p,b,r,k,n,base=next(lines).split()
        assert _=='grid' and r in ('true','false')
        assert ('1/'+d,p+'/'+b,r=='true',int(k),int(n))==tuple(row[t] for t in ('C','M','rotate','depth','reachable'))
        assert 0<int(base)<=int(b)
        if (d,p,b,k)==('7','3','31','8'):assert int(base)==31
        plain={Fraction(1),Fraction(row['M'])}
        seeds=plain|{Fraction(row['C'])}
        for t,expected in enumerate(row['minimum_depths'],1):
            tag,i,value,depth,alone,expr,other=next(lines).split()
            assert tag=='future' and int(i)==t and int(depth)==expected
            assert 0<=int(alone)<=int(k) and 0<Fraction(value)<=1
            assert expression_depth(expr,seeds,row['rotate'])==int(depth)
            assert expression_depth(other,plain,row['rotate'])==int(alone)
        hits=set()
        for line in lines:
            if line=='end':break
            tag,i,value,depth,expr=line.split()
            assert tag=='past' and 1<=int(i)<=5 and 0<=int(depth)<=int(k)
            assert expression_depth(expr,seeds,row["rotate"])==int(depth)
            assert (i,value) not in hits
            hits.add((i,value))
        else:raise ValueError('unfinished grid')
        assert len(hits)==row['past_hits']
    assert next(lines,None) is None

if __name__=='__main__':
    import sys
    verify()
    if len(sys.argv)==2:check_paths(Path(sys.argv[1]).read_bytes())
