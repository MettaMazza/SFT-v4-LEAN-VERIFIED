import SFT.Materials.MechWorkHardeningEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechWorkHardeningExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechWorkHardeningEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","MECH-006 uniquely retains history-bound-increased-later-yield-count with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechWorkHardeningEntryWitnesses.witnesses.map MechWorkHardeningEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechWorkHardeningEntryGrammar.candidates.map MechWorkHardeningEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechWorkHardeningEntryEvidence.registration sourceHash),("census",MechWorkHardeningEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechWorkHardeningEntryEvidence.closure ds),("controls",MechWorkHardeningEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechWorkHardeningExecution
