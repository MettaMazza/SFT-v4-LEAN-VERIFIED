import SFT.Materials.MatHandEarthHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandEarthHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandEarthHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"004",MatHandEarthHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandEarthHandoffEntryWitnesses.witnesses.map MatHandEarthHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandEarthHandoffEntryGrammar.candidates.map MatHandEarthHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandEarthHandoffEntryEvidence.registration sourceHash),("census",MatHandEarthHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandEarthHandoffEntryEvidence.closure ds),("controls",MatHandEarthHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandEarthHandoffExecution
