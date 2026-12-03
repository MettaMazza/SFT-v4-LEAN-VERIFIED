from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'conformer2067_spec.json'));q=lambda x:json.dumps(x)
s=(r/'StereoisomerEnumerationAnalysis.lean').read_text().replace('StereoisomerEnumeration','ConformerEnumeration').replace('field x "005"','field x "006"')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def stereoRecordPath');b=s.index('def smilesReading',a)
s=s[:a]+'''def conformersPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-conformers-capture-url.json"
def aspirinPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-2244-full-2d-capture-url.json"
'''+s[b:]
s=s.replace('smilesReading','propertyReading').replace('(requestedName : String)','(requestedLabel requestedName : String)').replace('equal label (.text "SMILES")','equal label (.text requestedLabel)')
a=s.index('-- The pinned PubChem');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def recordValue (records : List RecordInput) (path : String) : Except String Value :=
 match records.find? (fun row=>Text.equal row.path path) with
 | none=>.error (Text.append "source file absent: " path)
 | some row=>.ok (XrayDiffractionJSON.view row.document)
def distinctValues : List Value → Bool
 | []=>true
 | x::xs=>!(xs.any (equal x)) && distinctValues xs
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Value × Nat × Bool) := do
 let conformers ← recordValue records conformersPath >>= fun x=>field x "InformationList" >>= fun x=>field x "Information" >>= array
 let conformers ← ConjugatedSupportAnalysis.valueAt conformers 0 >>= fun x=>field x "ConformerID" >>= array
 let compounds ← recordValue records aspirinPath >>= fun x=>field x "PC_Compounds" >>= array
 let aspirin ← ConjugatedSupportAnalysis.valueAt compounds 0
 let rotors ← propertyReading aspirin "Count" "Rotatable Bond"
 pure (rotors,conformers.length,equal rotors (.integer 3) && conformers.length==10 && distinctValues conformers)
'''+s[b:]
s=s.replace('let (count,passed) ←','let (rotors,count,passed) ←').replace('("independent_stereo_marker_count",.integer (.ofNat count)),','("independent_rotor_count",rotors),\n  ("independent_conformer_record_count",.integer (.ofNat count)),')
(r/'ConformerEnumerationAnalysis.lean').write_text(s)
for src,dst in [('prepare_stereoisomer2066_bindings.py','prepare_conformer2067_bindings.py'),('build_stereoisomer2066_bindings.py','build_conformer2067_bindings.py'),('prepare_stereoisomer2066_custody.py','prepare_conformer2067_custody.py')]:
 s=(w/src).read_text().replace('StereoisomerEnumeration','ConformerEnumeration').replace('stereoisomer2066','conformer2067').replace('2066','2067').replace("['005']","['006']")
 (w/dst).write_text(s)
