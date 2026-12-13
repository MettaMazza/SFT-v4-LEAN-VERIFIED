from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'PolymerEntryProgram2087.lean').read_text().replace('SFT.Chemistry','SFT.Physics').replace('PolymerMaterialsHandoff','TeslaCommonModesEntry').replace('TeslaCommonModesEntryEvidence.runControls','TeslaCommonModesEntryControls.runControls');(r/'TeslaEntryProgram2090.lean').write_text(s)
s=(w/'build_polymer2087_entry_native.py').read_text().replace('polymer2087','tesla2090').replace('PolymerEntryProgram2087','TeslaEntryProgram2090').replace('SFT.Chemistry.PolymerMaterialsHandoff','SFT.Physics.TeslaCommonModesEntry');(w/'build_tesla2090_entry_native.py').write_text(s)

p=w/'build_tesla2090_entry_native.py';s=p.read_text().replace('records=[];objects=[]',"extra=json.loads((w/'tesla2089_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\n\nrecords=[];objects=[]");p.write_text(s)
