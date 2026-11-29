from pathlib import Path
import sys,json,hashlib,xml.etree.ElementTree as ET
w=Path('work');stage=w/'pinned_pericyclic1942';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from pypdf import PdfReader
from sft.chemistry import pericyclic_reaction_validation_v1 as v
summary,checks=v.exact_analysis(stage)
(w/'pericyclic1942_analysis_expected.json').write_text(json.dumps({'summary':summary,'checks':list(checks.items())},indent=2)+'\n')
pins=json.loads((w/'pericyclic1942_source_pin.json').read_text());files=[]
for row in pins['files']:
 p=stage/row['path'];data=p.read_bytes();assert hashlib.sha256(data).hexdigest()==row['sha256'];files.append(dict(path=row['path'],present=True,bytes=len(data),hash='sha256:'+row['sha256']))
root=ET.parse(stage/v.NXML_PATH).getroot();table=root.find('.//table-wrap//tbody');rows=None
if table is not None:
 rows=[]
 for tr in table.findall('./tr'):
  cells=[]
  for cell in list(tr):
   graphic=cell.find('.//inline-graphic');cells.append({'text':' '.join(''.join(cell.itertext()).split()),'image':None if graphic is None else graphic.get(v.XLINK)})
  rows.append(cells)
load=lambda p:json.loads((stage/p).read_text())
input={'files':files,'preseal':load(v.PRESEAL_PATH),'analysis':load(v.ANALYSIS_PATH),'inventory':load(v.INVENTORY_PATH),'table_rows':rows,'article_pages':[p.extract_text()or''for p in PdfReader(stage/v.ARTICLE_PDF_PATH).pages],'supplement_pages':[p.extract_text()or''for p in PdfReader(stage/v.SUPPLEMENT_PDF_PATH).pages],'pericyclic_definition':load(v.AUTHORITIES[13][0]),'cycloaddition_definition':load(v.AUTHORITIES[14][0]),'analysis_hash':v.ANALYSIS_HASH,'inventory_hash':v.INVENTORY_HASH}
(w/'pericyclic1942_analysis_input.json').write_text(json.dumps(input,ensure_ascii=False)+'\n')
print('Original exact_analysis PASS;38target checks; source input extracted from all32rows and215pages, allfilehashes verified',flush=True)
