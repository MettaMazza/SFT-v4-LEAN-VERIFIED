from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','commondescent2152').replace('noomission_witness2149','commondescent_witness2152').replace('NoOmissionProtocolAssembly','CommonDescentIdentity').replace('2149','2152').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['orderCheck','typesCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'commondescent_witness2152.txt').write_text('''import SFT.CrossBranchSynthesis.CommonDescentIdentity
namespace SFT.CrossBranchSynthesis.CommonDescentIdentityEntryWitnesses
open CommonDescentIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.CommonDescentIdentityEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
