from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'similarity2070_spec.json'));q=lambda x:json.dumps(x)
s=(r/'StereoisomerEnumerationAnalysis.lean').read_text().replace('StereoisomerEnumeration','MolecularSimilarity').replace('field x "005"','field x "010"')
s='import SFT.Chemistry.ConformerEnumerationAnalysis\n'+s
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def stereoRecordPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def similarityPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-similarity-capture-url.json"
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← ConformerEnumerationAnalysis.recordValue records similarityPath
 let ids ← field record "IdentifierList" >>= fun x=>field x "CID" >>= array
 let head := match ids with
  | []=>false
  | first::_=>equal first (.integer 2244)
 pure (ids.length,ids.length==100 && ConformerEnumerationAnalysis.distinctValues ids && head)
'''+s[b:];s=s.replace('"independent_stereo_marker_count"','"independent_conventional_similarity_rows"');(r/'MolecularSimilarityAnalysis.lean').write_text(s)
for old,new in [('prepare_stereoisomer2066_bindings.py','prepare_similarity2070_bindings.py'),('build_stereoisomer2066_bindings.py','build_similarity2070_bindings.py'),('prepare_stereoisomer2066_custody.py','prepare_similarity2070_custody.py')]:
 t=(w/old).read_text().replace('StereoisomerEnumeration','MolecularSimilarity').replace('stereoisomer2066','similarity2070').replace('2066','2070').replace("['005']","['010']");(w/new).write_text(t)
