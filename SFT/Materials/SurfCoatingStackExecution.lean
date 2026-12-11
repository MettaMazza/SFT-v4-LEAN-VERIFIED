import SFT.Materials.SurfCoatingStackEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfCoatingStackExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfCoatingStackEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","SURF-004 uniquely retains substrate-layer-interface-process-word with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfCoatingStackEntryWitnesses.witnesses.map SurfCoatingStackEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfCoatingStackEntryGrammar.candidates.map SurfCoatingStackEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfCoatingStackEntryEvidence.registration sourceHash),("census",SurfCoatingStackEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfCoatingStackEntryEvidence.closure ds),("controls",SurfCoatingStackEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfCoatingStackExecution
