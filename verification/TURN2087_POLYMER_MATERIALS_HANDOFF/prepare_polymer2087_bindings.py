from pathlib import Path
import json,ast
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'prepare_algorithm2074_bindings.py').read_text();s=s[:s.index("s=(r/'AnalyticalPerformanceBudgetValidation.lean')")];s=s.replace('2074','2087').replace('algorithm','polymer').replace('ChemicalAlgorithmCorrespondence','PolymerMaterialsHandoff').replace('computational_chemistry_batch_v1','polymer_chemistry_batch_v1').replace('SPECS_BY_NUMBER','SPEC_BY_NUMBER').replace("['014']","['013']");exec(s,{})
q=lambda x:json.dumps(x,ensure_ascii=False)
node=ast.parse((w/'pinned1312/sft/chemistry/polymer_chemistry_validation_v1.py').read_text())
notes=None
for n in ast.walk(node):
 if isinstance(n,ast.Call)and isinstance(n.func,ast.Name)and n.func.id=='EmpiricalValidation':notes=ast.literal_eval(n.args[8])
assert notes
s=(r/'AnalyticalPerformanceBudgetValidation.lean').read_text().replace('AnalyticalPerformanceBudget','PolymerMaterialsHandoff').replace('exact-analytical-terminal-validation/1','exact-polymer-chemistry-batch/1').replace('ANAL-012--022 prediction package changed','POLY prediction package changed').replace('ANAL-012--022 target identity changed','POLY target changed')
a=s.index(' let notes :=');b=s.index(' return .object',a);s=s[:a]+' let notes := '+q(notes)+'\n'+s[b:]
s=s.replace('(sourceIds.map Value.text)','((sourceIds.foldl (fun acc x=>if acc.any (Text.equal x) then acc else acc++[x]) []).map Value.text)')
(r/'PolymerMaterialsHandoffValidation.lean').write_text(s)
s=(w/'build_polymer2087.py').read_text().replace("['PolymerMaterialsHandoff']","['PolymerMaterialsHandoffExperiment','PolymerMaterialsHandoffValidation']");(w/'build_polymer2087_bindings.py').write_text(s)
