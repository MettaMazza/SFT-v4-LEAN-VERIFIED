from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','teslaassembly2157').replace('noomission_witness2149','teslaassembly_witness2157').replace('NoOmissionProtocolAssembly','TeslaCorrespondenceAssembly').replace('2149','2157').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['typedCheck','adverseCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'teslaassembly_witness2157.txt').write_text('''import SFT.CrossBranchSynthesis.TeslaCorrespondenceAssembly
namespace SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryWitnesses
open TeslaCorrespondenceAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
