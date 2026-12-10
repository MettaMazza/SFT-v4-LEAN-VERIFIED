import SFT.Physics.RestoredComparisons
namespace HistoricalScale
open SFT.Physics LeptonIntervals RestoredComparisons
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000

-- V1 MASTER, M32. Use open half-unit rounding bins so no tie convention
-- is needed. The earlier observed value and the later CODATA centre are
-- independently specified. Each predicate evaluates the whole enclosure.
def within (p : Bounds) (lo hi : Rat) : Bool :=
 !p.2.blt p.1 && lo.blt p.1 && p.2.blt hi

def aboveByPPM (p : Bounds) (centre lo hi : Rat) : Bool :=
 let million := normalize 1000000 1 (by decide)
 zero.blt centre && within
   (multiply million (subtract p.1 centre),multiply million (subtract p.2 centre))
   (multiply lo centre) (multiply hi centre)

def reported := normalize 1836152673 1000000 (by decide)
def current := normalize 1836152673426 1000000000 (by decide)
def ppm (p : Bounds) (c : Rat) := aboveByPPM p c (normalize 94 1 (by decide)) (normalize 95 1 (by decide))

def scaleAndPrecision : Except String (Bool × Bool × Bool × Bool × Bool) := do
 let p ← ProtonComparison.protonRatioInterval
 let q ← TerminalProtonComparison.protonRatioInterval
 let t ← earlierCODATA
 let rounds := within p (normalize 18363254485 10000000 (by decide))
                         (normalize 18363254495 10000000 (by decide))
 pure (rounds,ppm p reported,ppm p current,(← compareBounds p t).1,(← compareBounds q t).2)

theorem originalAccuracyAndSuccessor :
 scaleAndPrecision = .ok (true,true,true,false,true) := rfl

-- 94 to 95 ppm is strictly inside the interval that rounds to 0.01 percent.
theorem roundingBin : 50 < 94 ∧ 95 < 150 := by decide
end HistoricalScale
