import SFT.Materials.MicroDefectMigration
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroDefectMigrationEntryWitnesses
open MicroDefectMigration
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"adjacent-path","The registered three-step path retains two adjacent transitions on distinct axes.",test (migration [[1,1,1],[2,1,1],[2,2,1]]) (fun x => x.count == 2)⟩,⟨"terminal","Complete path custody reconstructs its terminal site.",test (migration [[1,1,1],[2,1,1],[2,2,1]]) (fun x => x.terminal == [2,2,1])⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroDefectMigrationEntryWitnesses
