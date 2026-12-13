import SFT.Materials.SurfTribofilmEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfTribofilmExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfTribofilmEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","SURF-007 uniquely retains film-substrate-covered-uncovered-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfTribofilmEntryWitnesses.witnesses.map SurfTribofilmEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfTribofilmEntryGrammar.candidates.map SurfTribofilmEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfTribofilmEntryEvidence.registration sourceHash),("census",SurfTribofilmEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfTribofilmEntryEvidence.closure ds),("controls",SurfTribofilmEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfTribofilmExecution
