import SFT.Materials.OptWaveguideConfinementEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptWaveguideConfinementExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptWaveguideConfinementEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","OPT-007 uniquely retains incident-guided-lost-core-cladding-path-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptWaveguideConfinementEntryWitnesses.witnesses.map OptWaveguideConfinementEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptWaveguideConfinementEntryGrammar.candidates.map OptWaveguideConfinementEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptWaveguideConfinementEntryEvidence.registration sourceHash),("census",OptWaveguideConfinementEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptWaveguideConfinementEntryEvidence.closure ds),("controls",OptWaveguideConfinementEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptWaveguideConfinementExecution

namespace SFT.Materials.OptWaveguideConfinementExecution
open OptLedgerLaws
set_option maxRecDepth 4000
theorem exhaustedPath :
    guideReads 5 3 2 "core" "cladding" (fun _ => .ok ["in","out"]) (fun _ => .ok []) =
      .ok (5,3,2,"core","cladding",[],MechanicalLedgerLaws.ratio 3 5,MechanicalLedgerLaws.ratio 2 5,true) := by
  with_unfolding_all rfl
end SFT.Materials.OptWaveguideConfinementExecution
