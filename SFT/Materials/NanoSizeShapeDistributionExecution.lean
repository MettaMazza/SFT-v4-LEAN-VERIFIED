import SFT.Materials.NanoSizeShapeDistributionEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoSizeShapeDistributionExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoSizeShapeDistributionEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","NANO-001 uniquely retains particle-identity-three-dimension-shape-complete-distribution with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoSizeShapeDistributionEntryWitnesses.witnesses.map NanoSizeShapeDistributionEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoSizeShapeDistributionEntryGrammar.candidates.map NanoSizeShapeDistributionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoSizeShapeDistributionEntryEvidence.registration sourceHash),("census",NanoSizeShapeDistributionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoSizeShapeDistributionEntryEvidence.closure ds),("controls",NanoSizeShapeDistributionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoSizeShapeDistributionExecution
