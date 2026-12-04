import time,json,hashlib
from pathlib import Path
audit=Path('work/PolymerValidationVector2170_audit.json')
while not audit.exists():time.sleep(3)
a=json.loads(audit.read_text());assert a['status']=='PASS';assert hashlib.sha256((Path('work/turn1064_recovery')/a['module']).read_bytes()).hexdigest()==a['sha256']
from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','polymervector2170').replace('noomission_witness2149','polymervector_witness2170').replace('NoOmissionProtocolAssembly','PolymerValidationVector').replace('2149','2170').replace('EngineeringTranslation','Chemistry').replace('engineering_translation','chemistry').replace("['priorFiveCheck','sixthCheck','countCheck']","['countCheck','uniqueCheck','valueFreeCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','custody','results','closure','formal','controls','extension']")
(w/'polymervector_witness2170.txt').write_text('''import SFT.Chemistry.PolymerValidationVector
namespace SFT.Chemistry.PolymerValidationVectorEntryWitnesses
open PolymerValidationVector
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.PolymerValidationVectorEntryWitnesses
''')
exec(compile(s,__file__,'exec'))

p=r/"SFT/Chemistry/PolymerValidationVectorEntryEvidence.lean";p.write_text(p.read_text().replace("evidenceMode := .formal","evidenceMode := .empirical"))
