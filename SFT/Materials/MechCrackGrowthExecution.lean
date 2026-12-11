import SFT.Materials.MechCrackGrowthEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechCrackGrowthExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechCrackGrowthEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","MECH-008 uniquely retains nondecreasing-crack-word-and-instability-boundary with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechCrackGrowthEntryWitnesses.witnesses.map MechCrackGrowthEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechCrackGrowthEntryGrammar.candidates.map MechCrackGrowthEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechCrackGrowthEntryEvidence.registration sourceHash),("census",MechCrackGrowthEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechCrackGrowthEntryEvidence.closure ds),("controls",MechCrackGrowthEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechCrackGrowthExecution
