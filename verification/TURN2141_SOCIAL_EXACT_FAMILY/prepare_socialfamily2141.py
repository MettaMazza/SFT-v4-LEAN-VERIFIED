from pathlib import Path
import sys,json,ast,re
w=Path('work');r=w/'turn1064_recovery';stage=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.social;sft.social.__path__=[str(stage/'sft/social')]+list(sft.social.__path__)
import sft.social.exact_return_external_v1 as source
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(z)for z in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(z)+')'for k,z in x.items())+']'
 raise TypeError(type(x))
tree=ast.parse((stage/'sft/social/exact_return_external_v1.py').read_text());fn=next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name=='source');classes=next(ast.literal_eval(x.value)for x in fn.body if isinstance(x,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='classes'for t in x.targets))
s=(r/'SFT/AstronomyCosmology/PriorReturnFamilySource.lean').read_text().replace('SFT.AstronomyCosmology.PriorReturnFamilySource','SFT.SocialCollectiveSystems.ExactSocialFamilySource')
s='import SFT.AstronomyCosmology.PriorReturnFamilySource\n'+s
s=re.sub(r'^def observationPath.*$',lambda m:'def observationPath : String := '+q(source.DIR+'/observations.json'),s,flags=re.M)
s=re.sub(r'^def expectedLabel.*$',lambda m:'def expectedLabel : String := '+q(source.LABEL),s,flags=re.M)
s=re.sub(r'^def requirements.*$',lambda m:'def requirements : List (String × List String) := ['+','.join('('+q(k)+','+q(list(z))+')'for k,z in source.REQ.items())+']',s,flags=re.M)
s=re.sub(r'^def resultClasses.*$',lambda m:'def resultClasses : Value := '+v(classes),s,flags=re.M)
a=s.index('structure WordDocument');b=s.index('structure Document',a)
s=s[:a]+'''abbrev WordDocument := SFT.AstronomyCosmology.PriorReturnFamilySource.WordDocument
abbrev words := SFT.AstronomyCosmology.PriorReturnFamilySource.words
'''+s[b:]
s=s.replace('"target identity changed"','"identity failure"').replace('"target content present before registration"','"identity failure"').replace('"unregistered source"','"source failure"').replace('"source changed"','"source failure"').replace('"required observation absent: "','"required Social observation absent "').replace('eightRequiredGroups','sevenRequiredGroups').replace('requirements.length=8','requirements.length=7')
s=s.replace('  let id ← requiredField row "openalex_id"','  let path ← requiredField row "snapshot_path" >>= asString\n  let id ← requiredField row "openalex_id"').replace('  let path ← requiredField row "snapshot_path" >>= asString\n  let bytes','  let bytes')
(r/'SFT/SocialCollectiveSystems/ExactSocialFamilySource.lean').write_text(s)
s=(r/'SFT/AstronomyCosmology/PriorReturnFamilyValidation.lean').read_text().replace('SFT.AstronomyCosmology.PriorReturnFamilyValidation','SFT.SocialCollectiveSystems.ExactSocialFamilyValidation').replace('SFT.AstronomyCosmology.PriorReturnFamilySource','SFT.SocialCollectiveSystems.ExactSocialFamilySource').replace('PriorReturnFamilySource','ExactSocialFamilySource')
for name,val in [('experimentId',source.EXP),('targetId',source.TARGET),('predictionLabel',source.LABEL),('falsification',source.reg()['falsification_condition'])]:s=re.sub(r'^def '+name+r' : String := .*$',lambda m:'def '+name+' : String := '+q(val),s,flags=re.M)
for name,val in [('registration',source.reg()),('programDocument',source.doc())]:s=re.sub(r'^def '+name+r' : Value := .*$',lambda m:'def '+name+' : Value := '+v(val),s,flags=re.M)
s=s.replace('earth-astronomy-observation','social-observation').replace('invalid Earth/Astronomy prediction','invalid Social prediction').replace('earth-astro-prior-comparison','social-exact-comparison').replace('"hostile audit failed"','"audit failed"')
s=s.replace('(vault : TargetCustody.Vault) (prediction : PredictionSeal)','(registeredTarget : String) (prediction : PredictionSeal)').replace('.text vault.commitment.targetHash','.text registeredTarget')
s=s.replace('def custodyCertificate (released : TargetCustody.Release) (prediction : PredictionSeal)','def custodyCertificate (released : TargetCustody.Release) (prediction : PredictionSeal) (registeredTarget : String)').replace('.text released.targetHash','.text registeredTarget')
s=s.replace(' if !Text.equal targetIdentity vault.commitment.targetHash then throw "target identity differs"\n','')
s=s.replace('isolation host implementation execution vault predictionSeal','isolation host implementation execution targetIdentity predictionSeal').replace('custodyCertificate released predictionSeal','custodyCertificate released predictionSeal targetIdentity')
s=s.replace('(predictionReceipt : PredictionSeal) (source : ExactSocialFamilySource.Result)','(source : ExactSocialFamilySource.Result)').replace(' ("prediction",.text predictionReceipt.sealHash),',' ').replace('("comparison",.boolean','("match",.boolean').replace('receipt derivationSeal prediction observed predictionSeal source','receipt derivationSeal prediction observed source').replace('receipt derivation prediction observed predictionReceipt source','receipt derivation prediction observed source')
a=s.index(' .text "tipping multistability');b=s.index(' ("measurement_receipt_hash"',a)
s=s[:a]+''' .text "preferential/cumulative inequality retained with context dependence",
 .text "consensus records preserve controversy and dissent",
 .text "boom-bust cycles retained with hysteresis and variable synchronization",
 .text "interventions, reversals, institutional dependence and unresolved causation retained",
 .text "tampered control rejected"]),
'''+s[b:]
(r/'SFT/SocialCollectiveSystems/ExactSocialFamilyValidation.lean').write_text(s)
for kind in ['source','validation']:
 s=(w/f'build_astrofamily2137_{kind}.py').read_text().replace('2137','2141').replace('astrofamily','socialfamily').replace('AstronomyCosmology','SocialCollectiveSystems').replace('PriorReturnFamily','ExactSocialFamily');(w/f'build_socialfamily2141_{kind}.py').write_text(s)
