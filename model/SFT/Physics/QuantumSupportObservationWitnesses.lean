import SFT.Physics.QuantumSupportWitnesses
namespace SFT.Physics.QuantumSupportObservationWitnesses
open QuantumSupportCertificate
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def formalWalsh : Bool := QuantumSupportWitnesses.readFlag Certificate.walsh theoremCertificate
def formalJoints : Bool := QuantumSupportWitnesses.readFlag Certificate.joints theoremCertificate
def formalBell : Bool := QuantumSupportWitnesses.readFlag Certificate.bell theoremCertificate
def witnesses : List Witness := [⟨"support","The complete dyadic support census is closed.",formalWalsh⟩,⟨"joint","The complete joint-factorability censuses and projections are closed.",formalJoints⟩,⟨"bell","Every local response pair obeys three-of-four while setting-inclusive support preserves no signalling.",formalBell⟩]
end SFT.Physics.QuantumSupportObservationWitnesses
