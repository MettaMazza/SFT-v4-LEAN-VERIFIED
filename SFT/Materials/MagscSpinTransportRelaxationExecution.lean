import SFT.Materials.MagscSpinTransportRelaxationEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscSpinTransportRelaxationExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscSpinTransportRelaxationEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","MAGSC-008 uniquely retains initial-retained-lost-spin-relaxation-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscSpinTransportRelaxationEntryWitnesses.witnesses.map MagscSpinTransportRelaxationEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscSpinTransportRelaxationEntryGrammar.candidates.map MagscSpinTransportRelaxationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscSpinTransportRelaxationEntryEvidence.registration sourceHash),("census",MagscSpinTransportRelaxationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscSpinTransportRelaxationEntryEvidence.closure ds),("controls",MagscSpinTransportRelaxationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscSpinTransportRelaxationExecution
