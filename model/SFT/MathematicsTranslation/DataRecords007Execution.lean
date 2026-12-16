import SFT.MathematicsTranslation.DataRecords007
import SFT.MathematicsTranslation.Binding2007
import SFT.MathematicsTranslation.DataRecordsExecution
import SFT.MathematicsTranslation.ProductLaws

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DataRecords007Execution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open DataRecords.Entry007

def binding := binding2007
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : DataRecordsIndependent.witness 7 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-source-bound-carrier"), ("identity","canonical-content-and-source-identity"), ("relation","payload-and-parent-version-identity"), ("custody","complete-provenance-custody"), ("enumeration","complete-declared-record-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, DataRecords.dimensions]
    refine Admitted.step (c := ⟨"complete-source-bound-carrier",true,"Every registered record identity occurs exactly once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"canonical-content-and-source-identity",true,"Exact content and retained source determine identity."⟩) rfl ?_
    refine Admitted.step (c := ⟨"payload-and-parent-version-identity",true,"The registered relation follows from complete record structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-provenance-custody",true,"Every transformation and parent record is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-record-product",true,"Every declared record coordinate is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation retains its chain to the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its boundary are exact and registered."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.DataRecords007Execution
