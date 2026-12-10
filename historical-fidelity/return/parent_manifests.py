"""Recover both source lists from the claim bindings, without executing them."""
import ast,difflib,hashlib,io,json,zipfile
from pathlib import Path
from git_evidence import verify_paths
from parent_review import turns,identity_of,load,d

early='780de3a7888d69c6d1c10678a174654f3dcc0a02'
member='original-parent-inputs.zip'

def source_list(get,claim):
    path='claims/'+claim+'/execution.py'
    tree=ast.parse(get(path))
    [expr]=[n.value for n in ast.walk(tree) if isinstance(n,ast.Assign)
            and getattr(n.targets[0],'id',None)=='source_files']
    paths=[]
    for node in expr.elts:
        assert isinstance(node,ast.BinOp) and isinstance(node.op,ast.Div)
        assert isinstance(node.left,ast.Name) and node.left.id=='root'
        paths.append(ast.literal_eval(node.right))
    assert path in paths and len(set(paths))==len(paths)==8
    return {p:get(p) for p in sorted(paths)}

def changed(a,b,prefix=''):
    if isinstance(a,dict) and isinstance(b,dict):
        for k in sorted(a.keys()|b.keys()):
            if k not in a or k not in b:yield prefix+k
            else:yield from changed(a[k],b[k],prefix+k+'.')
    elif a!=b:yield prefix.rstrip('.')

def compare(old,new):
    state=load(d/'dependencies.json')
    result=dict(original_commit=early,readmission_tree_commit=state['commit'],claims={})
    for claim in turns:
        base='claims/'+claim+'/'
        binding=state['registered_parents'][claim]['saved_output_binding']
        assert binding['certificate_empirical_commit']==early
        a=source_list(old,claim);b=source_list(new,claim)
        generations=[]
        for get,files,certpath,key in [(old,a,base+'certificate.json','original_manifest'),
                                       (new,b,binding['readmission_certificate'],'readmission_manifest')]:
            cert=json.loads(get(certpath))
            manifest=[dict(path=p,content_hash='sha256:'+hashlib.sha256(v).hexdigest()) for p,v in files.items()]
            digest=identity_of(manifest)
            assert digest==cert['source_manifest_hash']==binding[key]
            empirical=json.loads(get(base+'empirical_validation.json'))
            assert empirical.pop('claim_id')==claim and identity_of(empirical)==cert['empirical_validation_hash']
            assert empirical['validated_seal_hash']==cert['derivation_seal_hash']
            check_validator(get,base,cert)
            generations.append(dict(certificate=certpath,source_manifest_hash=digest,files=manifest))
        assert old(base+'certificate.json')==new(base+'certificate.json')
        assert old(base+'independent_validator.py')==new(base+'independent_validator.py')
        pairs=[]
        for p,blob in a.items():
            q=p if p in b else p.replace('sft/engine/','sft/claim_evidence/')
            other=b[q]
            delta=list(difflib.unified_diff(blob.decode().splitlines(),other.decode().splitlines(),p,q,lineterm=''))
            pairs.append(dict(original=p,readmission=q,identical_bytes=blob==other,diff=delta))
        assert {r['readmission'] for r in pairs}==b.keys()
        assert {p['original'] for p in pairs if not p['identical_bytes']}=={
            base+'execution.py','sft/engine/hostile.py','sft/physics/generated_empirical_law.py'}
        assert a[base+'execution.py'].replace(b'sft/engine/fold_language',b'sft/claim_evidence/fold_language').replace(
            b'sft/engine/custody',b'sft/claim_evidence/custody').replace(
            b'sft/engine/hostile',b'sft/claim_evidence/hostile')==b[base+'execution.py']
        assert a['sft/engine/hostile.py'].replace(b'sft.engine.fold_language',b'sft.claim_evidence.fold_language')==b['sft/claim_evidence/hostile.py']
        def imports_and_body(blob):
            tree=ast.parse(blob)
            imports=[]
            body=[]
            for node in tree.body:
                if isinstance(node,ast.ImportFrom):
                    module='sft.engine' if node.module=='sft.claim_evidence' else node.module
                    imports.extend((module,n.name,n.asname) for n in node.names)
                else:body.append(ast.dump(node))
            return sorted(imports),body
        shared='sft/physics/generated_empirical_law.py'
        assert imports_and_body(a[shared])==imports_and_body(b[shared])
        path=base+'empirical_validation.json'
        fields=list(changed(json.loads(old(path)),json.loads(new(path))))
        assert fields==['isolation_certificate.certificate_hash','isolation_certificate.input_manifest_hash',
                        'isolation_certificate.prediction_seal_hash','isolation_certificate.trace_hash',
                        'measurement_receipt_hash','target_custody_certificate.certificate_hash',
                        'target_custody_certificate.prediction_seal_hash','target_custody_certificate.target_release_manifest_hash',
                        'validated_seal_hash']
        result['claims'][claim]=dict(generations=generations,source_pairs=pairs,changed_empirical_fields=fields)
    return result

def check_validator(get,base,cert):
    digest='sha256:'+hashlib.sha256(get(base+'independent_validator.py')).hexdigest()
    assert identity_of([dict(path='independent_validator.py',content_hash=digest)])==cert['independent_implementation_hash']

def verify(current,fetch=None,archive=None,export=False):
    if fetch is None:
        with zipfile.ZipFile(io.BytesIO(archive.read(member))) as z:
            paths={p for p in z.namelist() if not p.startswith('git/')}
            assert len(z.namelist())==len(set(z.namelist()))
            trees=verify_paths(early,paths,z)
            used=set()
            def old(p):
                used.add(p)
                return z.read(p)
            report=compare(old,current)
            assert used==paths
            print(len(paths),'original parent files verified through',trees,'Git trees and commit',early)
    else:
        blobs={}
        def old(p):
            if p not in blobs:blobs[p]=fetch(early+':'+p,'blob')
            return blobs[p]
        report=compare(old,current)
        if export:
            buffer=io.BytesIO()
            with zipfile.ZipFile(buffer,'w',zipfile.ZIP_DEFLATED) as z:
                for p,data in blobs.items():z.writestr(p,data)
                verify_paths(early,blobs,z,fetch)
            archive.writestr(member,buffer.getvalue())
    assert report==load(d/'parent-manifests.json')
    print('All six prerequisite source manifests reconstructed from the two Git revisions.')
