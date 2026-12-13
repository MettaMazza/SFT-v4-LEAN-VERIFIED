import SFT.Materials.SoftActiveNonequilibriumEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftActiveNonequilibriumExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftActiveNonequilibriumEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","SOFT-010 uniquely retains agent-input-motion-dissipation-nonequilibrium-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftActiveNonequilibriumEntryWitnesses.witnesses.map SoftActiveNonequilibriumEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftActiveNonequilibriumEntryGrammar.candidates.map SoftActiveNonequilibriumEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftActiveNonequilibriumEntryEvidence.registration sourceHash),("census",SoftActiveNonequilibriumEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftActiveNonequilibriumEntryEvidence.closure ds),("controls",SoftActiveNonequilibriumEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftActiveNonequilibriumExecution
