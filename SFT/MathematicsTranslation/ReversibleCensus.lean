import SFT.MathematicsTranslation.ReversibleKernel
import SFT.MathematicsTranslation.FiniteProductCensus
namespace SFT.MathematicsTranslation.ReversibleCensus
open FiniteProductCensus
private theorem productPass (s : LawSpec) (hs : s.dimensions.all FiniteProductIdentities.compatible = true)
 (hu : oneMatch s = true) :
 join (.ok ((product s.dimensions).map candidateOf)) (survivorId s) = true := by
 cases h : survivorId s with
 | error _ => simp [oneMatch,h] at hu
 | ok id =>
   have hh := FiniteProductIdentities.collision s.dimensions hs
   simpa only [join,artifactPass,hh,Bool.and_true] using (show (((product s.dimensions).map candidateOf).filter (fun (r : Candidate) => r.candidateId == id)).length == 1 from by simpa [oneMatch,h] using hu)
theorem reversible (s : LawSpec) (hv : ReversibleKernel.validate s = .ok ())
 (hs : s.dimensions.all FiniteProductIdentities.compatible = true) (hu : oneMatch s = true) :
 join (ReversibleKernel.candidateRecords s) (survivorId s) = true := by
  unfold ReversibleKernel.candidateRecords
  rw [hv]
  exact productPass s hs hu
end SFT.MathematicsTranslation.ReversibleCensus
