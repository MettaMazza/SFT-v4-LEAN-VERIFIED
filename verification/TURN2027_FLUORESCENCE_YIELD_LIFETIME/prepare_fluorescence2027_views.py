from pathlib import Path
import sys,json,hashlib
w=Path('work');stage=w/'pinned_raman2025';sys.path[:0]=['/Volumes/One Touch/SFT native runtime/raman2025_python',str((w/'selectivity2009_env/lib/python3.9/site-packages').resolve()),str((w/'radiochemical1122_pdf6142').resolve())]
from openpyxl import load_workbook
from pypdf import PdfReader
import pdfplumber
prior=json.loads((w/'raman2025_source_views_report.json').read_text());assert hashlib.sha256((w/'raman2025_source_views.json').read_bytes()).hexdigest()==prior['sha256'];shared=json.loads((w/'raman2025_source_views.json').read_text());prefix='experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/'
for row in shared['source_views']:assert 'sha256:'+hashlib.sha256((stage/row['path']).read_bytes()).hexdigest()==row['sha256']
wb=load_workbook(stage/(prefix+'nist-srm-2941a-product-linked-1.xlsx'),data_only=True,read_only=False,keep_vba=True);ws=wb['Data'];spectrum=[[str(ws.cell(i,j).value)for j in range(1,4)]for i in range(3,204)];wb.close();tables=[]
with pdfplumber.open(stage/(prefix+'iupac-photoluminescence-quantum-yield-2011.pdf'))as doc:
 for p,page in enumerate(doc.pages,1):
  for t,table in enumerate(page.extract_tables(),1):tables.append(dict(page=p,table_on_page=t,rows=[[cell if cell is not None else ''for cell in row]for row in table]))
lifetime_text=(PdfReader(stage/(prefix+'uc-fluorescence-lifetime-standards-2007.pdf')).pages[6].extract_text()or'');lines=lifetime_text.splitlines();out=dict(source_views=shared['source_views'],spectrum=spectrum,quantum_yield_tables=tables,lifetime_text=lifetime_text)
p=Path('/Volumes/One Touch/SFT native runtime/fluorescence2027_source_views.json');p.write_text(json.dumps(out,ensure_ascii=False));link=w/p.name
if not link.exists():link.symlink_to(p)
report=dict(status='PASS',scope='Original host-library extraction, native comparison remains required',output=str(p),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),source_artifacts=len(shared['source_views']),spectrum_rows=len(spectrum),tables=len(tables),lifetime_source_rows=len(lines[69:89]));(w/'fluorescence2027_source_views_report.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report),flush=True)
