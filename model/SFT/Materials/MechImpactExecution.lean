import SFT.Materials.MechImpactEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechImpactExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechImpactEntryEvidence.registrationData ""
 ⟨registration.claimId,"011","MECH-011 uniquely retains input-absorption-rebound-damage-one-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechImpactEntryWitnesses.witnesses.map MechImpactEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechImpactEntryGrammar.candidates.map MechImpactEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechImpactEntryEvidence.registration sourceHash),("census",MechImpactEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechImpactEntryEvidence.closure ds),("controls",MechImpactEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechImpactExecution
