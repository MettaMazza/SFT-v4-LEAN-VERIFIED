"""Check both recurrence implementations against the archived admissions."""
from pathlib import Path
import hashlib
import json
import zipfile

from compare_vacuum import compare, digest
from vocabulary import extract

root = Path(__file__).resolve().parent
programs = {
    'WORK_CYCLE': 'VacuumRecurrenceWorkProgram.lean',
    'BOUNDARY': 'VacuumRecurrenceBoundaryProgram.lean',
    'SPEC': 'VacuumRecurrenceProtocolProgram.lean',
}


def file_hash(data):
    return 'sha256:' + hashlib.sha256(data).hexdigest()


def historical(spec, binding, cert, receipt, records, raw):
    """Bind saved output to archived bytes. No source program is executed."""
    import ast, itertools
    claim = spec['id']
    tag = spec['tag']
    eng = tag == 'SPEC'
    stem = programs[tag].removesuffix('Program.lean')
    prior = json.loads((root / 'vacuum-comparison.json').read_text())
    saved = json.loads((root / (stem + '.verified.json')).read_text())
    assert saved['claim'] == claim and saved['commit'] == prior['commit'] == '76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
    old = prior['claims'][claim]
    names = [line.split()[-1] for line in (root / (stem+'Audit.lean')).read_text().splitlines()
             if line.startswith('#print axioms ')]
    assert len(set(names)) == len(names) == saved['clean_declarations']
    log = (root / (stem+'.axioms')).read_text().splitlines()
    assert log == [f"'{n}' does not depend on any axioms" for n in names]
    folder = 'SFT/EngineeringTranslation/' if eng else 'SFT/Physics/'
    files = [folder+stem+'Entry'+suffix+'.lean' for suffix in ('Witnesses','Grammar','Controls','Evidence')]
    files += ['historical-fidelity/'+stem+suffix+'.lean' for suffix in ('Audit','Program')]
    assert saved['files'] == {p:hashlib.sha256((root.parent/p).read_bytes()).hexdigest() for p in files}
    paths = {i['path'] for i in binding['manifest']}
    wrapper = binding['wrapper']
    assert wrapper == 'claims/'+claim+'/execution.py' and wrapper in paths
    assert cert.get('execution_file') in (None,wrapper)
    tree = ast.parse(raw(wrapper))
    imports = {alias.asname or alias.name:(node.module.replace('.','/')+'.py',alias.name)
               for node in tree.body if isinstance(node,ast.ImportFrom) for alias in node.names}
    execution, function = imports['_build']
    assert function == 'build_execution' and execution in paths
    selector = '' if eng else tag+'_ID'
    call = '_build(root, '+(selector+', ' if selector else '')+'Path(__file__).resolve())'
    functions = [n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='build_execution']
    assert len(functions)==1 and len(functions[0].body)==1
    assert ast.dump(functions[0].body[0]) == ast.dump(ast.parse('return '+call).body[0])
    if selector:
        law, symbol = imports[selector]
        assert law in paths and symbol == selector
        assert [ast.literal_eval(n.value) for n in ast.parse(raw(law)).body if isinstance(n,ast.Assign)
                and any(isinstance(t,ast.Name) and t.id==symbol for t in n.targets)] == [claim]
    reg = json.loads(raw('claims/'+claim+'/registration.json'))
    registration = dict(claim_id=claim,title=spec['title'],statement=spec['statement'],
        branch='engineering_translation' if eng else 'physics',dependencies=spec['dependencies'],
        evidence_mode='formal',root_theorems=['SFT-ROOT-THERE-IS-NO-NOTHING'],axioms=[],
        free_parameters=[],provenance=['forward_forcing'],source_hash=spec['source'])
    for key in ('claim_id','title','branch','dependencies'):
        assert digest(reg[key]) == digest(registration[key]),key
    assert reg['provenance_classes']==registration['provenance']
    assert {k:digest(v) for k,v in records.items()} == old['record_hashes']
    census = dict(records['candidate_census'])
    assert census.pop('claim_id') == claim
    elim = records['elimination_receipt']
    controls = records['controls']['controls']
    ids = ['__'.join(x) for x in itertools.product(*spec['validator_domains'])]
    assert len(set(ids)) == len(ids) == saved['candidates'] == old['candidates'] == 256
    assert [r['candidate_id'] for r in census['candidates']] == ids
    assert [r['candidate_id'] for r in elim['decisions']] == ids
    assert all(r['survives'] is (i==255) for i,r in enumerate(elim['decisions']))
    assert len(controls)==saved['controls']==old['controls']==4 and all(r['passed'] is True for r in controls)
    assert sorted(r['kind'] for r in controls)==['boundary','false_premise','tampered_artifact','tampered_source']
    payload = dict(engine_id=receipt['engine_id'],registration=registration,census=census,
                       decisions=elim['decisions'],closure=elim['closure'],controls=controls)
    seal = digest(payload)
    alternate = digest(dict(payload,registration=dict(registration,statement=reg['statement'])))
    assert alternate != seal
    check = old['validation']
    ext = check['external']
    assert check['id']==claim and ext['passed'] is True
    assert seal==saved['seal']==check['seal']==ext['validated_seal_hash']==cert['derivation_seal_hash']==receipt['derivation_seal_hash']
    assert digest(ext)==check['external_hash']==cert['external_validation_hash']==receipt['external_validation_hash']
    assert ext['certificate_hash']==cert['independent_certificate_hash']
    assert ext['implementation_hash']==spec['implementation']
    assert old['receipt']==cert['engine_receipt_hash']==digest(receipt)
    assert check['adverses_rejected']==6
    return dict(claim=claim,registered_statement=reg['statement'],sealed_statement=registration['statement'],
                seal_if_registration_text_substituted=alternate,wrapper=wrapper,execution=execution,call=call,survivor=ids[-1],
                candidates=len(ids),controls=len(controls),seal=seal,receipt=old['receipt'],
                saved_clean_declarations=len(names),saved_negative_checks=6,fresh_lean_execution=False)


def verify(lean=None, tmp=None, *, inputs=None, capture=False):
    if not __debug__:
        raise RuntimeError('Verification requires Python assertions')
    specs = json.loads((root / 'vocabulary.json').read_text())
    with zipfile.ZipFile(inputs or root / 'return/inputs.zip') as archive:
        def get(path):
            return json.loads(archive.read(path))

        work = get('recurrence-manifests.json')
        paths = set(archive.namelist())
        recovered = extract(work, archive.read, paths.issuperset)
        assert json.dumps(recovered, sort_keys=True) == json.dumps(specs, sort_keys=True)
        assert {s['id'] for s in specs} == work.keys()
        assert {s['tag'] for s in specs} == programs.keys()
        rows = []
        evidence = []
        for spec in specs:
            claim = spec['id']
            base = 'claims/' + claim + '/'
            binding = work[claim]
            cert = get(base + 'certificate.json')
            manifest = binding['manifest']
            for item in manifest:
                assert file_hash(archive.read(item['path'])) == item['content_hash'], item['path']
            assert digest(manifest) == spec['source'] == cert['source_manifest_hash']
            validator = binding['validator']
            implementation = digest([dict(path=Path(validator).name, content_hash=file_hash(archive.read(validator)))])
            assert implementation == spec['implementation'] == cert['independent_implementation_hash']
            assert get(base + 'preregistration.json') == spec['preregistration']
            assert get(base + 'registration.json')['dependencies'] == spec['dependencies']
            for parent in spec['dependencies']:
                for name in ('registration', 'certificate'):
                    assert get('claims/' + parent + '/' + name + '.json')['claim_id'] == parent
            assert spec['dependency_files_present'] is True
            receipt = get(cert['engine_receipt_path'])
            assert receipt.pop('receipt_hash') == cert['engine_receipt_hash'] == digest(receipt)
            assert receipt['claim_id'] == claim and receipt['model_admitted'] is True
            census = get(base + 'candidate_census.json')
            decisions = get(base + 'elimination_receipt.json')
            controls = get(base + 'controls.json')
            assert census['claim_id'] == decisions['claim_id'] == controls['claim_id'] == claim
            assert len(census['candidates']) == len(decisions['decisions']) == 256
            evidence.append(historical(spec,binding,cert,receipt,dict(candidate_census=census,
                elimination_receipt=decisions,controls=controls),archive.read))
            if lean is None:
                continue
            result = json.loads(lean('--run', root / programs[spec['tag']], spec['source']))
            assert result.pop('unknown_id') == 'StopIteration'
            assert digest(dict(engine_id=receipt['engine_id'], **result)) == cert['derivation_seal_hash']
            rows.append(dict(candidate_census=dict(claim_id=claim, **result['census']),
                             elimination_receipt=dict(claim_id=claim, decisions=result['decisions'],
                                                      closure=result['closure']),
                             controls=dict(claim_id=claim, controls=result['controls'])))
        if capture:
            return evidence
        assert digest(evidence)==digest(json.loads((root/'recurrence-evidence.json').read_text()))
        if lean is None:
            print('Three original seals, 768 ordered decisions, 12 controls and saved proof reports matched.')
            return
        lean('-o', Path(tmp) / 'FastHash.olean', 'FastHash.lean', cwd=root)
        path = Path(tmp) / 'recurrence.jsonl'
        path.write_text(''.join(json.dumps(row) + '\n' for row in rows))
        output = lean('--run', 'VacuumValidation.lean', path, cwd=root)
        checks = [json.loads(line) for line in output.splitlines()]
        compare(rows, checks, work, get)
        print('Three integrated derivations, 768 candidates and independent validation results matched.')
