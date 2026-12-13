import SFT.Materials.MatHandEngineeringHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandEngineeringHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandEngineeringHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"001",MatHandEngineeringHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandEngineeringHandoffEntryWitnesses.witnesses.map MatHandEngineeringHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandEngineeringHandoffEntryGrammar.candidates.map MatHandEngineeringHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandEngineeringHandoffEntryEvidence.registration sourceHash),("census",MatHandEngineeringHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandEngineeringHandoffEntryEvidence.closure ds),("controls",MatHandEngineeringHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandEngineeringHandoffExecution
