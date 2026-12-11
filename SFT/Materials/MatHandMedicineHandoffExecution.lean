import SFT.Materials.MatHandMedicineHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandMedicineHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandMedicineHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"003",MatHandMedicineHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandMedicineHandoffEntryWitnesses.witnesses.map MatHandMedicineHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandMedicineHandoffEntryGrammar.candidates.map MatHandMedicineHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandMedicineHandoffEntryEvidence.registration sourceHash),("census",MatHandMedicineHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandMedicineHandoffEntryEvidence.closure ds),("controls",MatHandMedicineHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandMedicineHandoffExecution
