import SFT.Physics.HeliumIsotope
import SFT.Physics.ThermalHistoryCertificate
namespace SFT.Physics.ThermalMeasuredWitnesses
open LeptonIntervals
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

def physicalHelium : Bool := match HeliumIsotope.isotopeClosureLedger with | .error _ => false | .ok l => l.physicalHeliumIsotopeShare == normalize 59 240 (by decide)
def thermalStructure : Bool := match ThermalHistoryCertificate.certificate with | .error _ => false | .ok c => c.temperatureTransport && c.visibility && c.acousticParity
def witnesses : List Witness := [⟨"physical-helium","The formal physical isotope share is exactly 59/240.",physicalHelium⟩,⟨"thermal-structure","Temperature, freezeout, visibility and acoustic witnesses remain closed.",thermalStructure⟩]
theorem physicalHeliumPassed : physicalHelium=true := rfl
theorem thermalStructurePassed : thermalStructure=true := by decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 unfold witnesses
 change (physicalHelium && (thermalStructure && true)) = true
 rw [physicalHeliumPassed,thermalStructurePassed]
 rfl
end SFT.Physics.ThermalMeasuredWitnesses
