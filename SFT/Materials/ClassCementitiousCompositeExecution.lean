import SFT.Materials.ClassCementitiousCompositeEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassCementitiousCompositeExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassCementitiousCompositeEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","CLASS-005 uniquely retains binder-aggregate-pore-hydration-composite-organization with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassCementitiousCompositeEntryWitnesses.witnesses.map ClassCementitiousCompositeEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassCementitiousCompositeEntryGrammar.candidates.map ClassCementitiousCompositeEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassCementitiousCompositeEntryEvidence.registration sourceHash),("census",ClassCementitiousCompositeEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassCementitiousCompositeEntryEvidence.closure ds),("controls",ClassCementitiousCompositeEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassCementitiousCompositeExecution
