import SFT.Materials.SoftFoamEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftFoamExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftFoamEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","SOFT-003 uniquely retains cell-gas-retained-drained-foam-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftFoamEntryWitnesses.witnesses.map SoftFoamEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftFoamEntryGrammar.candidates.map SoftFoamEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftFoamEntryEvidence.registration sourceHash),("census",SoftFoamEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftFoamEntryEvidence.closure ds),("controls",SoftFoamEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftFoamExecution
