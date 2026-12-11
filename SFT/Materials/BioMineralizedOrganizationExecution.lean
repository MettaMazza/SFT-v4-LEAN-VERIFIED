import SFT.Materials.BioMineralizedOrganizationEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioMineralizedOrganizationExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioMineralizedOrganizationEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","BIO-007 uniquely retains organic-mineral-pore-identity-structure with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioMineralizedOrganizationEntryWitnesses.witnesses.map BioMineralizedOrganizationEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioMineralizedOrganizationEntryGrammar.candidates.map BioMineralizedOrganizationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioMineralizedOrganizationEntryEvidence.registration sourceHash),("census",BioMineralizedOrganizationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioMineralizedOrganizationEntryEvidence.closure ds),("controls",BioMineralizedOrganizationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioMineralizedOrganizationExecution
