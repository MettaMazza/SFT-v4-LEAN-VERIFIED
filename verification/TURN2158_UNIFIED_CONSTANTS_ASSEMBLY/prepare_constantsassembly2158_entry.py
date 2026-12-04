from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','constantsassembly2158').replace('noomission_witness2149','constantsassembly_witness2158').replace('NoOmissionProtocolAssembly','UnifiedConstantsAssembly').replace('2149','2158').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['rootCheck','traceCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'constantsassembly_witness2158.txt').write_text('''import SFT.CrossBranchSynthesis.UnifiedConstantsAssembly
namespace SFT.CrossBranchSynthesis.UnifiedConstantsAssemblyEntryWitnesses
open UnifiedConstantsAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.UnifiedConstantsAssemblyEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
