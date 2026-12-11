import SFT.Materials.MagscVortexPinningEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscVortexPinningExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscVortexPinningEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","MAGSC-010 uniquely retains pinned-mobile-vortex-lattice-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscVortexPinningEntryWitnesses.witnesses.map MagscVortexPinningEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscVortexPinningEntryGrammar.candidates.map MagscVortexPinningEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscVortexPinningEntryEvidence.registration sourceHash),("census",MagscVortexPinningEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscVortexPinningEntryEvidence.closure ds),("controls",MagscVortexPinningEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscVortexPinningExecution
