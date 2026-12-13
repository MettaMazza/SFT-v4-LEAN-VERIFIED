import SFT.Physics.MatterIdentityGraphs
namespace SFT.Physics.NeutrinoLadder
open GeneratorOperations LeptonIntervals VacuumLedgerProofs VacuumScaleProofs

def mersenneCount (depth : CountInput) : Except String Nat := do
 let b ← AlphaCovers.binaryCount
 let power ← AlphaCovers.positivePower (.integer (.ofNat b)) depth
 positivePredecessor (.integer (.ofNat power))

set_option genInjectivity false in
structure Splitting where
 solarRung : Nat
 atmosphericRung : Nat
 rungRatio : Rat
 translationRatio : Rat

theorem Splitting.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Splitting.mk x0 x1 x2 x3 = Splitting.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Splitting.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Splitting.mk x0 x1 x2 x3 = Splitting.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Splitting.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def neutrinoSplittingStructure : Except String Splitting := do
 let blocks ← AlphaBlocks.fineStructureBlocks
 let depth := blocks.down
 let doubled := depth+depth
 let solar ← mersenneCount (.integer (.ofNat depth))
 let atmospheric ← mersenneCount (.integer (.ofNat doubled))
 let ratio ← LeptonRatios.divide (wholeRatio atmospheric) (wholeRatio solar)
 let b ← AlphaCovers.binaryCount
 let c ← FoldFirstReturn.generatorPeriod
 let coveringPrime := b+c
 let square := coveringPrime*coveringPrime
 let predecessor ← positivePredecessor (.integer (.ofNat square))
 let support ← AlphaCovers.positivePower (.integer (.ofNat b)) (.integer (.ofNat depth))
 let cell ← LeptonRatios.divide (wholeRatio 1) (wholeRatio support)
 let squarePart ← LeptonRatios.divide (wholeRatio predecessor) (wholeRatio square)
 let translation := multiply cell squarePart
 let expectedSupport ← AlphaCovers.positivePower (.integer (.ofNat b)) (.integer (.ofNat depth))
 if !(decide (ratio=wholeRatio (expectedSupport+1))) || !(decide (translation=(⟨3,100,by decide,by decide⟩ : Rat))) then
  throw "neutrino splitting routes disagree"
 pure ⟨solar,atmospheric,ratio,translation⟩

def originalSplitting : Splitting :=
 ⟨31,1023,⟨33,1,by decide,by decide⟩,⟨3,100,by decide,by decide⟩⟩

theorem completeSplitting : neutrinoSplittingStructure=.ok originalSplitting := rfl

theorem countRatioCrossLock : 1023=31*(32+1) := rfl

theorem exactTranslation : multiply (⟨1,32,by decide,by decide⟩ : Rat) ⟨24,25,by decide,by decide⟩=originalSplitting.translationRatio := rfl

set_option genInjectivity false in
structure MassSquares where
 lightest : Rat
 middle : Rat
 heavy : Rat

theorem MassSquares.mk.inj {x0 x1 x2 y0 y1 y2} (h : MassSquares.mk x0 x1 x2 = MassSquares.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem MassSquares.mk.inj_iff {x0 x1 x2 y0 y1 y2} : MassSquares.mk x0 x1 x2 = MassSquares.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact MassSquares.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def neutrinoMassSquares : Except String MassSquares := do
 let blocks ← AlphaBlocks.fineStructureBlocks
 let b ← AlphaCovers.binaryCount
 let support ← AlphaCovers.positivePower (.integer (.ofNat b)) (.integer (.ofNat blocks.down))
 let lightest ← LeptonRatios.divide (wholeRatio 1) (wholeRatio support)
 let middle := add lightest (wholeRatio 1)
 let splitting ← neutrinoSplittingStructure
 let reciprocal ← LeptonRatios.divide (wholeRatio 1) splitting.translationRatio
 let heavy := add lightest reciprocal
 if !(zero.blt lightest && lightest.blt middle && middle.blt heavy) then
  throw "positive neutrino mass-square ordering failed"
 pure ⟨lightest,middle,heavy⟩

def originalMassSquares : MassSquares :=
 ⟨⟨1,32,by decide,by decide⟩,⟨33,32,by decide,by decide⟩,⟨3203,96,by decide,by decide⟩⟩

theorem completeMassSquares : neutrinoMassSquares=.ok originalMassSquares := rfl

theorem strictPositiveOrdering : zero.blt originalMassSquares.lightest=true ∧
 originalMassSquares.lightest.blt originalMassSquares.middle=true ∧
 originalMassSquares.middle.blt originalMassSquares.heavy=true := ⟨rfl,rfl,rfl⟩
end SFT.Physics.NeutrinoLadder
