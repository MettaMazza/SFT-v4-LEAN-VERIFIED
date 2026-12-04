from pathlib import Path
import json,subprocess,hashlib,sys
w=Path('work');r=w/'turn1064_recovery';subprocess.run(['python3','work/run_primevacuum2150_program.py'],check=True)
receipt=json.load(open(w/'primevacuum2150_entry_program_native_build.json'));source=w/'pinned1312/census/cross_branch_synthesis_prior_input_v1.json'
def run(mode,path,label):
 out=w/f'primevacuum2150_{label}_output.json';log=w/f'primevacuum2150_{label}_run.log'
 with out.open('w')as f,log.open('w')as e:subprocess.run(['python3','work/run_lean_guarded.py',receipt['executable'],mode,str(path.resolve())],stdout=f,stderr=e,check=True)
 return json.load(open(out))
assert run('science',source,'science')==json.load(open(w/'primevacuum2150_ledger.json'))
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.synthesis;sft.synthesis.__path__=[str((w/'pinned1312/sft/synthesis').resolve())]+list(sft.synthesis.__path__)
from sft.synthesis.prior_identity_laws_v1 import multiplicative_order_two,vacuum_fold_period
def original_call(fn,x):
 try:return fn(x)
 except Exception as e:return type(e).__name__+': '+str(e)
expected_ops=[[original_call(f,x) for f in [multiplicative_order_two,vacuum_fold_period]]for x in [False,True,-3,-1]+list(range(32))]
actual_ops=run('operations',source,'operations');assert actual_ops==expected_ops
(w/'primevacuum2150_operations_expected.json').write_text(json.dumps(expected_ops,indent=2)+'\n')
base=json.load(open(source));cases=[]
for label,key,value in [('original',None,None),('identity','input_identity','sha256:altered'),('count','claim_count',1459),('root','unique_dependency_root','other'),('trace','all_claims_root_traced',False),('body','dependency_edge_count',0)]:
 v=dict(base)
 if key:v[key]=value
 path=w/f'primevacuum2150_input_{label}.json';path.write_text(json.dumps(v))
 # Compute exact original predicate freshly, including canonical body hash.
 body=dict(v);expected=body.pop('input_identity');original=expected=='sha256:'+hashlib.sha256(json.dumps(body,sort_keys=True,separators=(',',':')).encode()).hexdigest() and v['claim_count']==1460 and v['unique_dependency_root']=='SFT-ROOT-THERE-IS-NO-NOTHING' and v['all_claims_root_traced']
 actual=run('input',path,'input_'+label);assert actual==original;cases.append(dict(case=label,original=original,native=actual))
report=dict(status='PASS',cases=43,source_sha256=hashlib.sha256((r/'SFT/CrossBranchSynthesis/PrimeVacuumIdentity.lean').read_bytes()).hexdigest(),input_module_sha256=hashlib.sha256((r/'SFT/CrossBranchSynthesis/PriorInput.lean').read_bytes()).hexdigest(),comparison='All seven original order/Fold period rows and 36 two-operation guard/loop cases, fresh full frozen-input identity and five adverse input mutations.',input_cases=cases)
(w/'primevacuum2150_science_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS prime/vacuum rows and full frozen-input checks',flush=True)
