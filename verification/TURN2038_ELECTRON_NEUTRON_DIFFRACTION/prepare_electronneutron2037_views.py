from pathlib import Path
import sys,json,hashlib
w=Path('work');stage=w/'pinned_analytical2029';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'accuracy1162_testdeps').resolve()));from pypdf import PdfReader
from bs4 import BeautifulSoup
base='experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/';rel=base+'nist-neutron-scattering-lengths-complete-list-via-www.html';raw=(stage/rel).read_bytes();soup=BeautifulSoup(raw,'html.parser');tags=soup.find_all(True);indices={id(x):i+1 for i,x in enumerate(tags)};nodes=[dict(tag=x.name,parent=indices.get(id(x.parent),0))for x in tags]
tables=soup.find_all('table');rows=sum(1 for table in tables for tr in table.find_all('tr')if tr.find_parent('table')is table);assert len(tables)==5 and rows==385
surfaces=[];identities=[dict(path=rel,sha256=hashlib.sha256(raw).hexdigest(),bytes=len(raw))]
for name in ['nist-electron-diffraction-database-report.pdf','nist-srm-676a-diffraction-standard.pdf']:
 p=stage/(base+name);pages=[page.extract_text()for page in PdfReader(p).pages];surfaces.append(dict(path=base+name,kind='pdf',pages=pages));identities.append(dict(path=base+name,sha256=hashlib.sha256(p.read_bytes()).hexdigest(),bytes=p.stat().st_size))
assert [len(x['pages'])for x in surfaces]==[6,7]
out=dict(html_nodes=nodes,surfaces=surfaces,source_identities=identities);target=Path('/Volumes/One Touch/SFT native runtime/electronneutron2037_source_views.json');target.write_text(json.dumps(out,ensure_ascii=False));link=w/'electronneutron2037_source_views.json'
if not link.exists():link.symlink_to(target)
assert link.resolve()==target
(w/'electronneutron2037_source_views_report.json').write_text(json.dumps(dict(status='PASS',all_tags=len(nodes),tables=len(tables),direct_rows=rows,pdf_pages=[6,7],source_identities=identities,view_sha256=hashlib.sha256(target.read_bytes()).hexdigest(),boundary='Original BeautifulSoup html.parser full tag/parent tree and original pypdf PDF pages; native analysis derives original nearest-table row and page-count checks'),indent=2)+'\n');print('Extracted',len(nodes),'tags;5tables/385directrows;6+7PDFpages',flush=True)
