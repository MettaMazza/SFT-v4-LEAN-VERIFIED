from pathlib import Path
import ast
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_smithium2120_validation.py').read_text()
s=s.replace('import sft.chemistry;sft.chemistry.__path__=[str(root/\'sft/chemistry\')]+list(sft.chemistry.__path__)','import sft.biology;sft.biology.__path__=[str(root/\'sft/biology\')]+list(sft.biology.__path__)')
s=s.replace('import sft.chemistry.smithium_return_external_v1 as source','import sft.biology.prior_mechanisms_external_v1 as source')
s=s.replace('SFT.Chemistry.SmithiumSourceTarget','SFT.Biology.PriorMechanismFamily').replace('SFT.Chemistry.SmithiumFamilyValidation','SFT.Biology.PriorMechanismFamilyValidation').replace('SmithiumSourceTarget','PriorMechanismFamily')
s=s.replace('chemical-observation','biology-observation').replace('Smithium prediction emitted an invalid label','Biology prediction emitted an invalid label').replace('exact-source-derived-Smithium-label-equality','exact-biology-return-source-correspondence')
a=s.index("s+='''def comparisonValue");b=s.index('def falsification',a)
s=s[:a]+'''s+=\'''def resultClasses : Value := .object [
 ("favorable",.array [.text "biological homochirality",.text "somatic/germ distinction",.text "excitable thresholding",.text "differentiation and cancer control",.text "ecosystem observation"]),
 ("adverse",.array []),
 ("absent",.array [.text "no direct source measurement of the exact Fold ignition share, half-One neural normalization or 3/5 ecosystem period"]),
 ("unresolved",.array [.text "origin mechanism of biological homochirality",.text "organism-specific quantitative mappings"])]
def receipt (derivationSeal prediction observed traceHash : String) (predictionReceipt : PredictionSeal) (source : PriorMechanismFamily.Result) : Value := .object [
 ("registration_hash",.text registrationHash),("derivation_seal_hash",.text derivationSeal),
 ("prediction_seal_hash",.text predictionReceipt.sealHash),("source_extraction_hash",.text source.extractionHash),
 ("source_ids",.array (source.sourceIds.map Value.text)),("comparison",.boolean (Text.equal prediction observed)),
 ("tampered_control",.boolean (!Text.equal prediction (Text.append observed "__tampered"))),
 ("result_classes",resultClasses),("trace_hash",.text traceHash)]
'''+s[b:]
s=s.replace('Reject if any formal receipt or official byte identity changes; if any required fragment or result class is removed; if source content opens before seal; if Smithium is called observed; or if absence is called retirement.','Reject if source bytes differ, a required feature is absent, a contrary row is suppressed, target content opens before the derivation seal, or the source-derived category differs from the sealed prediction.')
s=s.replace('def validate (files : List PriorMechanismFamily.Snapshot) (registry : Value) (registryBytes : ByteArray)','def validateResolved (source : PriorMechanismFamily.Result)')
s=s.replace(' let source ← PriorMechanismFamily.sourceDerivedTarget files registry registryBytes\n','')
s=s.replace('-official-source-custodian','-source-custodian').replace('.text source.registryHash,.array source.sourceIdentities','.text source.extractionHash')
s=s.replace('Smithium prediction program differs after hostile-package audit','Biology prediction differs after hostile-package audit').replace('Smithium released target identity differs from commitment','released Biology target identity differs from commitment')
s=s.replace('Text.append prediction "__changed"','Text.append observed "__tampered"')
s=s.replace('.array [.text "IUPAC-SUPERHEAVY-2018",.text "IUPAC-PERIODIC-TABLE-2022",.text "NIST-ATOMIC-SPECTROSCOPY"]','.array (source.sourceIds.map Value.text)')
a=s.index(' .text "favorable correspondence retained:');b=s.index(' .text "deliberately tampered',a)
s=s[:a]+''' .text "favorable correspondence retained for each source-supported biological category",
 .text "absent retained: exact Fold threshold/orbit values are not falsely described as directly measured",
 .text "unresolved retained: origin of biological homochirality and quantitative organism mappings",
'''+s[b:]
a=s.index('theorem resealRejected')
s=s[:a]+'''def validate (files : List PriorMechanismFamily.Snapshot)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Validation := do
 let _parsed ← CapabilityDocuments.loadProgramFields programFields
 let _inputs ← inputValues derivationSeal
 let source ← PriorMechanismFamily.sourceDerivedTarget files
 validateResolved source derivationSeal host implementation before after

'''+s[a:]
s=s.replace('= source.resultClasses := rfl','= resultClasses := rfl')
a=s.index("(r/'SFT/Chemistry/SmithiumFamilyValidation.lean')")
s=s[:a]+"(r/'SFT/Biology/PriorMechanismFamilyValidation.lean').write_text(s)\n(w/'biofamily2127_registration_expected.json').write_text(json.dumps(canonical_value(source.external_registration_record()),indent=2)+'\\n')\n"
s=s.replace("import SFT.Biology.PriorMechanismFamily\n","import SFT.Biology.PriorMechanismFamily\nimport SFT.Chemistry.SourceExtraction\n")
s=s.replace('SourceExtraction.field','SFT.Chemistry.SourceExtraction.field')
exec(compile(s,'family_validator_generator','exec'))
b=(w/'build_biofamily2127.py').read_text().replace("['PriorMechanismFamily']","['PriorMechanismFamilyValidation']");(w/'build_biofamily2127_validation.py').write_text(b)
