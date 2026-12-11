import SFT.Materials.ThermRadiativeTransportEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermRadiativeTransportExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermRadiativeTransportEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","THERM-004 uniquely retains spectral-directional-incident-reflected-transmitted-absorbed-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermRadiativeTransportEntryWitnesses.witnesses.map ThermRadiativeTransportEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermRadiativeTransportEntryGrammar.candidates.map ThermRadiativeTransportEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermRadiativeTransportEntryEvidence.registration sourceHash),("census",ThermRadiativeTransportEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermRadiativeTransportEntryEvidence.closure ds),("controls",ThermRadiativeTransportEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermRadiativeTransportExecution
