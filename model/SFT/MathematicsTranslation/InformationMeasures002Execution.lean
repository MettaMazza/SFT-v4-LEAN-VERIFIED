import SFT.MathematicsTranslation.InformationMeasures002
import SFT.MathematicsTranslation.Binding2028
import SFT.MathematicsTranslation.InformationMeasuresExecution
import SFT.MathematicsTranslation.ProductLaws

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.InformationMeasures002Execution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open InformationMeasures.Entry002

def binding := binding2028
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InformationMeasuresIndependent.witness 2 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match InformationKernel.candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("support","complete-canonical-support"), ("quantity","complete-generated-support-cardinality"), ("ledger","complete-retained-and-closed-ledger"), ("unit","support-and-unit-custody"), ("enumeration","complete-declared-measure-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, InformationMeasures.dimensions]
    refine Admitted.step (c := ⟨"complete-canonical-support",true,"Every source form and pair is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-generated-support-cardinality",true,"The exact quantity follows from generated supports and records."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-retained-and-closed-ledger",true,"Every source distinction is accounted once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"support-and-unit-custody",true,"Support base, width and conversion witness remain attached."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-measure-product",true,"Every declared structural coordinate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.InformationMeasures002Execution
