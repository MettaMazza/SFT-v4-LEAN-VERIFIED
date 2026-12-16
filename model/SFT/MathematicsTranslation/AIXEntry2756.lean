import SFT.MathematicsTranslation.AIXExecution
import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ProductLaws
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AIXEntry2756
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def binding : AIXExecution.Binding := ⟨["census/computation_aix_001_002_target_registry_v1.json", "claims/SFT-COMP-AIX-EXACT-TEACHER-LEARNING-002/execution.py", "sft/computation/aix_001_002_laws_v1.py", "sft/computation/generated_law.py"],
  "sha256:99f9018c886ac1c58fbea9271b9b37f6faddd9c606c27d2f30be25ed20ebf92c",
  "claims/SFT-COMP-AIX-EXACT-TEACHER-LEARNING-002/independent_validator.py",
  "sha256:fffb35ebeb6f858c28140645756ba9a19a61a1e16b0584c13171c25d71f03627",
  ⟨"sft-comp-aix-exact-teacher-learning-002-independent-python/1","sha256:c3514732e31193d6e2f3af45d838b9900a1939582e3a730e4da9cd80d6aa7fdd"⟩⟩
def execute := AIXExecution.execute "SFT-COMP-AIX-EXACT-TEACHER-LEARNING-002" binding

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
def spec := AIXLearning.specFromChecks (List.replicate 7 true)
theorem primaryChecks : ExactTeacherPartition.witnesses = Except.ok (List.replicate 7 true) := by first | decide +kernel | rfl
theorem sourceSpecification : AIXLearning.specification = .ok spec := by
  unfold AIXLearning.specification
  rw [primaryChecks]; rfl
theorem independentChecks : AIXIndependent.teacherChecks = Except.ok (List.replicate 7 true) := by first | decide +kernel | rfl
theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel
theorem fullDomain (cs : Coordinates) : cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs := product_exact _ _
theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize
theorem distinctNamesAndOneSurvivor :
    FiniteProductCensus.join (FormalKernel.candidateRecords spec) (survivorId spec) = true :=
  FiniteProductCensus.formal spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)
end SFT.MathematicsTranslation.AIXEntry2756
