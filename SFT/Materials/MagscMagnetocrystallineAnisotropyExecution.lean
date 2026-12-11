import SFT.Materials.MagscMagnetocrystallineAnisotropyEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscMagnetocrystallineAnisotropyExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscMagnetocrystallineAnisotropyEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","MAGSC-006 uniquely retains easy-hard-crystal-axis-anisotropy-gap with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscMagnetocrystallineAnisotropyEntryWitnesses.witnesses.map MagscMagnetocrystallineAnisotropyEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscMagnetocrystallineAnisotropyEntryGrammar.candidates.map MagscMagnetocrystallineAnisotropyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscMagnetocrystallineAnisotropyEntryEvidence.registration sourceHash),("census",MagscMagnetocrystallineAnisotropyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscMagnetocrystallineAnisotropyEntryEvidence.closure ds),("controls",MagscMagnetocrystallineAnisotropyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscMagnetocrystallineAnisotropyExecution
