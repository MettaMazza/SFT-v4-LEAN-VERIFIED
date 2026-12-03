from pathlib import Path
import ast,json
w=Path('work'); r=w/'turn1064_recovery'; t=ast.parse((w/'pinned_selectivity2008/sft/chemistry/selectivity_distribution_batch_v1.py').read_text()); vals={}
for n in t.body:
 if isinstance(n,ast.Assign):
  for a in n.targets:
   if isinstance(a,ast.Name) and a.id in ['CLAIM_ID','ANALYSIS_PATH','PARQUET_PATH']: vals[a.id]=ast.literal_eval(n.value)
for n in ast.walk(t):
 if isinstance(n,ast.Assign) and any(isinstance(a,ast.Name) and a.id=='AUTHORITIES' for a in n.targets):
  node=ast.fix_missing_locations(ast.Expression(n.value)); vals['AUTHORITIES']=eval(compile(node,'pinned','eval'),{'__builtins__':{}},vals)
q=lambda s:json.dumps(s,ensure_ascii=False)
a='['+','.join('('+q(p)+','+q(h)+')' for p,h in vals['AUTHORITIES'])+']'
exact=json.loads((w/'selectivity2008_spec.json').read_text())['values']['exact_result']
s='''import SFT.Chemistry.AdditionAnalysis
namespace SFT.Chemistry.SelectivityDistributionSource
open SFT.Host
open ConformerPrediction (get equal)
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
structure Input where
 files : List AdditionAnalysis.FileReceipt
 analysisDocument : Canonical.Value
'''
s+=f'def authorities : List (String × String) := {a}\n'
s+='''def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let authorityMatches := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !authorityMatches then throw (Text.append "ORG-014 authority changed: " path)
  pure ()
 pure ()
def batchBoundary (input : Input) : Except String Unit := do
 authority input
 if !equal (get input.analysisDocument "complete_registered_reaction_row_count") (.integer 130) then
  throw "ORG-014 complete reaction-row surface changed"
 let rows := get input.analysisDocument "reaction_rows_in_preregistered_order"
 let size := match rows with
  | .array xs => xs.length
  | .object xs => xs.length
  | .text s => (Text.chars s).length
  | .null | .integer _ | .boolean _ => 0
 if size != 130 then throw "ORG-014 complete reaction-row surface changed"
 pure ()
def paddedOrdinal (n : Nat) : String :=
 let digits := String.ofList (Nat.toDigits 10 n)
 Text.append (String.ofList (List.replicate (3 - (Text.chars digits).length) '0')) digits
structure TargetReference where
 targetId : String
 sourceId : String
 description : String
 path : String
 hash : String
 deriving Repr
'''
refs=[]
for label,code,desc,i in [('CHEMO','C01051','chemoselectivity',8),('REGIO','R05243','regioselectivity',9),('STEREO','S05991','stereoselectivity',10)]:
 p,h=vals['AUTHORITIES'][i];refs.append('⟨'+','.join(map(q,['SFT-CHEM-ORG-014-IUPAC-'+label,'IUPAC-'+code,'complete current '+desc+' definition',p,h]))+'⟩')
s+='def targetReferences : List TargetReference := ['+','.join(refs)+'''] ++
 (List.range 130).map (fun index =>
  let ordinal := index + 1
  ⟨Text.append "SFT-CHEM-ORG-014-ORD-ROW-" (paddedOrdinal ordinal),
   "ORD-FEAF1B793C6D408AAEC1CAC7CC3CEADC",
   Text.append "preregistered complete row " (Text.append (String.ofList (Nat.toDigits 10 ordinal)) " of 130, including every outcome, product, identifier and measurement"),
'''+q(vals['ANALYSIS_PATH'])+','+q(vals['AUTHORITIES'][5][1])+'''⟩)
def completenessCertificate (analysis : Canonical.Value) : String :=
 Canonical.identity (.array [
'''+'.text '+q(vals['CLAIM_ID'])+''',
  .array (targetReferences.map (fun r => .text r.targetId)),
  .integer 130,.integer 152,.integer 302,.integer 195,
  get analysis "complete_result_vector_sha256",.text '''+q(exact)+'''])
theorem targetCount : targetReferences.length = 133 := by rfl
theorem authorityCount : authorities.length = 11 := by rfl
theorem firstOrdinal : paddedOrdinal 1 = "001" := by rfl
theorem lastOrdinal : paddedOrdinal 130 = "130" := by rfl
end SFT.Chemistry.SelectivityDistributionSource
'''
(r/'SFT/Chemistry/SelectivityDistributionSource.lean').write_text(s)
print('Wrote source authority, original batch boundary, 133 target references, completeness certificate')
