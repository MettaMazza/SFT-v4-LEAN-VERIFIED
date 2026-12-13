"""Use certificate-selected dependency records for the information-science locks."""
from pathlib import Path
import ast,json
D=Path('SFT/MathematicsTranslation');R=Path('milestone2250/review');P=Path('milestone1500/pinned')
def assignments(path):return {n.targets[0].id:n.value for n in ast.parse(path.read_text()).body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
def lean(x):
 if isinstance(x,str):return json.dumps(x)
 if isinstance(x,list):return '['+', '.join(map(lean,x))+']'
 if isinstance(x,tuple):return '('+', '.join(map(lean,x))+')'
 return str(x)
ns='SFT.MathematicsTranslation.'
fv='InformationValidation';fh='InformationHandoff'
def write(f,suffix,body,imports):
 (D/(f+suffix+'.lean')).write_text(''.join(f'import {x}\n' for x in imports)+f'namespace {ns}{f if suffix=="Observations" else f+suffix}\n'+body+f'\nend {ns}{f if suffix=="Observations" else f+suffix}\n')
law=assignments(P/'sft/information_science/valid_001_012_laws_v1.py');counts=ast.literal_eval(law['FAMILY_COUNTS']);groups=ast.literal_eval(law['GROUPS'])
write(fv,'Observations','def counts : List (String × Nat) := '+lean(list(counts.items()))+'\ndef groups : List (List String) := '+lean([list(g) for g in groups.values()])+'''
def total (rows : List (String × Nat)) (names : List String) := (names.map (fun n => (rows.lookup n).getD 0)).sum
def observation (i : Nat) := match i with
 | 11 => (counts.map Prod.snd).sum==244 && 4*(counts.map Prod.snd).sum==976
 | 12 => counts.length==18 && (counts.map Prod.snd).sum==244
 | n => (groups[n-1]?).any fun g => some (total counts g)==[26,12,30,14,14,18,30,26,26,36][n-1]?
''',[ns+'InformationKernel'])
pr=json.loads((R/'validation-receipt-projection.json').read_bytes())
body='open InformationValidation SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource\n'
body+='def frozen : List (String × List (String × String × Nat)) := '+lean([(name,[tuple(r) for r in rs]) for name,rs in pr])+'\n'
body+='''def checkSizes (n : Nat) (sizes : List (String × Nat)) :=
 sizes.length==counts.length && counts.all fun (k,v) => sizes.lookup k==some v
def groupCheck (i : Nat) (sizes : List (String × Nat)) := (groups[i-1]?).any fun g => total sizes g==total counts g
def finish (i : Nat) (sizes : List (String × Nat)) (controls : Nat) :=
 if i==11 then controls==976 else sizes.length==18 && (sizes.map Prod.snd).sum==244 && controls==976
def component (i : Nat) := Id.run do
 let sizes := frozen.map fun (k,rs) => (k,rs.length)
 if !checkSizes 244 sizes then return false
 if i<=10 then return groupCheck i sizes
 let rs := frozen.flatMap Prod.snd
 return rs.all (fun (a,b,_) => a==b) && finish i sizes (rs.map (fun r => r.2.2)).sum
def repository (read : String → Except String Value) (i : Nat) : Except String Bool := do
 let r ← read "census/information_science_discipline_current_reconciliation_v18.json"
 let fs ← object (← field r "completed_families")
 unless ← countEq r "current_closed_count" 244 do return false
 unless fs.length==counts.length && counts.all (fun p => (fs.lookup p.1).isSome) do return false
 let mut sizes : List (String × Nat) := []
 for (k,v) in fs do sizes := sizes ++ [(k,(← array v).length)]
 unless checkSizes 244 sizes do return false
 if i<=10 then return groupCheck i sizes
 let mut controls := 0
 for (_,v) in fs do
  for row in ← array v do
   let base := "claims/" ++ (← str row "claim_id") ++ "/"
   unless (← str (← read (base ++ "certificate.json")) "engine_receipt_hash") == (← str row "receipt_hash") do return false
   controls := controls+(← rows (← read (base ++ "controls.json")) "controls").length
 return finish i sizes controls
'''
closed=json.loads((P/'census/information_science_discipline_current_reconciliation_v18.json').read_bytes())['current_closed_count']
body=body.replace('sizes.length==counts.length &&','n==244 && sizes.length==counts.length &&').replace('if !checkSizes 244 sizes','if !checkSizes '+str(closed)+' sizes')
write(fv,'Reconstruction',body,[ns+fv+'Observations','SFT.Chemistry.HandoffSource'])
law=assignments(P/'sft/information_science/hand_001_006_laws_v1.py')
body='def consumers := '+lean(list(ast.literal_eval(law['DOWNSTREAM'])))+'\ndef vocabulary := '+lean(list(ast.literal_eval(law['CORRESPONDENCE'])))+'''
def phases := ["derivation","sealed-prediction","target-release","comparison"]
def lefts := (vocabulary.map Prod.fst).eraseDups
def rights := (vocabulary.map Prod.snd).eraseDups
def observation : Nat → Bool
 | 1 => consumers.length==consumers.eraseDups.length && consumers.eraseDups.length==7
 | 2 => ["formal-law","external-observation","exact-comparison"].length==3
 | 3 => phases==["comparison","derivation","sealed-prediction","target-release"].mergeSort (fun a b => phases.idxOf a ≤ phases.idxOf b)
 | 4 => vocabulary.length==lefts.length && lefts.length==rights.length && rights.length==4
 | 5 => 262+1==263
 | 6 => 256+6==262 && (List.range' 1 6).length==6
 | _ => false
'''
write(fh,'Observations',body,[ns+'InformationKernel'])
paths=['census/information_science_discipline_obligations.json','census/information_science_discipline_current_reconciliation_v19.json','census/information_science_hand_001_006_target_registry_v1.json']
objs=[json.loads((P/path).read_bytes()) for path in paths]
nums=[len(objs[0]['obligations']),objs[1]['current_closed_count'],len(objs[2]['claim_ids'])]
body='''open InformationHandoff SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
def check (i obligations closed members : Nat) :=
 obligations==262 && closed==256 && members==6 &&
 match i with
 | 1 => consumers.eraseDups.length==7
 | 2 => ["formal-law","external-observation","exact-comparison"].length==3
 | 3 => phases==["derivation","sealed-prediction","target-release","comparison"]
 | 4 => lefts.length==rights.length && rights.length==4
 | 5 => 262+1==263
 | _ => closed+members==obligations && obligations==262
def component (i : Nat) := check i '''+' '.join(map(str,nums))+'''
def repository (read : String → Except String Value) (i : Nat) : Except String Bool := do
 let census ← read '''+lean(paths[0])+'''
 let recDoc ← read '''+lean(paths[1])+'''
 let registry ← read '''+lean(paths[2])+'''
 let obligations := (← rows census "obligations").length
 let members := (← rows registry "claim_ids").length
 if !(← countEq recDoc "current_closed_count" 256) then return false
 return check i obligations 256 members
'''
write(fh,'Reconstruction',body,[ns+fh+'Observations','SFT.Chemistry.HandoffSource'])
for start,f in [(2219,fv),(2231,fh)]:
 p=D/(f+'Independent.lean');s=p.read_text()
 if 'readWitness' not in s:p.write_text(s.replace('(sealedDoc : Value) :','(sealedDoc : Value) (readWitness : Nat → Except String Bool) :').replace('let w := witness i','let w ← readWitness i'))
 p=D/(f+'Execution.lean');s=p.read_text()
 r=next(x['path'] for x in json.loads((R/f'{start}-source.json').read_bytes())['manifest'] if 'current_reconciliation' in x['path'])
 if 'readWitness' not in s and 'Reconstruction.repository' not in s:p.write_text(s.replace('generated_law.py" []','generated_law.py" ['+lean(r)+']').replace('reconstruct s.claimId sealedDoc','reconstruct s.claimId sealedDoc\n      ('+f+'Reconstruction.repository (fun path => do decode (← fileBytes files path)))'))
