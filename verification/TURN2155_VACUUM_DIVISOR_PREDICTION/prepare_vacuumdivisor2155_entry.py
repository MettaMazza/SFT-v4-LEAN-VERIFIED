from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','vacuumdivisor2155').replace('noomission_witness2149','vacuumdivisor_witness2155').replace('NoOmissionProtocolAssembly','VacuumDivisorPrediction').replace('2149','2155').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['divisorsCheck','identityCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'vacuumdivisor_witness2155.txt').write_text('''import SFT.CrossBranchSynthesis.VacuumDivisorPrediction
namespace SFT.CrossBranchSynthesis.VacuumDivisorPredictionEntryWitnesses
open VacuumDivisorPrediction
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.VacuumDivisorPredictionEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
