import SFT.Materials.MagscDomainsWallsEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscDomainsWallsExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscDomainsWallsEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","MAGSC-004 uniquely retains domain-wall-nucleation-growth-motion-disappearance with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscDomainsWallsEntryWitnesses.witnesses.map MagscDomainsWallsEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscDomainsWallsEntryGrammar.candidates.map MagscDomainsWallsEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscDomainsWallsEntryEvidence.registration sourceHash),("census",MagscDomainsWallsEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscDomainsWallsEntryEvidence.closure ds),("controls",MagscDomainsWallsEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscDomainsWallsExecution
