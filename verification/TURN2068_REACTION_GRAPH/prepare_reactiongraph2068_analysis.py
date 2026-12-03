from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'reactiongraph2068_spec.json'));q=lambda x:json.dumps(x)
s=(r/'ConformerEnumerationAnalysis.lean').read_text().replace('ConformerEnumeration','ReactionGraphGeneration').replace('field x "006"','field x "007"')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def conformersPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def rheaPath : String := "experiments/external_sources/chemistry/snapshots/org-009-rhea-blind-v1/rhea-reaction-smiles.tsv"
def usptoPath : String := "experiments/external_sources/chemistry/snapshots/org-009-uspto50k-blind-v2/USPTO_50K.csv"
def textAt (texts : List TextInput) (path : String) : Except String String :=
 match texts.find? (fun row=>Text.equal row.path path) with
 | none=>.error (Text.append "source file absent: " path)
 | some row=>.ok row.contents
-- Reuse the existing implementation of this same source007/009 branch.
def physicalLines := MechanismSearchAnalysis.physicalLineCount
def dictionaryRows := MechanismSearchAnalysis.dictionaryRowCount
def independentSurface (_records : List RecordInput) (texts : List TextInput) : Except String (Nat × Nat × Bool) := do
 let rhea ← textAt texts rheaPath
 let uspto ← textAt texts usptoPath
 let a:=physicalLines rhea
 let b:=dictionaryRows uspto
 pure (a,b,a==36444 && b==50016)
'''+s[b:]
s=s.replace('let (rotors,count,passed)','let (rhea,count,passed)').replace('("independent_rotor_count",rotors)','("independent_rhea_rows",.integer (.ofNat rhea))').replace('"independent_conformer_record_count"','"independent_uspto_rows"');(r/'ReactionGraphGenerationAnalysis.lean').write_text('import SFT.Chemistry.MechanismSearchAnalysis\n'+s)
for old,new in [('prepare_conformer2067_bindings.py','prepare_reactiongraph2068_bindings.py'),('build_conformer2067_bindings.py','build_reactiongraph2068_bindings.py'),('prepare_conformer2067_custody.py','prepare_reactiongraph2068_custody.py')]:
 s=(w/old).read_text().replace('ConformerEnumeration','ReactionGraphGeneration').replace('conformer2067','reactiongraph2068').replace('2067','2068').replace("['006']","['007']");(w/new).write_text(s)
