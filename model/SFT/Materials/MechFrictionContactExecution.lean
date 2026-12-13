import SFT.Materials.MechFrictionContactEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechFrictionContactExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechFrictionContactEntryEvidence.registrationData ""
 ⟨registration.claimId,"012","MECH-012 uniquely retains tangential-normal-contact-population-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechFrictionContactEntryWitnesses.witnesses.map MechFrictionContactEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechFrictionContactEntryGrammar.candidates.map MechFrictionContactEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechFrictionContactEntryEvidence.registration sourceHash),("census",MechFrictionContactEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechFrictionContactEntryEvidence.closure ds),("controls",MechFrictionContactEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechFrictionContactExecution
