from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery'
def rep(s):return s.replace('2086','2087').replace('PolymerDegradation','PolymerMaterialsHandoff').replace('SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012','SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013')
for n in ['build_polymer2086_analysis.py','start_polymer2086_analysis_native.py','finish_polymer2086_checks.py','check_polymer2086_outputs.py','check_polymer2086_independent.py','build_polymer2086_entry_native.py','build_polymer2086_analysis_native.py','build_polymer2086_custody_native.py']:(w/n.replace('2086','2087')).write_text(rep((w/n).read_text()))
for n in ['PolymerEntryProgram2086.lean','PolymerAnalysisProgram2086.lean','PolymerCustodyProgram2086.lean']:(r/n.replace('2086','2087')).write_text(rep((r/n).read_text()))
s=rep((r/'SFT/Chemistry/PolymerDegradationAnalysis.lean').read_text());summary,checks=json.load(open(w/'polymer2087_original_analysis.json'))
a=s.index('def targetIds');b=s.index('def sourcePrefix',a);s=s[:a]+'def targetIds : List String := '+json.dumps(list(checks))+'\n'+s[b:]
a=s.index('def familyMeasurement');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def familyMeasurement (analysis : Value) : Except String Bool := do
 let rows ← field analysis "measurement_vectors" >>= fun x=>field x "chemistry_materials_paired_handoff_rows" >>= array
 if rows.length != 4 then pure false else do
  let first ← field (rows.headD .null) "material"
  if !equal first (.text "crosslinked-PEGDMA") then pure false else do
   let last ← field (rows.reverse.headD .null) "material"
   pure (equal last (.text "PLA-32-reference"))
'''+s[b:]
s=s.replace(' let extraction ← field analysis "resolved_extraction_rows" >>= array\n let anchors ← field (extraction.headD .null) "registered_anchors"\n','')
s=s.replace('("resolved_scanned_pages",.integer 15),("OCR_lines",.integer 1140),("network_anchors",anchors)','("paired_handoff_rows",.integer 4),("ownership",.object [("molecular_architecture",.text "chemistry"),("bulk_property",.text "materials")])')
(r/'SFT/Chemistry/PolymerMaterialsHandoffAnalysis.lean').write_text(s)
(w/'polymer2087_analysis_input.json').write_bytes((w/'polymer2086_analysis_input.json').read_bytes())
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();a=json.load(open(w/'polymer2086_prefix_reuse.json'));assert H(r/'SFT/Chemistry/DegreeOfPolymerizationAnalysis.lean')==a['shared_module_sha256'];assert H(w/'polymer2087_analysis_input.json')==a['unchanged_input_sha256']
for x in json.load(open(w/'polymer2075_source_pin.json'))['files']:assert 'sha256:'+H(w/'pinned1312'/x['path'])==x['sha256']
(w/'polymer2087_prefix_reuse.json').write_text(json.dumps(a,indent=2)+'\n')
