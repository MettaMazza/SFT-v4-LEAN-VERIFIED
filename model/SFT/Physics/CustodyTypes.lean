import SFT.Host.Text
-- Shared source-identical custody declarations. No scientific definitions changed.
namespace SFT.Physics.LeptonDecimal
open SFT.Host
def spaceCodes : List Nat := [9, 10, 11, 12, 13, 28, 29, 30, 31, 32, 133, 160, 5760, 8192, 8193, 8194, 8195, 8196, 8197, 8198, 8199, 8200, 8201, 8202, 8232, 8233, 8239, 8287, 12288]

def trimCodes (codes : List Nat) (cs : List Char) : List Char :=
 ((cs.dropWhile (fun c => codes.contains c.toNat)).reverse.dropWhile (fun c => codes.contains c.toNat)).reverse

def strip (cs : List Char) : List Char := trimCodes spaceCodes cs
end SFT.Physics.LeptonDecimal
namespace SFT.Physics.LeptonPrediction
open SFT.Host
def nonblank (text : String) : Bool := !(LeptonDecimal.strip (Text.chars text)).isEmpty
end SFT.Physics.LeptonPrediction
namespace SFT.Physics.LeptonCustody
open SFT.Host
set_option genInjectivity false in
structure PredictionSeal where
 experiment : String
 predictionHash : String
 traceHash : String
 envelopeHash : String
 sealHash : String

theorem PredictionSeal.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : PredictionSeal.mk x0 x1 x2 x3 x4 = PredictionSeal.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem PredictionSeal.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : PredictionSeal.mk x0 x1 x2 x3 x4 = PredictionSeal.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact PredictionSeal.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

end SFT.Physics.LeptonCustody
