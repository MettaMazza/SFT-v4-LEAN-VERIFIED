import SFT.Materials.BioScaffoldPorosityConnectivityEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioScaffoldPorosityConnectivityExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioScaffoldPorosityConnectivityEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","BIO-003 uniquely retains pore-strut-link-class-spanning-scaffold with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioScaffoldPorosityConnectivityEntryWitnesses.witnesses.map BioScaffoldPorosityConnectivityEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioScaffoldPorosityConnectivityEntryGrammar.candidates.map BioScaffoldPorosityConnectivityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioScaffoldPorosityConnectivityEntryEvidence.registration sourceHash),("census",BioScaffoldPorosityConnectivityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioScaffoldPorosityConnectivityEntryEvidence.closure ds),("controls",BioScaffoldPorosityConnectivityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioScaffoldPorosityConnectivityExecution
