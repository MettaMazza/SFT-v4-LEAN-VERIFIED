import SFT.Materials.ExtMagneticFieldEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtMagneticFieldExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtMagneticFieldEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","EXT-005 uniquely retains positive-magnetic-field-state-transition-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtMagneticFieldEntryWitnesses.witnesses.map ExtMagneticFieldEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtMagneticFieldEntryGrammar.candidates.map ExtMagneticFieldEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtMagneticFieldEntryEvidence.registration sourceHash),("census",ExtMagneticFieldEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtMagneticFieldEntryEvidence.closure ds),("controls",ExtMagneticFieldEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtMagneticFieldExecution
