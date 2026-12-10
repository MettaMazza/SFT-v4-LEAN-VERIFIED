import SFT.Materials.CrysStructureFactorEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysStructureFactorExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysStructureFactorEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","CRYS-002 uniquely retains finite-scatterer-position-phase-composition with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysStructureFactorEntryWitnesses.witnesses.map CrysStructureFactorEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysStructureFactorEntryGrammar.candidates.map CrysStructureFactorEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysStructureFactorEntryEvidence.registration sourceHash),("census",CrysStructureFactorEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysStructureFactorEntryEvidence.closure ds),("controls",CrysStructureFactorEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysStructureFactorExecution
