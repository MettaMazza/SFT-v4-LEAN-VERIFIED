from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';root=w/'pinned1312';snap=Path('experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1')
def doc(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,float):return ['decimal',json.dumps(x)]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',[doc(v) for v in x]]
 return ['object',[[k,doc(v)]for k,v in x.items()]]
paths=sorted((root/snap).glob('pubchem-cid-*-full-2d-capture-url.json'));assert len(paths)==12
records=[];texts=[];hashes={}
for p in paths:
 rel=str(p.relative_to(root));s=p.with_name(p.name.replace('capture-url.json','sdf-url.sdf'))
 records.append(dict(path=rel,document=doc(json.loads(p.read_text()))));texts.append(dict(path=str(s.relative_to(root)),contents=s.read_text(errors='replace')))
 for f in [p,s]:hashes[str(f.relative_to(root))]=hashlib.sha256(f.read_bytes()).hexdigest()
p=root/snap/'complete-postseal-analysis-v1.json';analysis=json.loads(p.read_text());hashes[str(p.relative_to(root))]=hashlib.sha256(p.read_bytes()).hexdigest()
(w/'graph2052_analysis_input.json').write_text(json.dumps(dict(analysis_document=doc(analysis),records=records,texts=texts),ensure_ascii=False))
(w/'graph2052_input_binding.json').write_text(json.dumps(dict(root=str(root.resolve()),source_sha256=hashes),indent=2))
old=(r/'AnalyticalPerformanceBudgetResolvedProgram2048.lean').read_text();head=old[:old.index('set_option maxRecDepth')].replace('import SFT.Chemistry.AnalyticalPerformanceBudgetValidation','import SFT.Chemistry.MolecularGraphAnalysis')
body='''set_option maxRecDepth 100000
open SFT.Chemistry.MolecularGraphAnalysis
 def main : IO Unit := do
 let raw ← IO.FS.readFile "work/graph2052_analysis_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let document ← IO.ofExcept (field input "analysis_document" >>= decodeDocument (raw.utf8ByteSize+1))
 let records ← IO.ofExcept ((items input "records") >>= fun rows=>rows.mapM fun row=>do
  return (⟨← text row "path",← field row "document" >>= decodeDocument (raw.utf8ByteSize+1)⟩ : RecordInput))
 let texts ← IO.ofExcept ((items input "texts") >>= fun rows=>rows.mapM fun row=>do
  return (⟨← text row "path",← text row "contents"⟩ : TextInput))
 let source : Prefix := ⟨59,444644830,"sha256:00095d2d78b8d7a60eb12f1bcce710bec6522373a02d573506a841a59cf313c0"⟩
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis source (XrayDiffractionJSON.view document) records texts)
 let rejected (result : Except String (CJ × List (String × Bool))) := match result with | .error _=>true | .ok _=>false
 let omitted := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) records texts true)
 let fewer := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) (records.drop 1) texts)
 let altered := texts.map fun row=> {row with contents := "header\\nheader\\nheader\\n  0  0\\n"}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) records altered)
 IO.println (SFT.Host.Canonical.render (.object [("surface",summary),("checks",.object (checks.map fun (k,v)=>(k,.boolean v))),("omission_rejected",.boolean omitted),("missing_record_rejected",.boolean fewer),("changed_counts_rejected",.boolean tampered)]))
'''
(r/'MolecularGraphAnalysisProgram2052.lean').write_text(head+body)
s=(w/'build_graph2051_native.py').read_text().replace('graph2051_canonical','graph2052_analysis').replace('MolecularGraphCanonicalProgram2051','MolecularGraphAnalysisProgram2052').replace("visit('SFT.Chemistry.MolecularGraphCanonical')","visit('SFT.Chemistry.MolecularGraphAnalysis')").replace('analytical2051_program_native','analytical2052_program_native')
s=s.replace("'electroanalytical2044_resolved_native_build.json']:","'electroanalytical2044_resolved_native_build.json','performance2048_resolved_native_build.json','graph2051_canonical_native_build.json']:")
(w/'build_graph2052_native.py').write_text(s)
print('Prepared12complete records/12SDF texts, actual ordered analysis, three adverse cases; prefix supplied only for this isolated composition check')
