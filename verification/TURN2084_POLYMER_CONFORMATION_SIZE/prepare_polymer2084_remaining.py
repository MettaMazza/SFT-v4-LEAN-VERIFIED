from pathlib import Path
import json,re
w=Path('work');r=w/'turn1064_recovery';old='PolymerGelation';new='PolymerConformationSize';cid='SFT-CHEM-POLYMER-CONFORMATION-SIZE-010'
def replace(s):return s.replace('2083','2084').replace(old,new).replace('SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009',cid).replace("['009']","['010']")
for name in ['prepare_polymer2083_bindings.py','prepare_polymer2083_custody.py','build_polymer2083_analysis.py','start_polymer2083_analysis_native.py','finish_polymer2083_checks.py','check_polymer2083_outputs.py','check_polymer2083_independent.py','build_polymer2083_entry_native.py','build_polymer2083_analysis_native.py','build_polymer2083_custody_native.py']:
 s=replace((w/name).read_text());(w/name.replace('2083','2084')).write_text(s)
for name in ['PolymerEntryProgram2083.lean','PolymerAnalysisProgram2083.lean','PolymerCustodyProgram2083.lean']:(r/name.replace('2083','2084')).write_text(replace((r/name).read_text()))
s=replace((r/'SFT/Chemistry/PolymerGelationAnalysis.lean').read_text())
spec=json.load(open(w/'polymer2084_spec.json'));summary,checks=json.load(open(w/'polymer2084_original_analysis.json'))
a=s.index('def targetIds');b=s.index('def sourcePrefix',a);s=s[:a]+'def targetIds : List String := '+json.dumps(list(checks))+'\n'+s[b:]
a=s.index('def familyMeasurement');b=s.index('def resolvedAnalysis',a)
base=(r/'SFT/Chemistry/PolymerArchitectureAnalysis.lean').read_text();c=base.index('def familyMeasurement');d=base.index('def resolvedAnalysis',c)
s=s[:a]+base[c:d].replace('"008"','"010"')+s[b:]
a=s.index('  ("gel_state_rows"');b=s.index('  ("complete_source_artifacts"',a)
s=s[:a]+'  ("native_squared_size",.text "1"),("native_root_or_continuum_imported",.boolean false),\n'+s[b:]
(r/'SFT/Chemistry/PolymerConformationSizeAnalysis.lean').write_text(s)
(w/'polymer2084_analysis_input.json').write_bytes((w/'polymer2083_analysis_input.json').read_bytes())
print('Prepared source-specific analysis, bindings and retained native runners')
