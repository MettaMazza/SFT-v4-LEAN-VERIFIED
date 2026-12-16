import SFT.MathematicsTranslation.AIXExecution
import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ProductLaws
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AIXEntry2755
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def binding : AIXExecution.Binding := ⟨["census/computation_aix_001_002_target_registry_v1.json", "claims/SFT-COMP-AIX-CAUSAL-ATTENTION-TRANSFORMER-001/execution.py", "sft/computation/aix_001_002_laws_v1.py", "sft/computation/generated_law.py"],
  "sha256:75d067f89b4f82cecf80e61de7fa97ad004309e3a1ed696c87a0abaf5f1fe7ef",
  "claims/SFT-COMP-AIX-CAUSAL-ATTENTION-TRANSFORMER-001/independent_validator.py",
  "sha256:97b9470dff0ac9a20de08c36282f1e8d4758544e3cc7f7077b0b242299c7ef13",
  ⟨"sft-comp-aix-causal-attention-transformer-001-independent-python/1","sha256:eaa25c359e314bd81f3ed8832933168db01050e3430c4c8734b85b89e4a8c275"⟩⟩
def execute := AIXExecution.execute "SFT-COMP-AIX-CAUSAL-ATTENTION-TRANSFORMER-001" binding

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
def spec := AIXAttention.specFromChecks (List.replicate 7 true)
theorem primaryChecks : CausalAttentionParts.witnesses = some (List.replicate 7 true) := by first | decide +kernel | rfl
theorem sourceSpecification : AIXAttention.specification = .ok spec := by
  unfold AIXAttention.specification
  rw [primaryChecks]; rfl
theorem independentChecks : AIXIndependent.attentionChecks = some (List.replicate 5 true) := by first | decide +kernel | rfl
theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel
theorem fullDomain (cs : Coordinates) : cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs := product_exact _ _
theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize
theorem distinctNamesAndOneSurvivor :
    FiniteProductCensus.join (FormalKernel.candidateRecords spec) (survivorId spec) = true :=
  FiniteProductCensus.formal spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)
end SFT.MathematicsTranslation.AIXEntry2755
