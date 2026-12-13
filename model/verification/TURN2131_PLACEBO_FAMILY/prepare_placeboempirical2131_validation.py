from pathlib import Path
import sys,json,re
w=Path('work');r=w/'turn1064_recovery';stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.medicine;sft.medicine.__path__=[str(stage/'sft/medicine')]+list(sft.medicine.__path__)
import sft.medicine.placebo_nocebo_external_v1 as source
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(z)for z in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(z)+')'for k,z in x.items())+']'
 raise TypeError(type(x))
s=(r/'SFT/Biology/PriorMechanismFamilyValidation.lean').read_text().replace('SFT.Biology.PriorMechanismFamilyValidation','SFT.Medicine.PlaceboFamilyValidation').replace('SFT.Biology.PriorMechanismFamily','SFT.Medicine.PlaceboFamilySource').replace('PriorMechanismFamily.Result','PlaceboFamilySource.Result').replace('PriorMechanismFamily.Snapshot','PlaceboFamilySource.Snapshot').replace('PriorMechanismFamily.sourceDerivedTarget files','PlaceboFamilySource.sourceTarget files json')
for name,val in [('experimentId',source.EXPERIMENT_ID),('targetId',source.TARGET_ID),('predictionLabel',source.PREDICTION_LABEL),('falsification',source.external_registration_record()['falsification_condition'])]:s=re.sub(r'^def '+name+r' : String := .*$',lambda m:'def '+name+' : String := '+q(val),s,flags=re.M)
for name,val in [('registration',source.external_registration_record()),('programDocument',source.prediction_program_document())]:s=re.sub(r'^def '+name+r' : Value := .*$',lambda m:'def '+name+' : Value := '+v(val),s,flags=re.M)
s=s.replace('biology-observation','medical-observation').replace('Biology prediction emitted an invalid label','invalid Medicine prediction').replace('exact-biology-return-source-correspondence','exact-placebo-nocebo-family-comparison').replace('Biology prediction differs after hostile-package audit','Medicine hostile-package audit failed').replace('released Biology target identity differs from commitment','Medicine target identity differs')
a=s.index('def resultClasses');b=s.index('def falsification',a)
s=s[:a]+'''def receipt (derivationSeal prediction observed : String) (predictionReceipt : PredictionSeal) (source : PlaceboFamilySource.Result) : Value := .object [
 ("registration",.text registrationHash),("derivation",.text derivationSeal),
 ("prediction",.text predictionReceipt.sealHash),("extraction",.text source.extractionHash),
 ("sources",.array (source.sourceIds.map Value.text)),("classes",source.classes),
 ("comparison",.boolean (Text.equal prediction observed)),
 ("tampered",.boolean (!Text.equal prediction (Text.append observed "__tampered")))]
'''+s[b:]
s=s.replace('receipt derivationSeal prediction observed execution.traceHash predictionSeal source','receipt derivationSeal prediction observed predictionSeal source').replace(': exact source-derived categorical match ',': exact categorical match ')
a=s.index(' .text "favorable correspondence');b=s.index(' ("measurement_receipt_hash"',a)
s=s[:a]+''' .text "objective placebo neural modulation retained",
 .text "objective nocebo autonomic and neurophysiological modulation retained",
 .text "null, small, context-dependent, unresolved protocol and non-purpose-matched rows retained",
 .text "report and objective outcomes remain distinct",
 .text "tampered control rejected"]),
'''+s[b:]
s=s.replace('def validate (files : List PlaceboFamilySource.Snapshot)','def validate (files : List PlaceboFamilySource.Snapshot) (json : List PlaceboFamilySource.JsonDocument)')
s=s.replace('derivation prediction observed trace : String','derivation prediction observed : String').replace('receipt derivation prediction observed trace predictionReceipt source','receipt derivation prediction observed predictionReceipt source').replace('"result_classes" = resultClasses','"classes" = source.classes')
(r/'SFT/Medicine/PlaceboFamilyValidation.lean').write_text(s)
s=(w/'build_placeboempirical2131_source.py').read_text().replace("['PlaceboFamilySource']","['PlaceboFamilyValidation']");(w/'build_placeboempirical2131_validation.py').write_text(s)
