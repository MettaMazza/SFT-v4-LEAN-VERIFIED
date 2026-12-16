import SFT.MathematicsTranslation.FiniteProductIdentities
import SFT.MathematicsTranslation.InformationKernel
import SFT.MathematicsTranslation.FormalKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FiniteProductCensus
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def join (rs : Except String (List Candidate)) (sid : Except String String) : Bool :=
 match rs,sid with
 | .ok rows,.ok id => artifactPass rows id
 | _,_ => false
def oneMatch (s : LawSpec) := match survivorId s with
 | .ok id => (((product s.dimensions).map candidateOf).filter fun (r : Candidate) => r.candidateId == id).length == 1
 | _ => false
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

theorem info (s : LawSpec) (hv : InformationKernel.validate s = .ok ())
 (hs : s.dimensions.all FiniteProductIdentities.compatible = true) (hu : oneMatch s = true) :
 join (InformationKernel.candidateRecords s) (survivorId s) = true := by
  unfold InformationKernel.candidateRecords
  rw [hv]
  exact productPass s hs hu
theorem formal (s : LawSpec) (hv : FormalKernel.validate s = .ok ())
 (hs : s.dimensions.all FiniteProductIdentities.compatible = true) (hu : oneMatch s = true) :
 join (FormalKernel.candidateRecords s) (survivorId s) = true := by
  unfold FormalKernel.candidateRecords
  rw [hv]
  exact productPass s hs hu
end SFT.MathematicsTranslation.FiniteProductCensus
