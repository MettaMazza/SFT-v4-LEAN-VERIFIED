from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'provenance2071_spec.json'));q=lambda x:json.dumps(x)
s=(r/'MolecularSimilarityAnalysis.lean').read_text().replace('MolecularSimilarity','DatabaseProvenance').replace('field x "010"','field x "011"')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def similarityPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def crosswalk : List (Nat × Nat) := [(15377,962),(16236,702),(15347,180),(16716,241)]
def setReading (rows : List (Value × Value)) (key value : Value) : List (Value × Value) :=
 if rows.any (fun row=>equal row.1 key) then rows.map (fun row=>if equal row.1 key then (key,value) else row)
 else rows++[(key,value)]
def pubchemReadings (records : List RecordInput) : Except String (List (Value × Value)) :=
 (sortedRecords (records.filter (fun row=>recordPath row.path))).foldlM (fun readings row=>do
  let compounds ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array
  let compound ← ConjugatedSupportAnalysis.valueAt compounds 0
  let cid ← field compound "id" >>= fun x=>field x "id" >>= fun x=>field x "cid"
  let key ← ConformerEnumerationAnalysis.propertyReading compound "InChIKey" "Standard"
  pure (setReading readings cid key)) []
def chebiPath (cid : Nat) : String := Text.intercalate "" ["experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-",toString cid,"-record-capture-url.json"]
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let pubchem ← pubchemReadings records
 let identityMatches ← crosswalk.mapM fun (chebi,cid)=>do
  let record ← ConformerEnumerationAnalysis.recordValue records (chebiPath chebi)
  let key ← field record "default_structure" >>= fun x=>field x "standard_inchi_key"
  let other ← match pubchem.find? (fun row=>equal row.1 (.integer (.ofNat cid))) with
   | none=>throw (Text.append "missing PubChem CID: " (toString cid))
   | some row=>pure row.2
  pure (equal key other)
 let count := (identityMatches.filter id).length
 pure (count,count==4)
'''+s[b:];s=s.replace('"independent_conventional_similarity_rows"','"independent_cross_source_identity_count"');(r/'DatabaseProvenanceAnalysis.lean').write_text(s)
for old,new in [('prepare_similarity2070_bindings.py','prepare_provenance2071_bindings.py'),('build_similarity2070_bindings.py','build_provenance2071_bindings.py'),('prepare_similarity2070_custody.py','prepare_provenance2071_custody.py')]:
 t=(w/old).read_text().replace('MolecularSimilarity','DatabaseProvenance').replace('similarity2070','provenance2071').replace('2070','2071').replace("['010']","['011']");(w/new).write_text(t)
