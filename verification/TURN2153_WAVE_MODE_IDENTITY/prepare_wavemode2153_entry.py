from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','wavemode2153').replace('noomission_witness2149','wavemode_witness2153').replace('NoOmissionProtocolAssembly','WaveModeIdentity').replace('2149','2153').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['countCheck','typesCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'wavemode_witness2153.txt').write_text('''import SFT.CrossBranchSynthesis.WaveModeIdentity
namespace SFT.CrossBranchSynthesis.WaveModeIdentityEntryWitnesses
open WaveModeIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.WaveModeIdentityEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
