"""Render selected final pages for actual visual inspection; never self-approve QA."""
from pathlib import Path
import hashlib
import json
import subprocess

w = Path('work/pdf_review1250')
pdf = Path('work/turn1064_recovery/publication/SFT_PAPER.pdf')
bounds = json.loads((w / 'bounds_report.json').read_text())
assert bounds['pdf_sha256'] == hashlib.sha256(pdf.read_bytes()).hexdigest()
pages = json.loads((w / 'page_map.json').read_text())
selected = {1, 2, bounds['pages']}
for section in ['1', '473', '475', '1150', '1281', '1414', '1549', '1652', '1653']:
    selected.add(pages[section])
for item in json.loads((w / 'math_sizes.json').read_text()):
    if item['scale'] < 1:
        selected.add(pages[item['section'].removeprefix('s')])
for item in bounds['flags']:
    selected.add(item['page'])
    if item['page'] < bounds['pages']:
        selected.add(item['page'] + 1)
out = w / 'visual'
out.mkdir(exist_ok=True)
poppler = '/Users/dolltrading/.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin/pdftoppm'
for page in sorted(selected):
    subprocess.run([poppler, '-f', str(page), '-l', str(page), '-scale-to', '1400',
                    '-singlefile', '-png', str(pdf), str(out / f'page-{page}')], check=True)
plan = dict(status='AWAITING_VISUAL_INSPECTION', pdf_sha256=bounds['pdf_sha256'],
            pages=sorted(selected), images=[str((out / f'page-{p}.png').resolve()) for p in sorted(selected)])
(w / 'visual_inspection_plan.json').write_text(json.dumps(plan, indent=2) + '\n')
print(json.dumps(plan))
