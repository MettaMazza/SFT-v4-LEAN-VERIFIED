"""Recover every record in source order with independently verified certificate bytes."""
import argparse,json,hashlib,subprocess as sp,os,re,zipfile
from fractions import Fraction
from pathlib import Path as P
from versions import compare
from git_evidence import verify_paths
import parent_manifests
os.chdir(P(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Census verification requires Python assertions')
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('output',type=P)
mode=parser.add_mutually_exclusive_group()
mode.add_argument('--export',type=P)
mode.add_argument('--offline',type=P)
args=parser.parse_args()
pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
if args.offline:
 bundle=zipfile.ZipFile(args.offline)
 assert bundle.read('commit').decode()==pin
 paths=set(bundle.namelist())
 assert len(paths)==len(bundle.namelist())
 paths={p for p in paths if not p.startswith('git/')} - {'commit','registry.json','recurrence-manifests.json',parent_manifests.member}
 trees=verify_paths(pin,paths,bundle)
 print(len(paths),'archived source files verified through',trees,'Git trees and commit',pin)
else:
 assert json.loads(P('../adverse-review/screen.json').read_text())['pin']==pin
 git=sp.Popen(['git','-C','../../../ernos-labs-sft-platform','cat-file','--batch'],stdin=sp.PIPE,stdout=sp.PIPE)
if args.export:
 exported=set()
 bundle=zipfile.ZipFile(args.export,'w',zipfile.ZIP_DEFLATED)
 bundle.writestr('commit',pin)
def git_object(query,kind):
 git.stdin.write((query+'\n').encode());git.stdin.flush()
 head=git.stdout.readline().split()
 assert head[1]==kind.encode(),query
 b=git.stdout.read(int(head[2]));assert git.stdout.read(1)==b'\n'
 return b
def raw(p,sha=None):
 if args.offline:
  b=bundle.read(p)
 else:
  b=git_object(pin+':'+p,'blob')
  if args.export and p not in exported:
   bundle.writestr(p,b)
   exported.add(p)
 if sha:assert 'sha256:'+hashlib.sha256(b).hexdigest()==sha,p
 return b
def read(p,sha=None):
 return json.loads(raw(p,sha))
def check_interval_inputs():
 root=P('../../SFT/Physics')
 def snapshot(module):
  source=(root/(module+'.lean')).read_text()
  path=re.search(r'def sourcePath : String := "([^"]+)"',source)[1]
  digest=re.search(r'sha256:[0-9a-f]{64}',source)[0]
  return read(path,digest)
 radius=snapshot('ProtonRadiusRecords')['registered_target']
 stellar=snapshot('StellarObservationRecords')['sources'][3]['rows']['baryonic_tully_fisher']
 source=(root/'HistoricalIntervals.lean').read_text()
 def check(name,*values):
  body=re.search(r'^def '+name+r' := (.*?)(?=^(?:def |theorem |end ))',source,re.M|re.S)[1]
  actual=[Fraction(int(n),int(d)) for n,d in re.findall(r'normalize (\d+) (\d+)',body)]
  assert actual==list(map(Fraction,values)),name
 def interval(name,row):
  check(name,row['value_fm'],row['standard_uncertainty_fm'])
 interval('scale',radius['dimension_scale'])
 rows={r['row_id']:r for r in radius['current_radius_rows']+radius['historical_adverse_rows']}
 interval('electronic',rows['electronic-hydrogen-2S-6P-2026'])
 interval('muonic',rows['muonic-hydrogen-current-reference'])
 interval('current',rows['codata-2022-global-adjustment'])
 interval('historical',rows['codata-2014-global-adjustment'])
 prad=rows['PRad-electron-proton-scattering-2019']
 check('scatteringCentre',prad['value_fm'])
 check('statistical',prad['statistical_uncertainty_fm'])
 check('systematic',prad['systematic_uncertainty_fm'])
 check('centralSlope',stellar['reported_central_slope'],stellar['reported_central_slope_uncertainty'])
 check('fullSlope',*stellar['reported_systematic_slope_interval'])
check_interval_inputs()
import selection
selection.check_sources(raw)
import helium_sources
helium_sources.verify(raw)
import thermal_pair
thermal_pair.verify(raw)
if args.offline:thermal_pair.changed_sources(raw)
import regge_sources
regge_sources.verify(raw)
if args.offline:regge_sources.changed_sources(raw)
import cosmic_sources
cosmic_sources.verify(raw)
if args.offline:cosmic_sources.changed_sources(raw)
import common_sources
common_sources.saved_checks(raw,common_sources.verify(raw))
if args.offline:common_sources.changed_sources(raw)
import loop_sources
loop_sources.verify(raw)
import proton_sources
proton_sources.verify(raw)
import majorana_sources
majorana_sources.verify(raw)
import weak_sources
weak_sources.verify(raw)
import critical_sources
critical_sources.verify(raw)
import successors
successors.verify(raw,(lambda oid,kind:bundle.read("git/"+oid)) if args.offline else git_object)
selection.verify()
g=read('experiments/external_sources/physics/snapshots/physics-grand-lock-empirical-reconciliation-record.json','sha256:e233cd761aa874893d2c2a4e2b09f071297aee1204d531fce3d93429948177a3')
rows=read(g['prelock_input_path'],g['prelock_input_sha256'])['physics_claims']
assert len(rows)==len({r['claim_id'] for r in rows})==347
assert [r['claim_id'] for r in rows]==g['physics_claim_ids']
out=[]
if args.offline:
 coverage=json.loads(bundle.read('registry.json'))
else:
 coverage={r['claim_id']:r for r in json.loads(P('../../COVERAGE.json').read_text())['claims']}
if args.export:
 fields=('model_admitted','receipt_path','receipt_hash')
 selected={k:{f:coverage[k][f] for f in fields} for k in g['physics_claim_ids']}
 bundle.writestr('registry.json',json.dumps(selected,sort_keys=True))
seals={}
for r in rows:
 c=read(r['certificate_path'],r['certificate_sha256'])
 read(r['receipt_path'],r['receipt_file_sha256'])
 read('claims/'+r['claim_id']+'/registration.json',r['registration_sha256'])
 if 'PROTON-ELECTRON' in r['claim_id']:
  k=r['claim_id']
  assert coverage[k]['model_admitted']
  seals[k]={}
  for version,path,expected in [('frozen',r['receipt_path'],r['receipt_hash']),('coverage',coverage[k]['receipt_path'],coverage[k]['receipt_hash'])]:
   cp=r['certificate_path'] if path==r['receipt_path'] else 'claims/'+k+'/certificate.source-manifest-readmission-2026-07-27.json'
   cert=read(cp);receipt=read(path)
   assert receipt['claim_id']==k and receipt['model_admitted'] and receipt['receipt_hash']==expected
   assert cert['derivation_seal_hash']==receipt['derivation_seal_hash']
   assert all(cert.get(f)==c.get(f) for f in ['exact_result','falsification_condition'])
   seals[k][version]=dict(seal=cert['derivation_seal_hash'],admitted=True,receipt=path,certificate=cp)
 out.append(dict(record=r,condition=c.get('falsification_condition')))
versions=compare(rows,coverage,raw)
import label_sources
label_sources.verify(raw,versions,rows)
import other_sources
other_sources.verify(raw,versions)
import remaining_sources
remaining_sources.verify(raw,versions,rows)
import formal_sources
formal_sources.verify(raw,versions,rows)
import demon_sources
demon_sources.verify(raw,rows)
import host_sources
host_sources.verify(raw)
import measurement_sources
measurement_sources.verify(raw)
import reconciliation
reconciliation.verify(raw,versions)
import parent_review
parent_review.verify(raw)
parent_manifests.verify(raw,None if args.offline else git_object,bundle if args.offline or args.export else None,bool(args.export))
if args.export:
 provenance=json.loads(P('../provenance.json').read_text())
 assert provenance['commit']==pin
 bundle.writestr('recurrence-manifests.json',json.dumps(provenance['work'],sort_keys=True))
 for claim,binding in provenance['work'].items():
  for item in binding['manifest']:raw(item['path'],item['content_hash'])
  raw(binding['validator'])
  base='claims/'+claim+'/'
  for name in ('candidate_census','elimination_receipt','controls','registration'):
   raw(base+name+'.json')
  raw(read(base+'certificate.json')['engine_receipt_path'])
 verify_paths(pin,exported,bundle,git_object)
if not args.offline:
 git.stdin.close();assert git.wait()==0
if args.export or args.offline:bundle.close()
assert len(seals)==3 and all(len({r[v]['seal'] for r in seals.values()})==3 for v in ['frozen','coverage'])
P(str(args.output)+'.seals').write_text(json.dumps(seals,indent=2)+'\n')
P(str(args.output)+'.versions').write_text(json.dumps(dict(commit=pin,**versions),indent=2)+'\n')
args.output.write_text(''.join(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n' for x in out))
