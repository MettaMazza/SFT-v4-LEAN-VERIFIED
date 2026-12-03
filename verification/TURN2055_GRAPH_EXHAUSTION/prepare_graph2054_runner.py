from pathlib import Path
w=Path('work');r=w/'turn1064_recovery';s=(r/'AnalyticalPerformanceBudgetResolvedProgram2048.lean').read_text().replace('AnalyticalPerformanceBudget','MolecularGraph');s=s[:s.index('set_option maxRecDepth')]+'''set_option maxRecDepth 100000
open SFT.Host.Canonical
 def main : IO Unit := do
 let raw ← IO.FS.readFile "work/graph2054_custody_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let summary ← IO.ofExcept (field input "summary" >>= convert raw.utf8ByteSize)
 let checksRaw ← IO.ofExcept (field input "checks" >>= Lean.Json.getObj?)
 let checks ← IO.ofExcept (checksRaw.toList.mapM fun (k,v)=>do return (k,← v.getBool?))
 -- JSON host map order is not the source order; restore the literal source targets.
 let checks ← IO.ofExcept (MolecularGraphExperiment.targetIds.mapM fun key=>
  match checks.find? (fun row=>SFT.Host.Text.equal row.1 key) with
  | some row=>pure row | none=>throw "missing source target")
 let before ← IO.ofExcept (field input "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field input "after" >>= protectedSnapshot)
 let seal ← IO.ofExcept (text input "derivation_seal")
 let host ← IO.ofExcept (text input "host")
 let impl ← IO.ofExcept (text input "implementation")
 let result ← IO.ofExcept (MolecularGraphValidation.validateResolved summary checks true seal host impl before after)
 let exception := match MolecularGraphValidation.vaultBinding with | .error s=>s | .ok _=>"unexpected success"
 IO.println (render (.object [("downstream",result),("program",MolecularGraphExperiment.predictionDocument),("registration",MolecularGraphExperiment.registration),("original_exception",.text exception)]))
''';(r/'MolecularGraphCustodyProgram2054.lean').write_text(s)
s=(w/'build_graph2052_native.py').read_text().replace('graph2052_analysis','graph2054_custody').replace('MolecularGraphAnalysisProgram2052','MolecularGraphCustodyProgram2054').replace("visit('SFT.Chemistry.MolecularGraphAnalysis')","visit('SFT.Chemistry.MolecularGraphValidation')").replace('analytical2052_program_native','analytical2054_program_native').replace("'graph2051_canonical_native_build.json']:","'graph2051_canonical_native_build.json','graph2052_analysis_native_build.json']:");(w/'build_graph2054_custody.py').write_text(s)
s=(r/'AnalyticalPerformanceBudgetProgram2047.lean').read_text().replace('AnalyticalPerformanceBudget','MolecularGraph');(r/'MolecularGraphProgram2054.lean').write_text(s)
s=(w/'build_graph2054_custody.py').read_text().replace('graph2054_custody','graph2054_program').replace('MolecularGraphCustodyProgram2054','MolecularGraphProgram2054').replace("visit('SFT.Chemistry.MolecularGraphValidation')","visit('SFT.Chemistry.MolecularGraphEvidence')");(w/'build_graph2054_program.py').write_text(s)
