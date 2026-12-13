import SFT.Materials.RotationTotient
namespace SFT.Materials.RotationCertificate
open RotationTotient

def candidates : List PositiveCount :=
 [⟨1,by decide⟩,⟨2,by decide⟩,⟨3,by decide⟩,⟨4,by decide⟩,⟨6,by decide⟩]

def allowedCrystallographicOrders : Except String (List PositiveCount) :=
 if candidates.all crystallographicRotationAdmitted then .ok candidates
 else .error "rotation factor certificate failed on an admitted form"

set_option genInjectivity false in
structure Certificate where
 degreeBoundary : PositiveCount
 oddPrimeRule : String
 factorForm : String
 exponentConstraints : List String
 survivors : List Nat
 leastExcluded : PositiveCount
 deriving Repr

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Certificate.mk x0 x1 x2 x3 x4 x5 = Certificate.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Certificate.mk x0 x1 x2 x3 x4 x5 = Certificate.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def rotationFactorCertificate : Except String Certificate := do
 let allowed ← allowedCrystallographicOrders
 return {
   degreeBoundary := ⟨2,by decide⟩
   oddPrimeRule := "p divides order implies p-1 divides rotation degree; degree<=2 permits only odd prime 3"
   factorForm := "order=2^a*3^b"
   exponentConstraints := ["a<=2", "b<=1", "not(a=2 and b=1)"]
   survivors := allowed.map Subtype.val
   leastExcluded := ⟨5,by decide⟩ }

theorem candidatesExact : candidates.map Subtype.val = [1,2,3,4,6] := rfl

theorem guardedSuccess (passed : candidates.all crystallographicRotationAdmitted = true) :
 allowedCrystallographicOrders = .ok candidates := by
 unfold allowedCrystallographicOrders
 rw [passed]
 rfl

theorem guardedFailure (failed : candidates.all crystallographicRotationAdmitted = false) :
 allowedCrystallographicOrders = .error "rotation factor certificate failed on an admitted form" := by
 unfold allowedCrystallographicOrders
 rw [failed]
 rfl
end SFT.Materials.RotationCertificate
