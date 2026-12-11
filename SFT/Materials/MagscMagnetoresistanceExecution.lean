import SFT.Materials.MagscMagnetoresistanceEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscMagnetoresistanceExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscMagnetoresistanceEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","MAGSC-007 uniquely retains base-field-response-orientation-magnetoresistance with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscMagnetoresistanceEntryWitnesses.witnesses.map MagscMagnetoresistanceEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscMagnetoresistanceEntryGrammar.candidates.map MagscMagnetoresistanceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscMagnetoresistanceEntryEvidence.registration sourceHash),("census",MagscMagnetoresistanceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscMagnetoresistanceEntryEvidence.closure ds),("controls",MagscMagnetoresistanceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscMagnetoresistanceExecution
