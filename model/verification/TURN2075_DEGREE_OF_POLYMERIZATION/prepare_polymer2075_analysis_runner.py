from pathlib import Path
import json,decimal
w=Path('work');r=w/'turn1064_recovery';stage=w/'pinned1312';pin=json.load(open(w/'polymer2075_source_pin.json'))
a=next(x['path']for x in pin['files']if x['path'].endswith('complete-postseal-analysis-v2.json'))
def encode(v):
 if v is None:return ['null']
 if isinstance(v,bool):return ['boolean',v]
 if isinstance(v,int):return ['integer',v]
 if isinstance(v,decimal.Decimal):return ['decimal',str(v)]
 if isinstance(v,str):return ['text',v]
 if isinstance(v,list):return ['array',list(map(encode,v))]
 if isinstance(v,dict):return ['object',[[k,encode(x)]for k,x in v.items()]]
x=json.loads((stage/a).read_text(),parse_float=decimal.Decimal)
(w/'polymer2075_analysis_input.json').write_text(json.dumps({'analysis_document':encode(x),'files':[f['path']for f in pin['files']]},ensure_ascii=False))
s=(r/'AlgorithmAnalysisProgram2074.lean').read_text();s=s[:s.index('set_option maxRecDepth')].replace('ChemicalAlgorithmCorrespondenceAnalysis','DegreeOfPolymerizationAnalysis')
s+='''set_option maxRecDepth 100000
open SFT.Chemistry.DegreeOfPolymerizationAnalysis
 def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polymer2075_analysis_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let document ← IO.ofExcept (field input "analysis_document" >>= decodeDocument (raw.utf8ByteSize+1))
 let paths ← IO.ofExcept ((items input "files") >>= fun rows=>rows.mapM Lean.Json.getStr?)
 let files ← paths.mapM fun path=>do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned1312/"++path))
  pure (⟨path,bytes⟩ : NuclideCarrierAnalysis.Snapshot)
 let (summary,checks) ← IO.ofExcept (exactAnalysis document files)
 let recorded ← IO.ofExcept (NuclideCarrierAnalysis.field summary "complete_result_vector_sha256" >>= NuclideCarrierAnalysis.text)
 let omitted := match resolvedAnalysis recorded (XrayDiffractionJSON.view document) true with
  | .error _=>true
  | .ok _=>false
 IO.println (SFT.Host.Canonical.render (.object [("surface",summary),("checks",.object (checks.map fun (k,v)=>(k,.boolean v))),("omission_rejected",.boolean omitted)]))
''';(r/'PolymerAnalysisProgram2075.lean').write_text(s)
s=(w/'build_algorithm2074_analysis_native.py').read_text().replace('ChemicalAlgorithmCorrespondence','DegreeOfPolymerization').replace('Algorithm','Polymer').replace('algorithm2074','polymer2075').replace('2074','2075').replace('analytical2075_program_native','polymer2075_program_native')
# Keep the already-bound previous family receipts and only change the new target.
(w/'build_polymer2075_analysis_native.py').write_text(s)
