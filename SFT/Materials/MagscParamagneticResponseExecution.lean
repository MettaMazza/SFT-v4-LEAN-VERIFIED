import SFT.Materials.MagscParamagneticResponseEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscParamagneticResponseExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscParamagneticResponseEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","MAGSC-001 uniquely retains parallel-moment-field-susceptibility-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscParamagneticResponseEntryWitnesses.witnesses.map MagscParamagneticResponseEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscParamagneticResponseEntryGrammar.candidates.map MagscParamagneticResponseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscParamagneticResponseEntryEvidence.registration sourceHash),("census",MagscParamagneticResponseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscParamagneticResponseEntryEvidence.closure ds),("controls",MagscParamagneticResponseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscParamagneticResponseExecution
