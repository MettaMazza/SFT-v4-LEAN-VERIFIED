from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
def rep(s):return s.replace('2084','2085').replace('PolymerConformationSize','PolymerPhaseTransition').replace('SFT-CHEM-POLYMER-CONFORMATION-SIZE-010','SFT-CHEM-POLYMER-PHASE-TRANSITION-011')
for n in ['build_polymer2084_analysis.py','start_polymer2084_analysis_native.py','finish_polymer2084_checks.py','check_polymer2084_outputs.py','check_polymer2084_independent.py','build_polymer2084_entry_native.py','build_polymer2084_analysis_native.py','build_polymer2084_custody_native.py']:(w/n.replace('2084','2085')).write_text(rep((w/n).read_text()))
for n in ['PolymerEntryProgram2084.lean','PolymerAnalysisProgram2084.lean','PolymerCustodyProgram2084.lean']:(r/n.replace('2084','2085')).write_text(rep((r/n).read_text()))
s=rep((r/'SFT/Chemistry/PolymerConformationSizeAnalysis.lean').read_text());summary,checks=json.load(open(w/'polymer2085_original_analysis.json'))
a=s.index('def targetIds');b=s.index('def sourcePrefix',a);s=s[:a]+'def targetIds : List String := '+json.dumps(list(checks))+'\n'+s[b:]
a=s.index('def familyMeasurement');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "pvoh_phase_table_complete_rows" >>= array
 let blend ← field vectors "crosslinked_blend_phase_complete_rows"
 if rows.length != 8 then pure false else do
  let percentages ← field blend "pla_mass_percent" >>= array
  if percentages.length != 6 then pure false else do
   let first ← field (rows.headD .null) "tm_as_cast_c"
   if !equal first (.text "224") then pure false else do
    let last ← field (rows.reverse.headD .null) "tm_as_cast_c"
    pure (equal last (.text "123"))
'''+s[b:]
s=s.replace('("native_squared_size",.text "1"),("native_root_or_continuum_imported",.boolean false)','("PVOH_compositions",.integer 8),("as_cast_Tm_extent_C",.text "224–123"),("blend_compositions",.integer 6)')
(r/'SFT/Chemistry/PolymerPhaseTransitionAnalysis.lean').write_text(s)
(w/'polymer2085_analysis_input.json').write_bytes((w/'polymer2084_analysis_input.json').read_bytes())
