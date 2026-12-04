import time,json,hashlib
from pathlib import Path
audit=Path('work/EquilibriumValidationVector2164_audit.json')
while not audit.exists():time.sleep(3)
a=json.loads(audit.read_text());assert a['status']=='PASS';assert hashlib.sha256((Path('work/turn1064_recovery')/a['module']).read_bytes()).hexdigest()==a['sha256']
from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','equilibriumvector2164').replace('noomission_witness2149','equilibriumvector_witness2164').replace('NoOmissionProtocolAssembly','EquilibriumValidationVector').replace('2149','2164').replace('EngineeringTranslation','Chemistry').replace('engineering_translation','chemistry').replace("['priorFiveCheck','sixthCheck','countCheck']","['countCheck','uniqueCheck','valueFreeCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','custody','results','closure','formal','controls','extension']")
(w/'equilibriumvector_witness2164.txt').write_text('''import SFT.Chemistry.EquilibriumValidationVector
namespace SFT.Chemistry.EquilibriumValidationVectorEntryWitnesses
open EquilibriumValidationVector
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.EquilibriumValidationVectorEntryWitnesses
''')
exec(compile(s,__file__,'exec'))

p=r/"SFT/Chemistry/EquilibriumValidationVectorEntryEvidence.lean";p.write_text(p.read_text().replace("evidenceMode := .formal","evidenceMode := .empirical"))
