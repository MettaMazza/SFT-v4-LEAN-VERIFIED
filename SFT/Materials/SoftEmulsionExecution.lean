import SFT.Materials.SoftEmulsionEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftEmulsionExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftEmulsionEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","SOFT-005 uniquely retains droplet-phase-interface-shear-emulsion-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftEmulsionEntryWitnesses.witnesses.map SoftEmulsionEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftEmulsionEntryGrammar.candidates.map SoftEmulsionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftEmulsionEntryEvidence.registration sourceHash),("census",SoftEmulsionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftEmulsionEntryEvidence.closure ds),("controls",SoftEmulsionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftEmulsionExecution
