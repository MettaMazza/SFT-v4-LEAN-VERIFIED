from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
p=r/'RamanTransitionIntensityExperiment.lean';s=p.read_text();s='import SFT.Chemistry.RamanTransitionIntensity\n'+s;s=s.replace('if !([true,true,true,true,true,true,true,true].all id) then','if !(match SFT.Chemistry.RamanTransitionIntensity.witnesses with | .error _=>false | .ok xs=>xs.all id) then');p.write_text(s)
s=(r/'NMRRelaxationExchangeValidation.lean').read_text().replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('exact-nmr-family-validation/1','exact-photoluminescence-family-validation/1').replace('ANAL-006--008','ANAL-009--011')
a=s.index(' let notes :=');b=s.index(' return .object',a);s=s[:a]+''' let notes := ["complete sixteen-artifact post-seal surface retained: 73 PDF pages, six HTML documents, two XML records, two certified workbooks and 3,184,576 source bytes",
  Text.intercalate "" ["all ",String.ofList (Nat.toDigits 10 checks.length)," separately registered claim targets retained"],
  "all coefficients, curves, yields, lifetimes, errors, outliers, adverse, absent, unavailable and unresolved observations retained",
  "external continuum spreadsheet replay remains downstream evidence and never selects the Fold-native law"]
'''+s[b:]
a=s.index('def validate (');s=s[:a]+'''def validate (analysis inventory : Value) (files : List NuclideCarrierAnalysis.Snapshot)
 (extracted : List PhotoluminescenceSource.Extracted) (worksheet : List RamanTransitionIntensityAnalysis.WorksheetRow)
 (pdfTable : List (List (Option String))) (replay : RamanTransitionIntensityAnalysis.ExternalReplay)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Value := do
 validateSpec
 let (recorded,extent) ← PhotoluminescenceSource.sourcePrefix analysis inventory files extracted
 let (summary,checks) ← RamanTransitionIntensityAnalysis.resolvedAnalysis analysis worksheet pdfTable replay recorded extent
 let omission := match RamanTransitionIntensityAnalysis.resolvedAnalysis analysis worksheet pdfTable replay recorded extent true with
  | .error _=>true
  | .ok _=>false
 validateResolved summary checks omission derivationSeal host implementation before after
end SFT.Chemistry.RamanTransitionIntensityValidation
''';(r/'RamanTransitionIntensityValidation.lean').write_text(s)
p=w/'raman2026_custody_input.json';d=json.loads(p.read_text());d['derivation_seal']='native-raman2025';p.write_text(json.dumps(d))
s=(w/'build_raman2026_surface.py').read_text().replace("['PhotoluminescenceSource']","['RamanTransitionIntensityExperiment','RamanTransitionIntensityValidation']");(w/'build_raman2026_rest.py').write_text(s)
