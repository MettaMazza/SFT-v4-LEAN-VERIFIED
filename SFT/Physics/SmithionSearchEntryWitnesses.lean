import SFT.Physics.SmithionSearchSignatures
namespace SFT.Physics.SmithionSearchEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def darkCheck : Bool := match SmithionSearchSignatures.smithionSearchSignatures with
 | .error _=>false
 | .ok xs=>xs.all fun (_,s)=>s.electromagneticChargeRecord=="empty-One" && s.crossFibreNuclearRecoilCarrier=="empty-One"
def gravityCheck : Bool := match SmithionSearchSignatures.smithionSearchSignatures with
 | .error _=>false
 | .ok xs=>xs.all fun (_,s)=>s.gravitationalResponse==NewSectorPhenotype.one
def jetsCheck : Bool := match SmithionSearchSignatures.smithionSearchSignatures with
 | .error _=>false
 | .ok xs=>(xs.map fun (_,s)=>s.confiningJetCarriers)==[24,48]
def boundCheck : Bool := match SmithionSearchSignatures.smithionSearchSignatures with
 | .error _=>false
 | .ok xs=>(xs.map fun (_,s)=>s.neutralBoundConstituents)==[5,7]
def witnesses : List Witness := [⟨"dark","Both new-sector singlets have empty electromagnetic and cross-fibre nuclear records.",darkCheck⟩,⟨"gravity","Both retain universal gravitational response at the One.",gravityCheck⟩,⟨"jets","The two confining carrier classes contain 24 and 48 states.",jetsCheck⟩,⟨"bound-states","The neutral bound-state constituent counts are five and seven.",boundCheck⟩]
theorem darkCheckPassed : darkCheck=true := rfl
theorem gravityCheckPassed : gravityCheck=true := rfl
theorem jetsCheckPassed : jetsCheck=true := rfl
theorem boundCheckPassed : boundCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.SmithionSearchEntryWitnesses
