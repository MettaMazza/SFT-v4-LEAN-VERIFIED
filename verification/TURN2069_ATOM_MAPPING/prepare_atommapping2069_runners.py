from pathlib import Path
import json,io
w=Path('work');r=w/'turn1064_recovery'
s=(r/'ReactionGraphAnalysisProgram2068.lean').read_text().replace('ReactionGraphGeneration','AtomMappingBalance').replace('reactiongraph2068','atommapping2069')
a=s.index(' let records ←');b=s.index(' IO.println',a)
s=s[:a]+''' let bytes ← IO.FS.readBinFile ("work/pinned1312/"++mappedPath)
 let mappedFiles : List SFT.Chemistry.NuclideCarrierAnalysis.Snapshot := [⟨mappedPath,bytes⟩]
 let source : MolecularGraphAnalysis.Prefix := ⟨59,444644830,"sha256:00095d2d78b8d7a60eb12f1bcce710bec6522373a02d573506a841a59cf313c0"⟩
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis source (XrayDiffractionJSON.view document) mappedFiles)
 let rejected (result : Except String (CJ × List (String × Bool))) := match result with | .error _=>true | .ok _=>false
 let omitted := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) mappedFiles true)
 let fewer := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [])
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [⟨mappedPath,"header\\nrow\\n".toUTF8⟩])
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) [⟨mappedPath,ByteArray.empty⟩])
'''+s[b:]
(r/'AtomMappingAnalysisProgram2069.lean').write_text(s)
s=(r/'ReactionGraphCustodyProgram2068.lean').read_text().replace('ReactionGraphGeneration','AtomMappingBalance').replace('reactiongraph2068','atommapping2069');(r/'AtomMappingCustodyProgram2069.lean').write_text(s)
s=(r/'ReactionGraphEntryProgram2068.lean').read_text().replace('ReactionGraphGeneration','AtomMappingBalance');(r/'AtomMappingEntryProgram2069.lean').write_text(s)
for kind,mod,runner in [('analysis','Analysis','Analysis'),('custody','Validation','Custody'),('entry','Evidence','Entry')]:
 s=(w/f'build_reactiongraph2068_{kind}_native.py').read_text().replace('reactiongraph2068_'+kind,'atommapping2069_'+kind).replace('ReactionGraph'+runner+'Program2068','AtomMapping'+runner+'Program2069').replace('ReactionGraphGeneration','AtomMappingBalance').replace('analytical2068_program_native','analytical2069_program_native')
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['reactiongraph2068_analysis_native_build.json','reactiongraph2068_custody_native_build.json','reactiongraph2068_cases_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_atommapping2069_{kind}_native.py').write_text(s)
data=json.loads((w/'graph2052_analysis_input.json').read_text());data['records']=[];data['texts']=[];(w/'atommapping2069_analysis_input.json').write_text(json.dumps(data))
