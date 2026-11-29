from pathlib import Path
import json,sys,importlib.util,hashlib
w=Path('work');stage=(w/'pinned_pericyclic1942').resolve();cid='SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'v3-runtime500').resolve()))
p=stage/'claims'/cid/'execution.py';spec=importlib.util.spec_from_file_location('pericyclic_original_execution1946',p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);execution=m.build_execution(stage)
pin=json.loads((w/'pericyclic1942_source_pin.json').read_text());actual=[str(x.relative_to(stage))for x in execution.source_files];assert actual==pin['source_manifest_files'],(actual,pin['source_manifest_files'])
expected=json.loads((w/'pericyclic1941_program_report.json').read_text())['source_hash_test_argument'];assert execution.program.registration.source_hash==expected
report={'status':'PASS','method':'Call actual pinned claims execution.py build_execution; compare exact ordered source_files and registration source hash with retained native programme comparison. No proof, programme or empirical replay.','source_commit':pin['commit'],'execution_source_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'source_files':actual,'source_hash':expected,'source_file_count':len(actual),'no_rerun_of_completed_verification':True}
(w/'pericyclic1946_source_assembly_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS actual V3 build_execution source order and hash:',len(actual),'files')
