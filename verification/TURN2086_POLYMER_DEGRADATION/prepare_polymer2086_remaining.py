from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery'
def rep(s):return s.replace('2085','2086').replace('PolymerPhaseTransition','PolymerDegradation').replace('SFT-CHEM-POLYMER-PHASE-TRANSITION-011','SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012')
for n in ['build_polymer2085_analysis.py','start_polymer2085_analysis_native.py','finish_polymer2085_checks.py','check_polymer2085_outputs.py','check_polymer2085_independent.py','build_polymer2085_entry_native.py','build_polymer2085_analysis_native.py','build_polymer2085_custody_native.py']:(w/n.replace('2085','2086')).write_text(rep((w/n).read_text()))
for n in ['PolymerEntryProgram2085.lean','PolymerAnalysisProgram2085.lean','PolymerCustodyProgram2085.lean']:(r/n.replace('2085','2086')).write_text(rep((r/n).read_text()))
s=rep((r/'SFT/Chemistry/PolymerPhaseTransitionAnalysis.lean').read_text());summary,checks=json.load(open(w/'polymer2086_original_analysis.json'))
a=s.index('def targetIds');b=s.index('def sourcePrefix',a);s=s[:a]+'def targetIds : List String := '+json.dumps(list(checks))+'\n'+s[b:]
a=s.index('def familyMeasurement');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def familyMeasurement (analysis : Value) : Except String Bool := do
 let rows ← field analysis "resolved_extraction_rows" >>= array
 if rows.length != 1 then pure false else do
  let row := rows.headD .null
  let pages ← field row "page_count"
  if !equal pages (.integer 15) then pure false else do
   let lines ← field row "ocr_line_count"
   if !equal lines (.integer 1140) then pure false else do
    let anchors ← field row "registered_anchors" >>= array
    let expected := ["thermal degradation","depolymerization","monomer","scission","products"].map Value.text
    pure (anchors.all (fun a=>expected.any (equal a)) && expected.all (fun a=>anchors.any (equal a)))
'''+s[b:]
s=s.replace(' pure (.object [\n',' let extraction ← field analysis "resolved_extraction_rows" >>= array\n let anchors ← field (extraction.headD .null) "registered_anchors"\n pure (.object [\n')
s=s.replace('("PVOH_compositions",.integer 8),("as_cast_Tm_extent_C",.text "224–123"),("blend_compositions",.integer 6)','("resolved_scanned_pages",.integer 15),("OCR_lines",.integer 1140),("network_anchors",anchors)')
(r/'SFT/Chemistry/PolymerDegradationAnalysis.lean').write_text(s)
(w/'polymer2086_analysis_input.json').write_bytes((w/'polymer2085_analysis_input.json').read_bytes())
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();a=json.load(open(w/'polymer2085_prefix_reuse.json'));assert H(r/'SFT/Chemistry/DegreeOfPolymerizationAnalysis.lean')==a['shared_module_sha256'];assert H(w/'polymer2086_analysis_input.json')==a['unchanged_input_sha256']
for x in json.load(open(w/'polymer2075_source_pin.json'))['files']:assert 'sha256:'+H(w/'pinned1312'/x['path'])==x['sha256']
(w/'polymer2086_prefix_reuse.json').write_text(json.dumps(a,indent=2)+'\n')
