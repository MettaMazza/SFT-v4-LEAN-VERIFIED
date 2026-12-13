"""Transport the recorded survey inputs losslessly. Only Lean evaluates the test."""
from pathlib import Path
import argparse,collections,contextlib,gzip,hashlib,json,math,re,sqlite3,struct,tempfile,zipfile

here=Path(__file__).resolve().parent
record=json.loads((here/'survey.json').read_text())
caps=('North','South')
packed=here/'survey-columns.zip'
# Original FITS byte order. Five signed 32-bit integers and one binary32.
fields=('RUN','CAMCOL','FIELD','ID','IMATCH','Z')
fmt=struct.Struct('>iiiiif')

def digest(path):
    h=hashlib.sha256()
    with path.open('rb') as f:
        for chunk in iter(lambda:f.read(1<<20),b''):h.update(chunk)
    return h.hexdigest()

def header(f):
    cards={}
    while True:
        block=f.read(2880)
        if len(block)!=2880:raise ValueError('truncated FITS header')
        for i in range(0,2880,80):
            card=block[i:i+80].decode('ascii')
            key=card[:8].strip()
            if key=='END':return cards
            if card[8:10]=='= ':cards[key]=card[10:].split('/')[0].strip().strip("'").strip()

def extract(path,meta,out):
    if digest(path)!=meta['sha256']:raise ValueError(f'catalogue hash differs: {path}')
    with gzip.open(path) as f:
        assert header(f)['NAXIS']=='0'
        tab=header(f)
        assert tab['XTENSION']=='BINTABLE' and int(tab['NAXIS2'])==meta['rows']
        assert not any(k.startswith(('TZERO','TSCAL','TNULL')) for k in tab)
        size=0;offsets={}
        for i in range(1,int(tab['TFIELDS'])+1):
            n,t=re.fullmatch(r'(\d*)([AEIJD])',tab['TFORM'+str(i)]).groups()
            name=tab['TTYPE'+str(i)]
            if name in fields:
                assert name not in offsets and int(n or 1)==1 and t==('E' if name=='Z' else 'J')
                offsets[name]=size
            size+=int(n or 1)*dict(A=1,E=4,I=2,J=4,D=8)[t]
        assert size==int(tab['NAXIS1'])
        positions=[offsets[k] for k in fields]
        for _ in range(meta['rows']):
            row=f.read(size)
            if len(row)!=size:raise ValueError('truncated FITS table')
            out.write(b''.join(row[j:j+4] for j in positions))
        while f.read(1<<20):pass

def pack(directory):
    # Validate a temporary copy before replacing the derived column archive.
    with tempfile.TemporaryDirectory(dir=here) as tmp:
        path=Path(tmp)/packed.name
        with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED) as z:
            for cap,meta in zip(caps,record['catalogues']):
                info=zipfile.ZipInfo(cap+'.bin')
                info.compress_type=zipfile.ZIP_DEFLATED
                with z.open(info,'w') as out:extract(directory/(cap+'.full.gz'),meta,out)
        with tempfile.TemporaryDirectory() as work:restore(Path(work),path,False)
        path.replace(packed)

def restore(tmp,path=packed,write=True):
    if not __debug__:raise RuntimeError('Input verification requires assertions')
    pooled=hashlib.sha256();summary={}
    with contextlib.ExitStack() as stack:
        z=stack.enter_context(zipfile.ZipFile(path))
        assert z.namelist()==[c+'.bin' for c in caps]
        db=stack.enter_context(contextlib.closing(sqlite3.connect(tmp/'objects.sqlite')))
        db.execute('pragma cache_size=-4096')
        db.execute('create table objects (id blob primary key) without rowid')
        if write:all_out=stack.enter_context((tmp/'Pooled.txt').open('wb'))
        for cap,meta in zip(caps,record['catalogues']):
            assert meta['url'].endswith('_'+cap+'.fits.gz')
            counts=collections.Counter();part=hashlib.sha256();raw=hashlib.sha256()
            if write:out=stack.enter_context((tmp/(cap+'.txt')).open('wb'))
            with z.open(cap+'.bin') as f:
                for _ in range(meta['rows']):
                    row=f.read(fmt.size);raw.update(row)
                    *_,match,value=fmt.unpack(row)
                    counts['IMATCH_'+str(match)]+=1
                    if not math.isfinite(value):raise ValueError('nonfinite redshift')
                    if value<=0:
                        counts['nonpositive']+=1
                        continue
                    db.execute('insert into objects values (?)',(row[:16],))
                    n,d=value.as_integer_ratio()
                    assert (1<<149)%d==0
                    line=(str(n*((1<<149)//d))+'\n').encode()
                    pooled.update(line);part.update(line)
                    if write:all_out.write(line);out.write(line)
                    counts['included']+=1
                assert not f.read(1) and dict(counts)==meta['counts']
            summary[cap]=dict(rows=meta['rows'],included=counts['included'],columns_sha256=raw.hexdigest(),redshifts_sha256=part.hexdigest())
    if pooled.hexdigest()!=record['redshifts_sha256']:raise ValueError('original Lean input hash differs')
    return dict(columns=list(fields),encoding=fmt.format,regions=summary,pooled_sha256=pooled.hexdigest())

def verify(tmp,write=False):
    for line in (here/'regional-method.sha256').read_text().splitlines()+ (here.parent/'seam-method.sha256').read_text().splitlines():
        expected,name=line.split('  ',1)
        base=here.parent.parent if name.startswith('historical-fidelity/') else here.parent
        assert digest(base/name)==expected,name
    result=restore(tmp,write=write)
    assert result==json.loads((here/'survey-columns.json').read_text())
    print('Both survey regions reconstruct the original pooled input byte for byte.',flush=True)

def replay(lean,tmp):
    # Use the identical Lean evaluator and seed in all runs. Preserve the
    # original pooled receipt. Report both regional outputs even on a miss.
    regional=[]
    for name in ('Pooled',*caps):
        output=lean('--run',here.parent/'SeamSurvey.lean',tmp/(name+'.txt'))
        print(name,output.decode(),sep='\n',flush=True)
        if name=='Pooled' and output!=(here/'survey.log').read_bytes():
            raise ValueError('pooled result differs from the saved Lean output')
        if name!='Pooled':
            regional.append(describe(output,name))
    print('Both regions meet the follow-up criterion',all(regional),flush=True)
    return all(regional)

def describe(output,name):
    from fractions import Fraction
    lines=output.decode().splitlines()
    count=json.loads((here/'survey-columns.json').read_text())['regions'][name]['included']
    if len(lines)!=4 or not lines[0].startswith(f'rows={count} min='):
        raise ValueError(f'Unexpected {name} row count or output format')
    deltas=[]
    for line,c in zip(lines[1:3],['259921049894873','587401051968199']):
        m=re.fullmatch(r'centre=(\d+)/10\^15 narrow=(\d+) wide=(\d+) expected=(\d+/\d+)',line)
        assert m and m[1]==c and int(m[2])<=int(m[3])
        if Fraction(m[4])<=0:raise ValueError('Expected count must be positive')
        deltas.append(int(m[2])/Fraction(m[4])-1)
    result=re.fullmatch(r'exceedances=(\d+)/10000 passes=(true|false)',lines[3])
    assert result and int(result[1])<=10000 and (int(result[1])<100)==(result[2]=='true')
    print('Fractional excesses',*(f'{float(x):+.6%}' for x in deltas),
          'sum',f'{float(sum(deltas)):+.8f}','tail fraction',int(result[1])/10000,
          'both positive',all(x>0 for x in deltas),flush=True)
    return all(x>0 for x in deltas) and result[2]=='true'

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compare-fits',type=Path)
    parser.add_argument('--replay',action='store_true',help='Run the three Lean comparisons serially with the workspace memory guard and prepared imports')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        verify(Path(tmp),write=args.replay)
        if args.compare_fits:
            expected=json.loads((here/'survey-columns.json').read_text())['regions']
            for cap,meta in zip(caps,record['catalogues']):
                path=Path(tmp)/(cap+'.bin')
                with path.open('wb') as out:extract(args.compare_fits/(cap+'.full.gz'),meta,out)
                assert digest(path)==expected[cap]['columns_sha256']
            print('All retained columns match the two original FITS files.')

        if args.replay:
            import subprocess,sys,os
            def lean(*argv):
                return subprocess.check_output([sys.executable,here.parent/'slot.py',*argv],
                    env=dict(os.environ,SFT_SMALL_CHECK='0',LEAN_NUM_THREADS='1'))
            replay(lean,Path(tmp))
