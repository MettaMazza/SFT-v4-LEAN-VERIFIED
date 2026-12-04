from pathlib import Path
import sys,json,re
w=Path('work');r=w/'turn1064_recovery';stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.astronomy;sft.astronomy.__path__=[str(stage/'sft/astronomy')]+list(sft.astronomy.__path__)
import sft.astronomy.prior_return_external_v1 as source
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(z)for z in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(z)+')'for k,z in x.items())+']'
 raise TypeError(type(x))
s=(r/'SFT/Medicine/PlaceboFamilyValidation.lean').read_text().replace('SFT.Medicine.PlaceboFamilyValidation','SFT.AstronomyCosmology.PriorReturnFamilyValidation').replace('SFT.Medicine.PlaceboFamilySource','SFT.AstronomyCosmology.PriorReturnFamilySource').replace('PlaceboFamilySource','PriorReturnFamilySource')
for name,val in [('experimentId',source.EXPERIMENT_ID),('targetId',source.TARGET_ID),('predictionLabel',source.PREDICTION_LABEL),('falsification',source.external_registration_record()['falsification_condition'])]:s=re.sub(r'^def '+name+r' : String := .*$',lambda m:'def '+name+' : String := '+q(val),s,flags=re.M)
for name,val in [('registration',source.external_registration_record()),('programDocument',source.prediction_program_document())]:s=re.sub(r'^def '+name+r' : Value := .*$',lambda m:'def '+name+' : Value := '+v(val),s,flags=re.M)
s=s.replace('medical-observation','earth-astronomy-observation').replace('invalid Medicine prediction','invalid Earth/Astronomy prediction').replace('exact-placebo-nocebo-family-comparison','earth-astro-prior-comparison').replace('Medicine hostile-package audit failed','hostile audit failed').replace('Medicine target identity differs','target identity differs').replace('"-prediction-executor"','"-executor"').replace('"-source-custodian"','"-custodian"')
a=s.index(' .text "objective placebo neural');b=s.index(' ("measurement_receipt_hash"',a)
s=s[:a]+''' .text "tipping multistability retained with system-specific uncertain thresholds",
 .text "solar/radio scale-frequency and atomic transient classes retained with nonunit heterogeneous exponents",
 .text "binary-like planetary spacing retained as an occurring architecture, not universal",
 .text "lithium depletion direction retained with factor-of-few mismatch and mechanism uncertainty",
 .text "protected earthquake, Parker, Tully-Fisher and ringdown results retained unchanged",
 .text "tampered control rejected"]),
'''+s[b:]
s=s.replace('PriorReturnFamilySource.Snapshot','SFT.Medicine.PlaceboFamilySource.Snapshot').replace('PriorReturnFamilySource.JsonDocument','SFT.Medicine.PlaceboFamilySource.JsonDocument')
s=s.replace('(json : List SFT.Medicine.PlaceboFamilySource.JsonDocument)','(json : List SFT.Medicine.PlaceboFamilySource.JsonDocument) (wordDocuments : List PriorReturnFamilySource.WordDocument)').replace('PriorReturnFamilySource.sourceTarget files json','PriorReturnFamilySource.sourceTarget files json wordDocuments')
(r/'SFT/AstronomyCosmology/PriorReturnFamilyValidation.lean').write_text(s)
s=(w/'build_astrofamily2137_source.py').read_text().replace("['PriorReturnFamilySource']","['PriorReturnFamilyValidation']");(w/'build_astrofamily2137_validation.py').write_text(s)
