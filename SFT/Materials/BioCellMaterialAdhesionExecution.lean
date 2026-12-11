import SFT.Materials.BioCellMaterialAdhesionEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioCellMaterialAdhesionExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioCellMaterialAdhesionEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","BIO-004 uniquely retains presented-adherent-nonadherent-cell-material-interface with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioCellMaterialAdhesionEntryWitnesses.witnesses.map BioCellMaterialAdhesionEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioCellMaterialAdhesionEntryGrammar.candidates.map BioCellMaterialAdhesionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioCellMaterialAdhesionEntryEvidence.registration sourceHash),("census",BioCellMaterialAdhesionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioCellMaterialAdhesionEntryEvidence.closure ds),("controls",BioCellMaterialAdhesionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioCellMaterialAdhesionExecution
