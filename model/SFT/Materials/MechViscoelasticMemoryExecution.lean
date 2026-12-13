import SFT.Materials.MechViscoelasticMemoryEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechViscoelasticMemoryExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechViscoelasticMemoryEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","MECH-003 uniquely retains complete-loading-memory-recovery-remainder-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechViscoelasticMemoryEntryWitnesses.witnesses.map MechViscoelasticMemoryEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechViscoelasticMemoryEntryGrammar.candidates.map MechViscoelasticMemoryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechViscoelasticMemoryEntryEvidence.registration sourceHash),("census",MechViscoelasticMemoryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechViscoelasticMemoryEntryEvidence.closure ds),("controls",MechViscoelasticMemoryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechViscoelasticMemoryExecution
