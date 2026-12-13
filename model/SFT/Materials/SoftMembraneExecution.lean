import SFT.Materials.SoftMembraneEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftMembraneExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftMembraneEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","SOFT-006 uniquely retains layer-interface-transport-retention-membrane-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftMembraneEntryWitnesses.witnesses.map SoftMembraneEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftMembraneEntryGrammar.candidates.map SoftMembraneEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftMembraneEntryEvidence.registration sourceHash),("census",SoftMembraneEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftMembraneEntryEvidence.closure ds),("controls",SoftMembraneEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftMembraneExecution
