import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ChannelForms004
import SFT.MathematicsTranslation.Binding2074
import SFT.MathematicsTranslation.ChannelFormsExecution
import SFT.MathematicsTranslation.ProductLaws

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ChannelForms004Execution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open ChannelForms.Entry004

def binding := binding2074
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ChannelFormsIndependent.witness 4 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  FiniteProductCensus.join (InformationKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.info spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","complete-input-output-carriers"), ("relation","maximum-distinguishable-single-use-codebook"), ("observation","declared-output-observation-custody"), ("resource","exact-code-forms-per-registered-use"), ("enumeration","complete-declared-channel-product"), ("provenance","root-bound-forward-forcing"), ("target","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ChannelForms.dimensions]
    refine Admitted.step (c := ⟨"complete-input-output-carriers",true,"Every input and output form is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"maximum-distinguishable-single-use-codebook",true,"The complete generated relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-output-observation-custody",true,"Every output class and source microform is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-code-forms-per-registered-use",true,"Capacity retains code forms and use/resource units."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-channel-product",true,"Every declared relation and codebook is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ChannelForms004Execution
