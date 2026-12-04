from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','positiveboundary2156').replace('noomission_witness2149','positiveboundary_witness2156').replace('NoOmissionProtocolAssembly','PositiveObservableBoundary').replace('2149','2156').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['positiveCheck','absenceCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'positiveboundary_witness2156.txt').write_text('''import SFT.CrossBranchSynthesis.PositiveObservableBoundary
namespace SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryWitnesses
open PositiveObservableBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
