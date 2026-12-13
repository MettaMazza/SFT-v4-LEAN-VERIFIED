from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','commonlock2151').replace('noomission_witness2149','commonlock_witness2151').replace('NoOmissionProtocolAssembly','CommonLockIdentity').replace('2149','2151').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['foldCheck','typesCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'commonlock_witness2151.txt').write_text('''import SFT.CrossBranchSynthesis.CommonLockIdentity
namespace SFT.CrossBranchSynthesis.CommonLockIdentityEntryWitnesses
open CommonLockIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.CommonLockIdentityEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
