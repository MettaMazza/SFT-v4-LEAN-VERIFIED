from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(w/'prepare_noomission2149_entry.py').read_text().replace('noomission2149','predictionledger2159').replace('noomission_witness2149','predictionledger_witness2159').replace('NoOmissionProtocolAssembly','PredictionFalsificationLedger').replace('2149','2159').replace('EngineeringTranslation','CrossBranchSynthesis').replace('engineering_translation','cross_branch_synthesis').replace("['priorFiveCheck','sixthCheck','countCheck']","['countsCheck','controlsCheck','directionCheck']").replace("['authority','relation','record','controls','outcomes','safety','measurement','extension']","['authority','relation','types','enumeration','trace','evidence','closure','extension']")
(w/'predictionledger_witness2159.txt').write_text('''import SFT.CrossBranchSynthesis.PredictionFalsificationLedger
namespace SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
open PredictionFalsificationLedger
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.CrossBranchSynthesis.PredictionFalsificationLedgerEntryWitnesses
''')
exec(compile(s,__file__,'exec'))
