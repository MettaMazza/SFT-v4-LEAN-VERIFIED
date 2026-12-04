from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','terminalassembly2161').replace('noomission_witness2149','terminalassembly_witness2161').replace('NoOmissionProtocolAssembly','RootTracedTerminalAssembly').replace('2149','2161').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['inputCheck','graphCheck','edgesCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'terminalassembly_witness2161.txt').write_text('''import SFT.CrossBranchSynthesis.RootTracedTerminalAssembly
namespace SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryWitnesses
open RootTracedTerminalAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
