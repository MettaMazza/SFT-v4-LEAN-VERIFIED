from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','harmonic2154').replace('noomission_witness2149','harmonic_witness2154').replace('NoOmissionProtocolAssembly','SecondHarmonicIdentity').replace('2149','2154').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['doublingCheck','countCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'harmonic_witness2154.txt').write_text('''import SFT.CrossBranchSynthesis.SecondHarmonicIdentity
namespace SFT.CrossBranchSynthesis.SecondHarmonicIdentityEntryWitnesses
open SecondHarmonicIdentity
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.SecondHarmonicIdentityEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
