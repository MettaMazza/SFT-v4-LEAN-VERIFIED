from pathlib import Path
import hashlib,json
w=Path('work');p=w/'protocolfamily2147_entry_program_native_build.json';r=json.load(open(p));assert r['status']=='PASS';out=Path('/Volumes/One Touch/SFT native runtime/protocolfamily2147_entry_program_native');fixed=[]
for row in r['modules']:
 existing=Path(row.get('reused_object',str(Path(row['generated_c']).with_suffix('.o'))))
 if existing.exists() and hashlib.sha256(existing.read_bytes()).hexdigest()==row['object_sha256']:continue
 obj=out/(row['module']+'.o');assert obj.exists()and hashlib.sha256(obj.read_bytes()).hexdigest()==row['object_sha256'],row['module'];row['reused_object']=str(obj);fixed.append(row['module'])
p.write_text(json.dumps(r,indent=2)+'\n')
(w/'protocolfamily2147_object_paths_report.json').write_text(json.dumps(dict(status='PASS',corrected_modules=fixed,change='Recorded actual existing native object paths; source, generated C, object bytes and all proof evidence unchanged.'),indent=2)+'\n')
print('Retained actual hash-verified paths for',len(fixed),'existing native objects')
