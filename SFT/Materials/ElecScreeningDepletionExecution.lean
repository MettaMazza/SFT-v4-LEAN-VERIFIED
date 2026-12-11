import SFT.Materials.ElecScreeningDepletionEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecScreeningDepletionExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecScreeningDepletionEntryEvidence.registrationData ""
 ⟨registration.claimId,"011","ELEC-011 uniquely retains accumulation-depletion-inversion-screening-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecScreeningDepletionEntryWitnesses.witnesses.map ElecScreeningDepletionEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecScreeningDepletionEntryGrammar.candidates.map ElecScreeningDepletionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecScreeningDepletionEntryEvidence.registration sourceHash),("census",ElecScreeningDepletionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecScreeningDepletionEntryEvidence.closure ds),("controls",ElecScreeningDepletionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecScreeningDepletionExecution
