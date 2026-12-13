import SFT.Materials.FluxWinding
namespace SFT.Materials.SuperflowWinding
open SFT.QuantumComputation.ReversibleModel SFT.QuantumComputation.ReversiblePhase
open SFT.Mathematics.DiscreteObjects

set_option genInjectivity false in
structure Loop where
 graph : SFT.Mathematics.GraphOperations.GeneratedGraph
 path : List String
 valid : SFT.Mathematics.GraphOperations.pathIsValid graph path = true
 closed : path.head? = path.reverse.head?
 chargeSupport : List String
 neutral : chargeSupport = []
 cycle : List String
 unique : distinct cycle = true
 phase : String
 index : Nat
 found : phaseIndex phase cycle = some index
 returns : shiftPhase cycle (SFT.Mathematics.GraphOperations.adjacentPairs path).length phase = some phase
 vortexCoreBoundary : SFT.Host.Canonical.Value
 conditions : SFT.Host.Canonical.Value

theorem Loop.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} (h : Loop.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Loop.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 ∧ HEq x11 y11 ∧ x12 = y12 ∧ x13 = y13 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, rfl⟩

theorem Loop.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} : Loop.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Loop.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 ∧ HEq x11 y11 ∧ x12 = y12 ∧ x13 = y13 := by
  constructor
  · exact Loop.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    cases h12
    cases h13
    rfl


def transitionCount (loop : Loop) := (SFT.Mathematics.GraphOperations.adjacentPairs loop.path).length

def winding (loop : Loop) := transitionCount loop / loop.cycle.length

theorem singleValuedReturnExactlyWhole (loop : Loop) (amount : Nat) :
 shiftPhase loop.cycle amount loop.phase = some loop.phase ↔
 ∃ n, amount = loop.cycle.length*n :=
 FluxWinding.returnExactlyWholeWinding loop.cycle loop.unique loop.phase loop.index amount loop.found

theorem closedLoopHasWholeCirculationClass (loop : Loop) :
 ∃ n, transitionCount loop = loop.cycle.length*n :=
 (singleValuedReturnExactlyWhole loop (transitionCount loop)).mp loop.returns

theorem computedWindingExactly (loop : Loop) :
 transitionCount loop = loop.cycle.length*winding loop := by
 obtain ⟨n,shape⟩ := closedLoopHasWholeCirculationClass loop
 have positive : 0 < loop.cycle.length :=
  Nat.lt_of_le_of_lt (Nat.zero_le loop.index)
   (selectedIndexBound loop.cycle loop.index loop.phase (indexReconstructs _ _ _ loop.found))
 unfold winding
 rw [shape,SFT.Foundation.FractionReduction.divisionMultiple loop.cycle.length n positive]

theorem neutralCarrier (loop : Loop) (label : String) : label ∉ loop.chargeSupport := by
 rw [loop.neutral]
 intro absent
 cases absent

def record (loop : Loop) := (loop,winding loop)

theorem vortexCoreRetained (loop : Loop) :
 (record loop).1.vortexCoreBoundary = loop.vortexCoreBoundary := rfl

theorem closedPathRetained (loop : Loop) : (record loop).1.path = loop.path := rfl

theorem conditionsRetained (loop : Loop) : (record loop).1.conditions = loop.conditions := rfl

def records (loops : List Loop) := loops.map record

theorem base (loop : Loop) : records [loop] = [record loop] := rfl

theorem successor (loops : List Loop) (next : Loop) :
 records (loops ++ [next]) = records loops ++ [record next] := by
 induction loops with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons (record head)) ih

end SFT.Materials.SuperflowWinding
