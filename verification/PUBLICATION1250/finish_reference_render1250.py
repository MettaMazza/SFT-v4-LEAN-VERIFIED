"""Preserve the running render, then apply the prepared editorial references."""
from pathlib import Path
import hashlib
import json
import subprocess
import time

w = Path('work')
r = w / 'turn1064_recovery'
while True:
    process = subprocess.run(['ps', '-p', '20434', '-o', 'command='], capture_output=True, text=True)
    if 'work/render_review1250.py' not in process.stdout:
        break
    time.sleep(5)
assert '1250 review PDF assembled with stable contents' in (w / 'render_review1250.log').read_text(), 'Inspect the retained initial render result before proceeding'
change = json.loads((w / 'review1250_reference_amendment.json').read_text())
paper = r / 'ZENODO_PAPER_DRAFT.txt'
assert hashlib.sha256(paper.read_bytes()).hexdigest() == change['base_sha256']
amended = (w / 'review1250_reference_amended.txt').read_bytes()
assert hashlib.sha256(amended).hexdigest() == change['amended_sha256']
paper.write_bytes(amended)
change['status'] = 'APPLIED'
(w / 'review1250_reference_amendment.json').write_text(json.dumps(change, indent=2) + '\n')
with (w / 'render_review1250_final.log').open('w') as log:
    subprocess.run(['python3', 'work/render_review1250.py', '--code-commit',
                    'ab3dd424e2807cb38e756a10a9dfb87f958c380a'], stdout=log, stderr=subprocess.STDOUT, check=True)
poppler = '/Users/dolltrading/.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin/pdftotext'
subprocess.run([poppler, '-bbox-layout', str(r / 'publication/SFT_PAPER.pdf'),
                'work/pdf_review1250/allpages.html'], check=True)
subprocess.run(['python3', 'work/pdf_review1250/check_bounds.py'], check=True)
print('FINAL REFERENCE RENDER AND TEXT BOUNDS COMPLETE; VISUAL QA AND RELEASE BUNDLE REMAIN', flush=True)
