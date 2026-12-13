import SFT.Materials.ProcThinFilmEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcThinFilmExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcThinFilmEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","PROC-005 uniquely retains substrate-layer-interface-growthstate-method with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcThinFilmEntryWitnesses.witnesses.map ProcThinFilmEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcThinFilmEntryGrammar.candidates.map ProcThinFilmEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcThinFilmEntryEvidence.registration sourceHash),("census",ProcThinFilmEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcThinFilmEntryEvidence.closure ds),("controls",ProcThinFilmEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcThinFilmExecution
