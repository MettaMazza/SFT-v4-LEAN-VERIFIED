from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'PolymerEntryProgram2087.lean').read_text().replace('SFT.Chemistry','SFT.Physics').replace('PolymerMaterialsHandoff','TeslaResonantTransferEntry').replace('TeslaResonantTransferEntryEvidence.runControls','TeslaResonantTransferEntryControls.runControls');(r/'TeslaEntryProgram2091.lean').write_text(s)
s=(w/'build_polymer2087_entry_native.py').read_text().replace('polymer2087','tesla2091').replace('PolymerEntryProgram2087','TeslaEntryProgram2091').replace('SFT.Chemistry.PolymerMaterialsHandoff','SFT.Physics.TeslaResonantTransferEntry');(w/'build_tesla2091_entry_native.py').write_text(s)

p=w/'build_tesla2091_entry_native.py';s=p.read_text().replace('records=[];objects=[]',"extra=json.loads((w/'tesla2090_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\n\nrecords=[];objects=[]");p.write_text(s)
