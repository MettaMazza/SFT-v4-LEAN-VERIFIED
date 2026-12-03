from pathlib import Path
import json,hashlib,xml.etree.ElementTree as ET
w=Path('work');stage=w/'pinned_raman2025';prior=json.loads((w/'raman2025_source_views_report.json').read_text());assert hashlib.sha256((w/'raman2025_source_views.json').read_bytes()).hexdigest()==prior['sha256'];shared=json.loads((w/'raman2025_source_views.json').read_text())
for row in shared['source_views']:assert 'sha256:'+hashlib.sha256((stage/row['path']).read_bytes()).hexdigest()==row['sha256']
prefix='experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/'
passages=[p.findtext('text')or''for p in ET.parse(stage/(prefix+'nlm-pash-phosphorescence-article.xml')).getroot().iter('passage')]
out=dict(source_views=shared['source_views'],xml_passage_texts=passages);p=Path('/Volumes/One Touch/SFT native runtime/phosphorescence2028_source_views.json');p.write_text(json.dumps(out,ensure_ascii=False));link=w/p.name
if not link.exists():link.symlink_to(p)
report=dict(status='PASS',scope='Original XML host-parser outputs; native filtering and comparisons remain required',output=str(p),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),source_artifacts=len(shared['source_views']),raw_passages=len(passages),nonempty_passages=sum(bool(x)for x in passages));(w/'phosphorescence2028_source_views_report.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
