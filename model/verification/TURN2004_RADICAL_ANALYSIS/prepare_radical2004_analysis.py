from pathlib import Path
import sys,json,hashlib,xml.etree.ElementTree as ET
from zipfile import ZipFile
from io import BytesIO
w=Path('work');stage=w/'pinned_radical2004';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from pypdf import PdfReader
from sft.chemistry import radical_reaction_network_validation_v1 as v
summary,checks=v.exact_analysis(stage)
(w/'radical2004_analysis_expected.json').write_text(json.dumps({'summary':summary,'checks':list(checks.items())},indent=2)+'\n')
pin=json.loads((w/'radical2004_source_pin.json').read_text());files=[]
for row in pin['files']:
 data=(stage/row['path']).read_bytes();assert hashlib.sha256(data).hexdigest()==row['sha256'];files.append(dict(path=row['path'],bytes=len(data),hash='sha256:'+row['sha256']))
xml=ET.parse(stage/v.NXML_PATH).getroot();tables=[]
for table in xml.findall('.//table-wrap'):
 tables.append(dict(caption=''.join(table.find('caption').itertext()),headers=[''.join(x.itertext()) for x in table.findall('.//thead//th')],rows=[[''.join(x.itertext()) for x in list(tr)] for tr in table.findall('.//tbody/tr')]))
with ZipFile(stage/v.SUPPLEMENT_PATH) as z:
 members=[x.filename for x in z.infolist()];payload=z.read(z.infolist()[0])
load=lambda p:json.loads((stage/p).read_text())
x=dict(files=files,preseal=load(v.AUTHORITIES[4][0]),analysis=load(v.ANALYSIS_PATH),inventory=load(v.INVENTORY_PATH),tables=tables,article_pages=[p.extract_text()or'' for p in PdfReader(stage/v.ARTICLE_PDF_PATH).pages],supplement_pages=[p.extract_text()or'' for p in PdfReader(BytesIO(payload)).pages],supplement_members=members,supplement_payload_hash='sha256:'+hashlib.sha256(payload).hexdigest(),chain_definition=load(v.AUTHORITIES[12][0]),initiation_definition=load(v.AUTHORITIES[13][0]),termination_definition=load(v.AUTHORITIES[14][0]),analysis_hash=v.ANALYSIS_HASH,inventory_hash=v.INVENTORY_HASH)
(w/'radical2004_analysis_input.json').write_text(json.dumps(x,ensure_ascii=False)+'\n');print('Original exact_analysis PASS',len(checks),'targets; raw extracted inputs retained')
