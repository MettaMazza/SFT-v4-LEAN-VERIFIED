from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'atommapping2069_spec.json'));q=lambda x:json.dumps(x)
s=(r/'ReactionGraphGenerationAnalysis.lean').read_text().replace('ReactionGraphGeneration','AtomMappingBalance').replace('field x "007"','field x "008"')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def rheaPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def mappedPath : String := "experiments/external_sources/chemistry/snapshots/org-009-localmapper-blind-v5/remapped_USPTO_FULL.csv"
structure LineCount where
 count : Nat := 0
 touched : Bool := false
 skipLF : Bool := false
-- CR, CRLF and LF are exactly the physical delimiters of Python text iteration.
-- Scan bytes directly: UTF-8 replacement decoding does not introduce a CR/LF.
def lineStep (s : LineCount) (byte : Nat) : LineCount :=
 if s.skipLF && byte==10 then {s with skipLF:=false}
 else if byte==13 || byte==10 then ⟨s.count+1,false,byte==13⟩
 else ⟨s.count,true,false⟩
def scanLines (bytes : ByteArray) : Nat → Nat → LineCount → LineCount
 | 0,_,s=>s
 | n+1,i,s=>scanLines bytes n (i+1) (lineStep s (SFT.Host.SHA256Streaming.byteAt bytes i))
def physicalLines (bytes : ByteArray) : Nat :=
 let s:=scanLines bytes bytes.size 0 {}
 if s.touched then s.count+1 else s.count
def dataRows (bytes : ByteArray) : Int :=
 match physicalLines bytes with
 | 0=>Int.negSucc 0
 | n+1=>Int.ofNat n
def independentSurface (files : List Snapshot) (analysis : Value) : Except String (Int × Bool) := do
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files mappedPath
 let rows:=dataRows bytes
 let held ← field analysis "claims" >>= fun x=>field x "008" >>= fun x=>field x "row_count"
 pure (rows,equal (.integer rows) held && equal held (.integer 1065119))
'''+s[b:]
s=s.replace('(records : List RecordInput) (texts : List TextInput)','(mappedFiles : List Snapshot)').replace('let (rhea,count,passed) ← independentSurface records texts','let (count,passed) ← independentSurface mappedFiles analysis').replace('  ("independent_rhea_rows",.integer (.ofNat rhea)),\n  ("independent_uspto_rows",.integer (.ofNat count)),','  ("independent_atom_mapping_rows",.integer count),').replace('records texts omitLast','mappedFiles omitLast')
(r/'AtomMappingBalanceAnalysis.lean').write_text(s)
for old,new in [('prepare_reactiongraph2068_bindings.py','prepare_atommapping2069_bindings.py'),('build_reactiongraph2068_bindings.py','build_atommapping2069_bindings.py'),('prepare_reactiongraph2068_custody.py','prepare_atommapping2069_custody.py')]:
 t=(w/old).read_text().replace('ReactionGraphGeneration','AtomMappingBalance').replace('reactiongraph2068','atommapping2069').replace('2068','2069').replace("['007']","['008']")
 if old.startswith('prepare_')and 'bindings' in old:
  t=t.replace('(records : List AtomMappingBalanceAnalysis.RecordInput) (texts : List AtomMappingBalanceAnalysis.TextInput)','(mappedFiles : List NuclideCarrierAnalysis.Snapshot)').replace('exactAnalysis document files records texts','exactAnalysis document files mappedFiles')
 (w/new).write_text(t)
