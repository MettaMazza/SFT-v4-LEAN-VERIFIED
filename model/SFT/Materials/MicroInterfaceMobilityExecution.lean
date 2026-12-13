import SFT.Materials.MicroInterfaceMobilityEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroInterfaceMobilityExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroInterfaceMobilityEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","MICRO-008 uniquely retains oriented-interface-path-velocity-and-mobility-parts with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroInterfaceMobilityEntryWitnesses.witnesses.map MicroInterfaceMobilityEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroInterfaceMobilityEntryGrammar.candidates.map MicroInterfaceMobilityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroInterfaceMobilityEntryEvidence.registration sourceHash),("census",MicroInterfaceMobilityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroInterfaceMobilityEntryEvidence.closure ds),("controls",MicroInterfaceMobilityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroInterfaceMobilityExecution
