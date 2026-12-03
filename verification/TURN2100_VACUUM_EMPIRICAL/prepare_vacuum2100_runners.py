from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
for kind in ['Direct','Validation']:
 s=(r/f'Tesla{kind}StreamingProgram2092.lean').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100')
 a=s.index(' let sources ← IO.ofExcept (items input "sources")');b=s.index(' let mut files',a)
 s=s[:a]+''' let q ← IO.ofExcept (items input "pax_pages" >>= fun xs=>xs.mapM Lean.Json.getStr?)
 let d ← IO.ofExcept (field input "prosecution" >>= convert (raw.utf8ByteSize+1))
 let t ← IO.ofExcept (text input "zero_point")
 let e ← IO.ofExcept (text input "casimir")
 let s ← IO.ofExcept (text input "microscope")
 let texts : SourceTexts := ⟨q,d,t,e,s⟩
'''+s[b:]
 s=s.replace('quarterPages:=[]','paxPages:=[]').replace('missing_quarter_text','missing_pax_text')
 s=s.replace('[pdfText q,htmlText d,pdfText t,pdfText e,htmlText s]','[pdfText q, (← IO.ofExcept (ocrText d)),htmlText t,htmlText e,htmlText s]')
 (r/f'Vacuum{kind}StreamingProgram2100.lean').write_text(s)
 s=(w/f'build_tesla2092_{kind.lower()}_streaming_native.py').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100').replace(f'Tesla{kind}StreamingProgram2092',f'Vacuum{kind}StreamingProgram2100')
 s=s.replace("extra=json.loads((w/'vacuum2100_validation_native_build.json').read_text())","extra=json.loads((w/'tesla2092_validation_native_build.json').read_text())")
 marker='records=[]'
 assert marker in s
 extra="for receipt_name in ['vacuum2098_entry_program_native_build.json','tesla2092_direct_streaming_native_build.json','tesla2092_validation_streaming_native_build.json']:\n extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'\n for row in extra['modules']:shared_modules[row['module']]=row\n\n"
 s=s.replace(marker,extra+marker)
 (w/f'build_vacuum2100_{kind.lower()}_streaming_native.py').write_text(s)
s=(r/'TeslaEntryProgram2092.lean').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation');(r/'VacuumEntryProgram2100.lean').write_text(s)
s=(w/'build_tesla2092_entry_native.py').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100').replace('TeslaEntryProgram2092','VacuumEntryProgram2100');s=s.replace('records=[]',extra+'records=[]');(w/'build_vacuum2100_entry_native.py').write_text(s)
for name in ['entry_current','outputs','validation']:
 s=(w/f'check_tesla2092_{name}.py').read_text().replace('TeslaFamilyObservation','VacuumFamilyObservation').replace('tesla2092','vacuum2100').replace('tesla_resonance_family','vacuum_inertia_drive_family').replace('TESLA-RESONANCE-FAMILY-082','VACUUM-INERTIA-DRIVE-FAMILY-087');(w/f'check_vacuum2100_{name}.py').write_text(s)
