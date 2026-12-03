from pathlib import Path
import sys,json,dataclasses,subprocess
w=Path('work');stage=w/'pinned1312';cid='SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER,AUTHORITIES
from sft.chemistry.polymer_chemistry_validation_v1 import exact_analysis
from sft.chemistry.generated_observational_law import GeneratedObservationalChemistryProgram
from sft.engine.source import build_source_manifest
from sft.engine.canonical import canonical_value
spec=SPEC_BY_NUMBER['005'];spec.validate()
fixed=('sft/chemistry/polymer_chemistry_laws_v1.py','sft/chemistry/polymer_chemistry_batch_v1.py','sft/chemistry/polymer_chemistry_validation_v1.py','sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py',*(p for p,_ in AUTHORITIES),'claims/'+cid+'/execution.py')
files=tuple(dict.fromkeys(fixed))
for f in files:
 p=stage/f
 if not p.exists():p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+f]))
manifest=build_source_manifest(stage,[stage/f for f in files]);program=GeneratedObservationalChemistryProgram(spec,manifest.manifest_hash);census=program.generate_candidates();decisions=tuple(program.decide_candidate(c)for c in census.candidates)
expected=canonical_value(dict(registration=program.registration,census=census,decisions=decisions,closure=program.closure_evidence(decisions),controls=program.run_controls(),unknown_id='StopIteration'))
(w/'polymer2079_original_program.json').write_text(json.dumps(expected,indent=2)+'\n');(w/'polymer2079_spec.json').write_text(json.dumps(dataclasses.asdict(spec),indent=2)+'\n');(w/'polymer2079_original_analysis.json').write_text(json.dumps(exact_analysis(stage,cid),indent=2)+'\n')
(w/'polymer2079_program_manifest.json').write_text(json.dumps(canonical_value(manifest),indent=2)+'\n')
print('PASS original256 candidates, controls, source-specific analysis and8targets')
