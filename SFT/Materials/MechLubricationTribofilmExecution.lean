import SFT.Materials.MechLubricationTribofilmEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechLubricationTribofilmExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechLubricationTribofilmEntryEvidence.registrationData ""
 ⟨registration.claimId,"013","MECH-013 uniquely retains bare-film-held-film-broken-transition-word with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechLubricationTribofilmEntryWitnesses.witnesses.map MechLubricationTribofilmEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechLubricationTribofilmEntryGrammar.candidates.map MechLubricationTribofilmEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechLubricationTribofilmEntryEvidence.registration sourceHash),("census",MechLubricationTribofilmEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechLubricationTribofilmEntryEvidence.closure ds),("controls",MechLubricationTribofilmEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechLubricationTribofilmExecution
