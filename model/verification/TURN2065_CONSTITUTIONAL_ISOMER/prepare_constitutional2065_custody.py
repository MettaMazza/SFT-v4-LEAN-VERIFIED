from pathlib import Path
import json,sys,ast,types,platform,hashlib,inspect
w=Path('work');r=w/'turn1064_recovery';root=w/'pinned1312';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((root/'sft/chemistry').resolve()))
import sft.chemistry.computational_chemistry_validation_v1 as original
from sft.engine.canonical import canonical_value
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.empirical import PredictionEnvelope
from sft.claim_evidence import TargetVault
source=Path(original.__file__);tree=ast.parse(source.read_text());cl=next(n for n in tree.body if isinstance(n,ast.ClassDef)and n.name=='ComputationalChemistryValidator');fn=next(n for n in cl.body if isinstance(n,ast.FunctionDef)and n.name=='validate')
# Exact original downstream statements, supplied with their preceding records.
# This harness is NOT the original entrypoint: its keyword-only vault is built
# explicitly, outside the source positional call that raises TypeError.
start=next(i for i,n in enumerate(fn.body)if isinstance(n,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='before'for t in n.targets))
tail=ast.FunctionDef(name='downstream',args=ast.arguments(posonlyargs=[],args=[ast.arg(arg=k)for k in ['self','sealed','analysis','checks','registration','registration_hash','document','program','inputs','envelope','vault']],kwonlyargs=[],kw_defaults=[],defaults=[]),body=fn.body[start:],decorator_list=[])
module=ast.fix_missing_locations(ast.Module(body=[tail],type_ignores=[]));ns=dict(vars(original));snapshot=snapshot_protected_tree(root);ns['snapshot_protected_tree']=lambda _:snapshot
# Keep exact original omission call; it is executed only for this component.
exec(compile(module,str(source)+'::downstream','exec'),ns)
spec=original.SPECS_BY_NUMBER['004'];analysis,checks=original.exact_analysis(root,spec.claim_id);(w/'constitutional2065_exact_analysis.json').write_text(json.dumps(dict(surface=analysis,checks=checks),indent=2));sealed=types.SimpleNamespace(seal_hash='native-constitutional2065')
reg=original.observational_experiment_registration_record(spec);rh=original.sha256_identity(reg);doc=original.prediction_program_document(spec);program=original.fold_program_from_mapping(doc);inputs={'registered-premise':original.HeldLabel('sealed-derivation',sealed.seal_hash)}
envelope=PredictionEnvelope(spec.experiment_id,{'registered-premise':original.sha256_identity(inputs['registered-premise'])},tuple(checks),sealed.seal_hash,rh)
try:TargetVault(spec.experiment_id,spec.experiment_id+'-external-target-custodian',{},'x','x')
except TypeError as ex:binding=dict(type=type(ex).__name__,message=str(ex),constructor='TargetVault',signature=str(inspect.signature(TargetVault)))
assert binding['message']==json.load(open(w/'graph1312_original_empirical.json'))['message']
vault=TargetVault(experiment_id=spec.experiment_id,custodian_id=spec.experiment_id+'-external-target-custodian',targets={t:original.HeldLabel('external-observation',spec.expected_observation_label if ok else 'adverse-mismatch')for t,ok in checks.items()},custody_nonce=original.sha256_identity((rh,analysis['complete_result_vector_sha256'])),expected_envelope_hash=original.sha256_identity(envelope))
result=ns['downstream'](types.SimpleNamespace(root=root.resolve(),spec=spec),sealed,analysis,checks,reg,rh,doc,program,inputs,envelope,vault)
(w/'constitutional2065_downstream_expected.json').write_text(json.dumps(canonical_value(result),indent=2))
(w/'constitutional2065_custody_input.json').write_text(json.dumps(dict(summary=analysis,checks=checks,before=canonical_value(snapshot),after=canonical_value(snapshot),derivation_seal=sealed.seal_hash,host=platform.system(),implementation=platform.python_implementation())))
(w/'constitutional2065_downstream_scope.json').write_text(json.dumps(dict(scope='Original downstream statements executed in isolated harness with explicit keyword vault initialization, NOT original full validator success',source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),original_exception=binding,original_entrypoint_unchanged=True,source_prefix='retained original exact-analysis output; original omission exact_analysis executed in downstream'),indent=2))
print('OriginalTargetVault TypeError confirmed; isolated downstream expected fields',len(canonical_value(result)),flush=True)
