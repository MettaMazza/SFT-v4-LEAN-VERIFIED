import SFT.Materials.CrysStackingFaultDiffractionEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysStackingFaultDiffractionExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysStackingFaultDiffractionEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","CRYS-005 uniquely retains cyclic-layer-successor-fault-and-diffraction-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysStackingFaultDiffractionEntryWitnesses.witnesses.map CrysStackingFaultDiffractionEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysStackingFaultDiffractionEntryGrammar.candidates.map CrysStackingFaultDiffractionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysStackingFaultDiffractionEntryEvidence.registration sourceHash),("census",CrysStackingFaultDiffractionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysStackingFaultDiffractionEntryEvidence.closure ds),("controls",CrysStackingFaultDiffractionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysStackingFaultDiffractionExecution
