import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ReversibleCensus
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FiniteProductCensus
private theorem productPass (s : LawSpec) (hs : s.dimensions.all FiniteProductIdentities.compatible = true)
 (hu : oneMatch s = true) :
 join (.ok ((product s.dimensions).map candidateOf)) (survivorId s) = true := by
 cases h : survivorId s with
 | error _ => unfold oneMatch at hu; rw [h] at hu; cases hu
 | ok id =>
   have hh := FiniteProductIdentities.collision s.dimensions hs
   unfold oneMatch at hu
   rw [h] at hu
   change ((((product s.dimensions).map candidateOf).filter fun r => r.candidateId == id).length == 1) = true at hu
   change artifactPass _ id = true
   unfold artifactPass
   rw [hu,hh]; rfl

theorem reversible (s : LawSpec) (hv : ReversibleKernel.validate s = .ok ())
 (hs : s.dimensions.all FiniteProductIdentities.compatible = true) (hu : oneMatch s = true) :
 join (ReversibleKernel.candidateRecords s) (survivorId s) = true := by
  unfold ReversibleKernel.candidateRecords
  rw [hv]
  exact productPass s hs hu
end SFT.MathematicsTranslation.ReversibleCensus
