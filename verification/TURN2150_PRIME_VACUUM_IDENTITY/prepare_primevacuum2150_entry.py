from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','primevacuum2150').replace('noomission_witness2149','primevacuum_witness2150').replace('NoOmissionProtocolAssembly','PrimeVacuumIdentity').replace('2149','2150').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['rowsCheck','PriorInput.inputCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'primevacuum_witness2150.txt').write_text('''import SFT.CrossBranchSynthesis.PrimeVacuumIdentity
import SFT.CrossBranchSynthesis.PriorInput
namespace SFT.CrossBranchSynthesis.PrimeVacuumIdentityEntryWitnesses
open PrimeVacuumIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PrimeVacuumIdentityEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
