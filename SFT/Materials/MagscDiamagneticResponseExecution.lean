import SFT.Materials.MagscDiamagneticResponseEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscDiamagneticResponseExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscDiamagneticResponseEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","MAGSC-002 uniquely retains opposed-moment-field-susceptibility-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscDiamagneticResponseEntryWitnesses.witnesses.map MagscDiamagneticResponseEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscDiamagneticResponseEntryGrammar.candidates.map MagscDiamagneticResponseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscDiamagneticResponseEntryEvidence.registration sourceHash),("census",MagscDiamagneticResponseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscDiamagneticResponseEntryEvidence.closure ds),("controls",MagscDiamagneticResponseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscDiamagneticResponseExecution
