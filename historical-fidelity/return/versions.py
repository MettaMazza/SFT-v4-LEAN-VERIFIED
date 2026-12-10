"""Compare both admission generations under the same checks for every physics row."""
import hashlib
import io
import json
import zipfile


def digest(data):
    return 'sha256:' + hashlib.sha256(data).hexdigest()


def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':')).encode()


def changes(before, after):
    return sorted(key for key in before.keys() | after.keys()
                  if key not in before or key not in after or canonical(before[key]) != canonical(after[key]))


def check_receipt(claim, cert, receipt, expected):
    assert receipt['claim_id'] == cert['claim_id'] == claim
    assert receipt['model_admitted'] is True
    payload = dict(receipt)
    assert payload.pop('receipt_hash') == expected == digest(canonical(payload)), claim
    assert cert['engine_receipt_hash'] == expected, claim
    for key in ('derivation_seal_hash', 'external_validation_hash', 'empirical_validation_hash'):
        if key in cert:
            assert cert[key] == receipt[key], (claim, key)


def check_empirical(claim, data, receipt):
    payload = dict(data)
    assert payload.pop('claim_id') == claim
    assert payload['validated_seal_hash'] == receipt['derivation_seal_hash'], claim
    assert digest(canonical(payload)) == receipt['empirical_validation_hash'], claim
    return digest(canonical(payload['measurements']))


def compare(rows, coverage, raw):
    def read(path):
        return json.loads(raw(path))

    audit = read('audits/STALE_SOURCE_MANIFEST_CLEAN_READMISSION_2026-07-27.json')
    preservation = read('audits/PHYSICS_GRAND_LOCK_HISTORICAL_CERTIFICATE_PRESERVATION_2026-07-27.json')
    versions = {entry['claim_id']: entry for entry in preservation['certificates']}
    archive = raw(audit['pre_readmission_archive_zip'])
    assert digest(archive) == audit['pre_readmission_archive_zip_sha256']
    results = {}
    with zipfile.ZipFile(io.BytesIO(archive)) as old:
        for row in rows:
            claim = row['claim_id']
            current = coverage[claim]
            base = 'claims/' + claim + '/'
            cert = read(row['certificate_path'])
            receipt = read(row['receipt_path'])
            check_receipt(claim, cert, receipt, row['receipt_hash'])
            assert cert['engine_receipt_path'] == row['receipt_path'], claim
            assert cert['exact_result'] == row['exact_result'], claim
            changed = current['receipt_hash'] != row['receipt_hash']
            assert changed == (claim in versions), claim
            result = dict(frozen_receipt=row['receipt_hash'], registry_receipt=current['receipt_hash'],
                          registry_path=current['receipt_path'])
            results[claim] = result
            if not changed:
                assert current['receipt_path'] == row['receipt_path']
                if row['empirical']:
                    data = read(base+'empirical_validation.json')
                    result['measurement_hash'] = check_empirical(claim, data, receipt)
                    result['measurements'] = data['measurements']
                    result['validator_passed'] = data['passed']
                continue

            entry = versions[claim]
            path = entry['versioned_refreshed_certificate_path']
            original = old.read(row['certificate_path'])
            assert original == raw(row['certificate_path'])
            assert digest(original) == entry['historical_certificate_sha256']
            assert old.read(row['receipt_path']) == raw(row['receipt_path'])
            replacement = raw(path)
            assert digest(replacement) == entry['versioned_refreshed_certificate_sha256']
            revised = json.loads(replacement)
            admitted = read(current['receipt_path'])
            check_receipt(claim, revised, admitted, current['receipt_hash'])
            assert revised['engine_receipt_path'] == current['receipt_path']
            result.update(registry_certificate=path, certificate_changes=changes(cert, revised),
                          frozen_seal=receipt['derivation_seal_hash'], registry_seal=admitted['derivation_seal_hash'])
            result['artifact_changes'] = {}
            for field in ('registration', 'candidate_census', 'elimination_receipt', 'controls'):
                path = base + field + '.json'
                result['artifact_changes'][field] = changes(json.loads(old.read(path)), read(path))
            if row['empirical']:
                path = base + 'empirical_validation.json'
                before, after = json.loads(old.read(path)), read(path)
                result['frozen_measurement_hash'] = check_empirical(claim, before, receipt)
                result['measurement_hash'] = check_empirical(claim, after, admitted)
                result['measurements'] = before['measurements']
                result['validator_passed'] = before['passed']
                result['artifact_changes']['empirical_validation'] = changes(before, after)
                result['passed'] = [before['passed'], after['passed']]
    assert set(versions) <= results.keys()
    return dict(archive=audit['pre_readmission_archive_zip'], archive_sha256=digest(archive), claims=results)
