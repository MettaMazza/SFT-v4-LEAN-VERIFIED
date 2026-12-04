from pathlib import Path
import sys,json,time,subprocess,unicodedata
w=Path('work');root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str(root/'sft/chemistry')]+list(sft.chemistry.__path__)
from sft.chemistry.smithium_return_external_v1 import _normalize
base=root/'evidence/external/chemistry/smithium_2026-07-28';files=[base/n for n in ['iupac_superheavy_discovery_2018.txt','iupac_periodic_table.html','nist_atomic_spectroscopy.html']]
cases=['','<>','<x>A</x>','&alpha; &Delta; &ge; &plusmn;','Á','ﬁ','각','à̕','́a','＜tag＞','≥αΔ±−–—'];normal=[_normalize(p.read_text())for p in files];expected=dict(normalized=normal,folded=[s.casefold()for s in normal],cases=[_normalize(s)for s in cases],nfkc_cases=[unicodedata.normalize('NFKC',s)for s in cases]);(w/'smithium2119_text_expected.json').write_text(json.dumps(expected,ensure_ascii=False)+'\n')
p=w/'smithium2119_text_program_native_build.json'
while not p.exists():time.sleep(3)
r=json.loads(p.read_text());assert r['status']=='PASS'
with (w/'smithium2119_text_output.json').open('w')as out,(w/'smithium2119_text_run.log').open('w')as err:
 subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],*map(str,files)],stdout=out,stderr=err,check=True)
actual=json.loads((w/'smithium2119_text_output.json').read_text());assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]]
(w/'smithium2119_text_report.json').write_text(json.dumps(dict(status='PASS',all_three_full_source_normalizations=True,all_three_full_casefolds=True,regression_cases=len(cases),unicode_version=unicodedata.unidata_version),indent=2)+'\n');print('PASS three complete source texts and all11 normalization regressions')
