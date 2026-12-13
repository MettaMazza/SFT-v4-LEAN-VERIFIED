import SFT.Materials.MechTensorStressStrainEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechTensorStressStrainExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechTensorStressStrainEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","MECH-001 uniquely retains axis-resolved-held-orientation-load-extension-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechTensorStressStrainEntryWitnesses.witnesses.map MechTensorStressStrainEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechTensorStressStrainEntryGrammar.candidates.map MechTensorStressStrainEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechTensorStressStrainEntryEvidence.registration sourceHash),("census",MechTensorStressStrainEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechTensorStressStrainEntryEvidence.closure ds),("controls",MechTensorStressStrainEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechTensorStressStrainExecution
