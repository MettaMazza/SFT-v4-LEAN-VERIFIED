import SFT.Materials.MatHandBiologyHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandBiologyHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandBiologyHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"002",MatHandBiologyHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandBiologyHandoffEntryWitnesses.witnesses.map MatHandBiologyHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandBiologyHandoffEntryGrammar.candidates.map MatHandBiologyHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandBiologyHandoffEntryEvidence.registration sourceHash),("census",MatHandBiologyHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandBiologyHandoffEntryEvidence.closure ds),("controls",MatHandBiologyHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandBiologyHandoffExecution
