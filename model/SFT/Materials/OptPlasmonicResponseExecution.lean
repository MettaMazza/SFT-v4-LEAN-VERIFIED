import SFT.Materials.OptPlasmonicResponseEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptPlasmonicResponseExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptPlasmonicResponseEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","OPT-009 uniquely retains interface-collective-dissipated-plasmonic-mode-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptPlasmonicResponseEntryWitnesses.witnesses.map OptPlasmonicResponseEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptPlasmonicResponseEntryGrammar.candidates.map OptPlasmonicResponseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptPlasmonicResponseEntryEvidence.registration sourceHash),("census",OptPlasmonicResponseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptPlasmonicResponseEntryEvidence.closure ds),("controls",OptPlasmonicResponseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptPlasmonicResponseExecution
