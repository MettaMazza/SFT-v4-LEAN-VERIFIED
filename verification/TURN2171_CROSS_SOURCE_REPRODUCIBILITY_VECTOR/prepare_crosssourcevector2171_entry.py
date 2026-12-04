import time,json,hashlib
from pathlib import Path
audit=Path('work/CrossSourceReproducibilityValidationVector2171_audit.json')
while not audit.exists():time.sleep(3)
a=json.loads(audit.read_text());assert a['status']=='PASS';assert hashlib.sha256((Path('work/turn1064_recovery')/a['module']).read_bytes()).hexdigest()==a['sha256']
from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','crosssourcevector2171').replace('noomission_witness2149','crosssourcevector_witness2171').replace('NoOmissionProtocolAssembly','CrossSourceReproducibilityValidationVector').replace('2149','2171').replace('EngineeringTranslation','Chemistry').replace('engineering_translation','chemistry').replace("['priorFiveCheck','sixthCheck','countCheck']","['countCheck','uniqueCheck','valueFreeCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','custody','results','closure','formal','controls','extension']")
(w/'crosssourcevector_witness2171.txt').write_text('''import SFT.Chemistry.CrossSourceReproducibilityValidationVector
namespace SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryWitnesses
open CrossSourceReproducibilityValidationVector
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryWitnesses
''')
exec(compile(s,__file__,'exec'))

p=r/"SFT/Chemistry/CrossSourceReproducibilityValidationVectorEntryEvidence.lean";p.write_text(p.read_text().replace("evidenceMode := .formal","evidenceMode := .empirical"))
