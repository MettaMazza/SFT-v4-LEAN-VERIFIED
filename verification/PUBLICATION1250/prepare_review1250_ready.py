"""Prepare the final review handoff after the immutable archive is verified."""
from pathlib import Path
import datetime
import fcntl
import hashlib
import json
import shutil

w = Path('work')
r = w / 'turn1064_recovery'
pub = r / 'publication'
archive = json.loads((w / 'release1250/review_archive_verified.json').read_text())
download = json.loads((w / 'release1250/review_archive_download.json').read_text())
qa = json.loads((pub / 'PDF_QA_1250.json').read_text())
index = json.loads((pub / 'RELEASE_INDEX.json').read_text())
assert archive['status'] == qa['status'] == 'PASS'
assert archive['commit'] == download['commit']
assert index['completed_entries'] == 1250
assert qa['pdf_sha256'] == hashlib.sha256((pub / 'SFT_PAPER.pdf').read_bytes()).hexdigest()
assert qa['manuscript_sha256'] == hashlib.sha256((r / 'ZENODO_PAPER_DRAFT.txt').read_bytes()).hexdigest()
shutil.copyfile(w / 'release1250/REVIEW_ARCHIVE_MANIFEST.json', pub / 'REVIEW_ARCHIVE_MANIFEST.json')
shutil.copyfile(w / 'release1250/review_archive_verified.json', pub / 'REVIEW_ARCHIVE_VERIFIED.json')
index.update(status='AUTHOR_REVIEW_READY', review_status='Full cumulative paper, PDF, metadata and immutable source archive verified; awaiting author review and publication approval',
             review_snapshot_commit=archive['commit'], source_archive_url=download['url'],
             source_archive_sha256=download['sha256'], source_archive_bytes=download['bytes'],
             source_archive_files=archive['files'], archive_manifest='publication/REVIEW_ARCHIVE_MANIFEST.json',
             archive_verification='publication/REVIEW_ARCHIVE_VERIFIED.json')
(pub / 'RELEASE_INDEX.json').write_text(json.dumps(index, indent=2) + '\n')
shutil.copyfile(pub / 'RELEASE_INDEX.json', pub / 'editions/0.6-review/RELEASE_INDEX.json')
with (pub / 'REVIEW_GUIDE.txt').open('a') as f:
    f.write('\nVERIFIED REVIEW SNAPSHOT\n' + archive['commit'] + '\nFull source and evidence archive: ' + download['url'] +
            '\nArchive SHA-256: ' + download['sha256'] + '\nEvery archived file matches the public Git tree. The archive manifest and this final handoff metadata are published alongside that immutable snapshot.\n')
now = datetime.datetime.now(datetime.timezone.utc).isoformat()
with (w / 'entry_registration.lock').open('a') as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    state = json.loads((r / 'CONTINUATION_STATE.json').read_text())
    state['publication1250_review_ready'] = dict(at=now, archive=archive, pdf_qa=qa,
        remaining='Push and verify final handoff metadata; then pause goal and provide review links. No Zenodo publication.')
    state['authorized_action'] = '1250 review package ready locally. Push and verify final handoff metadata, then pause for author review. Do not start1251 or publish Zenodo without explicit authorization.'
    (r / 'CONTINUATION_STATE.json').write_text(json.dumps(state, indent=2) + '\n')
    with (r / 'TIMELINE.txt').open('a') as f:
        f.write('\n1250 full release archive verification — ' + now + ' — Complete immutable review archive ' + archive['commit'] +
                ' verified against every public Git-tree blob with ZIP CRC and per-file SHA256 manifest. Full PDF/math/navigation/text-bound and selected visual checks passed. Prepared final review-ready metadata; next push/verify handoff, provide review links and pause. No Zenodo publication.\n')
paths = ['CONTINUATION_STATE.json', 'TIMELINE.txt'] + ['publication/' + x for x in
    ['RELEASE_INDEX.json', 'REVIEW_GUIDE.txt', 'REVIEW_ARCHIVE_MANIFEST.json', 'REVIEW_ARCHIVE_VERIFIED.json', 'editions/0.6-review/RELEASE_INDEX.json']]
manifest = []
for rel in paths:
    data = (r / rel).read_bytes()
    dest = w / 'review1250_ready_files' / rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(data)
    manifest.append(dict(path=rel, file=str(dest.resolve()), bytes=len(data),
        sha=hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()))
(w / 'review1250_ready_manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
print('Final review handoff prepared; remote verification and requested goal pause remain')
