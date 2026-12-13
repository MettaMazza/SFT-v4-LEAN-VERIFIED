import SFT.Physics.MatterIdentityGraphs
import SFT.Physics.CPPhase
namespace SFT.Physics.BaryonPhotonTransport
open LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure Relation where
 cpMeasure : String
 imbalanceShare : Rat
 etaRelation : String
 rootPolicy : String

theorem Relation.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Relation.mk x0 x1 x2 x3 = Relation.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Relation.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Relation.mk x0 x1 x2 x3 = Relation.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Relation.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def baryonPhotonRelation : Except String Relation := do
 let binary ← AlphaCovers.binaryCount
 let share ← LeptonRatios.divide (wholeRatio 1) (wholeRatio binary)
 pure ⟨"jarlskog-square-from-sealed-quark-root-mixing-graph",share,
  "jarlskog-square-times-half-One","exact-polynomials-and-rational-enclosures-only"⟩

def originalRelation : Relation :=
 ⟨"jarlskog-square-from-sealed-quark-root-mixing-graph",normalize 1 2 (by decide),
  "jarlskog-square-times-half-One","exact-polynomials-and-rational-enclosures-only"⟩
theorem completeSourceRelation : baryonPhotonRelation = .ok originalRelation := rfl
theorem exactImbalanceShare : (baryonPhotonRelation.map Relation.imbalanceShare) = .ok (normalize 1 2 (by decide)) := rfl
theorem twoFoldSharesClose : add originalRelation.imbalanceShare originalRelation.imbalanceShare = wholeRatio 1 := rfl
end SFT.Physics.BaryonPhotonTransport
