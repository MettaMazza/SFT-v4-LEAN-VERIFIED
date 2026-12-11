import SFT.Materials.MatHandAstronomyHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandAstronomyHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandAstronomyHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"005",MatHandAstronomyHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandAstronomyHandoffEntryWitnesses.witnesses.map MatHandAstronomyHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandAstronomyHandoffEntryGrammar.candidates.map MatHandAstronomyHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandAstronomyHandoffEntryEvidence.registration sourceHash),("census",MatHandAstronomyHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandAstronomyHandoffEntryEvidence.closure ds),("controls",MatHandAstronomyHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandAstronomyHandoffExecution
