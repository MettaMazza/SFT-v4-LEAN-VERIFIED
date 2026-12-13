import SFT.Physics.MixingCorrespondence
namespace SFT.Physics.ConfinementLift
open LeptonIntervals VacuumLedgerProofs GeneratorOperations
set_option genInjectivity false in
structure Products where
 down : Rat
 up : Rat

theorem Products.mk.inj {x0 x1 y0 y1} (h : Products.mk x0 x1 = Products.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Products.mk.inj_iff {x0 x1 y0 y1} : Products.mk x0 x1 = Products.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Products.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def sharpenedProduct (colour binary depth : Nat) : Except String Rat := do
 let power ← AlphaCovers.positivePower (.integer (.ofNat colour)) (.integer (.ofNat depth))
 let interior ← positivePredecessor (.integer (.ofNat (binary*power)))
 let heldChannel ← LeptonRatios.divide (wholeRatio 1) (wholeRatio colour)
 LeptonRatios.divide (wholeRatio 1) (subtract (wholeRatio interior) heldChannel)
def sharpenedQuarkProducts : Except String Products := do
 let colour ← FoldFirstReturn.generatorPeriod
 let binary ← AlphaCovers.binaryCount
 let down ← sharpenedProduct colour binary 5
 let up ← sharpenedProduct colour binary 7
 pure ⟨down,up⟩
set_option genInjectivity false in
structure Result where
 downSharpenedProduct : Rat
 upSharpenedProduct : Rat
 lightestCarrierLift : Nat
 actedCarrier : String
 retainedCarriers : List String

theorem Result.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Result.mk x0 x1 x2 x3 x4 = Result.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def confinementLift : Except String Result := do
 let products ← sharpenedQuarkProducts
 let binary ← AlphaCovers.binaryCount
 pure ⟨products.down,products.up,binary,"lightest-unclosed-generation",["central","heavy"]⟩
def originalProducts : Products := ⟨normalize 3 1454 (by decide),normalize 3 13118 (by decide)⟩
def originalRecord : Result := ⟨originalProducts.down,originalProducts.up,2,"lightest-unclosed-generation",["central","heavy"]⟩
theorem bothProducts : sharpenedQuarkProducts=.ok originalProducts := rfl
theorem completeSourceRecord : confinementLift=.ok originalRecord := rfl
theorem completeCarrierSelection : originalRecord.actedCarrier="lightest-unclosed-generation" ∧
 originalRecord.retainedCarriers=["central","heavy"] ∧ originalRecord.lightestCarrierLift=2 := ⟨rfl,rfl,rfl⟩
end SFT.Physics.ConfinementLift
