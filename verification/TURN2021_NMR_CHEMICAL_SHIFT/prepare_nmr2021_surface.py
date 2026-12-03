from pathlib import Path
import sys,ast,json,hashlib,copy
w=Path('work');sys.path[:0]=[str((w/'radiochemical1122_pdf6142').resolve()),str((w/'accuracy1162_testdeps').resolve())]
from pypdf import PdfReader
from bs4 import BeautifulSoup
stage=w/'pinned_nmr2019';snap=stage/'experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1'
inventory=json.loads((snap/'source-inventory-v1.json').read_text());analysis=json.loads((snap/'complete-postseal-analysis-v1.json').read_text());extracted=[]
for row in inventory['sources']:
 p=stage/row['path'];kind=row['media_kind']
 extracted.append(dict(path=row['path'],pages=[p.extract_text()or''for p in PdfReader(p).pages]if kind=='pdf'else[],html=BeautifulSoup(p.read_bytes(),'html.parser').get_text('\n')if kind=='html'else''))
source=stage/'sft/chemistry/nmr_family_validation_v1.py';tree=ast.parse(source.read_text());nodes=[n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name in ['digest','canonical_digest','source_surface']];scope=dict(Path=Path,hashlib=hashlib,json=json,PdfReader=PdfReader,BeautifulSoup=BeautifulSoup);exec(compile(ast.Module(body=nodes,type_ignores=[]),str(source),'exec'),scope)
cases=[];expected=[]
def add(a):
 cases.append(dict(inventory=inventory,analysis=a,extracted=extracted))
 try:expected.append({'ok':list(scope['source_surface'](stage,a))})
 except Exception as e:expected.append({'error':str(e)})
add(analysis)
for key in ['complete_source_count','complete_pdf_page_count','complete_html_document_count','complete_extracted_character_count']:
 a=copy.deepcopy(analysis);a[key]+=1;add(a)
for row in inventory['sources']:
 a=copy.deepcopy(analysis);name=Path(row['path']).name;a['complete_source_reconstruction'][name]['byte_count']+=1;add(a)
for row in inventory['sources']:
 if row['media_kind']not in ['pdf','html']:continue
 a=copy.deepcopy(analysis);v=a['complete_source_reconstruction'][Path(row['path']).name]
 if row['media_kind']=='pdf':v['complete_page_vector'][0]['character_count']+=1
 else:v['complete_document_text']['character_count']+=1
 add(a)
(w/'nmr2021_surface_inputs.json').write_text(json.dumps(cases,ensure_ascii=False));(w/'nmr2021_surface_expected.json').write_text(json.dumps(expected,indent=2)+'\n');print('Cases',len(cases),'original',expected[0])
