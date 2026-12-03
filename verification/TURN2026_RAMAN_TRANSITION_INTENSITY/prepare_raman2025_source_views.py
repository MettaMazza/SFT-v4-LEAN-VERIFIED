from pathlib import Path
import sys,json,hashlib
w=Path('work');stage=w/'pinned_raman2025';sys.path[:0]=['/Volumes/One Touch/SFT native runtime/raman2025_python',str((w/'selectivity2009_env/lib/python3.9/site-packages').resolve()),str((w/'radiochemical1122_pdf6142').resolve())]
from openpyxl import load_workbook
from pypdf import PdfReader
import pdfplumber,xml.etree.ElementTree as ET
prefix='experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/'
analysis=json.loads((stage/(prefix+'complete-postseal-analysis-v1.json')).read_text());inventory=json.loads((stage/(prefix+'source-inventory-v1.json')).read_text());views=[]
for source in inventory['sources']:
 p=stage/source['path'];data=p.read_bytes();assert len(data)==source['byte_count']and 'sha256:'+hashlib.sha256(data).hexdigest()==source['sha256'];kind=source['media_kind'];v=dict(path=source['path'],kind=kind,bytes=len(data),sha256=source['sha256'])
 if kind=='pdf':v['pdf_pages']=len(PdfReader(p).pages)
 elif kind in ['bioc-xml','pmc-oa-package-unavailable']:ET.fromstring(data);v['xml_parsed']=True
 elif kind=='linked-certified-workbook':wb=load_workbook(p,data_only=True,read_only=True,keep_vba=True);v['workbook_opened']=True;wb.close()
 elif kind!='html':raise ValueError(kind)
 views.append(v)
wb=load_workbook(stage/(prefix+'nist-srm-2242a-product-linked-1.xlsx'),data_only=True,read_only=False);ws=wb['SRM 2242a Model']
# Preserve the Python source's exact cell values/str conversion and float adapter input.
worksheet_rows=[dict(sheet_row=i,shift_token=str(ws.cell(i,11).value),shift_float=float(ws.cell(i,11).value),curve_tokens=[str(ws.cell(i,j).value)for j in range(12,17)],curve_floats=[float(ws.cell(i,j).value)for j in range(12,17)])for i in range(4,390)]
coefficients=[[float(ws.cell(i,j).value)for i in range(4,10)]for j in range(2,7)];wb.close()
with pdfplumber.open(stage/(prefix+'nist-srm-2241-certificate.pdf'))as doc:table=doc.pages[1].extract_tables()[0]
out=dict(analysis=analysis,inventory=inventory,source_views=views,worksheet_rows=worksheet_rows,coefficient_columns=coefficients,pdf_source_table=table)
p=Path('/Volumes/One Touch/SFT native runtime/raman2025_source_views.json');p.write_text(json.dumps(out,ensure_ascii=False));local=w/p.name
if not local.exists():local.symlink_to(p)
report=dict(status='PASS',scope='Original host-library source extraction only; native reconstruction and comparison still required',source_artifacts=len(views),worksheet_rows=len(worksheet_rows),curve_values=sum(len(x['curve_tokens'])for x in worksheet_rows),coefficient_columns=len(coefficients),pdf_table_rows=len(table),output=str(p),sha256=hashlib.sha256(p.read_bytes()).hexdigest())
(w/'raman2025_source_views_report.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report),flush=True)
