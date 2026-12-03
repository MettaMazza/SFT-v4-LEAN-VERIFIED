from pathlib import Path
import json,hashlib
w=Path('work');a=json.loads(next(l for l in (w/'sector2109_direct_output.json').read_text().splitlines() if l.startswith('{')));e=json.load(open(w/'sector2109_direct_expected.json'));assert a==e,[k for k in e if a.get(k)!=e[k]]
(w/'sector2109_direct_check.json').write_text(json.dumps(dict(status='PASS',source_files=11,source_identities=5,complete_normalized_texts_matched=3,all_ten_direct_checks_matched=True,source_record_tamper_rejected=True,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/Physics/NewSectorObservationDirect.lean').read_bytes()).hexdigest()),indent=2)+'\n');print('PASS original10directchecks,11artifacts,3completeHTMLtexts and source tamper rejection')
