import SFT.Biology.CodonCounts
import SFT.Host.Text
namespace SFT.Biology.CodonBox
set_option genInjectivity false in
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String

theorem Obligation.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Obligation.mk x0 x1 x2 x3 x4 x5 x6 x7 = Obligation.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Obligation.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Obligation.mk x0 x1 x2 x3 x4 x5 x6 x7 = Obligation.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Obligation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl

def original : Obligation := ⟨"SFT-BIO-CODON-BOX-001","First-two-position codon boxes","gene_genome_regulation","complete-codon-support","prefix-equivalence-partition","third-position-variation-retained","complete-partition-census","The sixty-four codons partition by their first two positions into exactly sixteen boxes of exactly four third-position words each."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
def countWitness : Bool :=
 let c := CodonCounts.exactCodonCertificate
 c.boxCount == 16 && c.boxWidths == [4] && c.partitionComplete && c.eachWordOnce
theorem countWitnessPassed : countWitness = true := by
 unfold countWitness
 rw [CodonCounts.completeCertificate]
 rfl
end SFT.Biology.CodonBox
