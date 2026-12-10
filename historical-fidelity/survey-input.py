"""Losslessly extract the published BOSS galaxy redshift column. Lean performs the test."""
import gzip,struct,hashlib,json,re,sys,collections
from pathlib import Path as P
root=P(sys.argv[1])
def header(f):
 d={}
 while True:
  block=f.read(2880)
  assert len(block)==2880
  for i in range(0,2880,80):
   card=block[i:i+80].decode('ascii')
   key=card[:8].strip()
   if key=='END':return d
   if card[8:10]=='= ':d[key]=card[10:].split('/')[0].strip().strip("'").strip()
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for b in iter(lambda:f.read(1048576),b''):h.update(b)
 return h.hexdigest()
seen=set();meta=[]
with (root/'redshifts.txt').open('w') as dest:
 for cap in ['North','South']:
  p=root/(cap+'.full.gz')
  counts=collections.Counter()
  with gzip.open(p) as f:
   assert header(f)['NAXIS']=='0'
   d=header(f);assert d['XTENSION']=='BINTABLE'
   fields={};size=0
   for i in range(1,int(d['TFIELDS'])+1):
    t=d['TFORM'+str(i)]
    n,k=re.fullmatch(r'(\d*)([AEIJD])',t).groups()
    fields[d['TTYPE'+str(i)]]=(size,t)
    size+=int(n or 1)*dict(A=1,E=4,I=2,J=4,D=8)[k]
   assert size==int(d['NAXIS1'])
   assert all(not k.startswith(('TZERO','TSCAL','TNULL')) for k in d)
   assert fields['Z'][1]=='E'
   def integer(k):
    offset,t=fields[k];assert t=='J'
    return struct.unpack_from('>i',row,offset)[0]
   for _ in range(int(d['NAXIS2'])):
    row=f.read(size);assert len(row)==size
    match=integer('IMATCH')
    counts['IMATCH_'+str(match)]+=1
    z=struct.unpack_from('>f',row,fields['Z'][0])[0]
    a,b=z.as_integer_ratio()
    if a<=0:counts['nonpositive']+=1;continue
    key=tuple(integer(k) for k in ['RUN','CAMCOL','FIELD','ID'])
    assert key not in seen,('repeated photometric object',key)
    seen.add(key)
    assert (1<<149)%b==0
    print(a*((1<<149)//b),file=dest)
    counts['included']+=1
   while f.read(1048576):pass
  meta.append(dict(url='https://data.sdss.org/sas/dr12/boss/lss/galaxy_DR12v5_CMASSLOWZTOT_'+cap+'.fits.gz',sha256=digest(p),rows=int(d['NAXIS2']),counts=dict(counts)))
print(json.dumps(dict(catalogues=meta,redshifts_sha256=digest(root/'redshifts.txt')),indent=2))
