from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','ownership2160').replace('noomission_witness2149','ownership_witness2160').replace('NoOmissionProtocolAssembly','OwnershipLedger').replace('2149','2160').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['ownerCheck','returnsCheck','rootCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'ownership_witness2160.txt').write_text('''import SFT.CrossBranchSynthesis.OwnershipLedger
namespace SFT.CrossBranchSynthesis.OwnershipLedgerEntryWitnesses
open OwnershipLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.OwnershipLedgerEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
