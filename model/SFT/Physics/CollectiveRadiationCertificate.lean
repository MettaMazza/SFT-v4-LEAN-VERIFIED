import SFT.Physics.CollectiveRadiation
namespace SFT.Physics.CollectiveRadiationCertificate
open CollectiveRadiation LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 occupationCount : Nat
 energyExact : Bool
 uvClosed : Bool
 scaleCovariant : Bool
 fourthPower : Bool
 acoustic : Bool
 laser : Bool
 plasma : Bool
 alfven : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


def certificate : Except String Certificate := do
 let costs := [1,2,3,5,8].map (fun n => GeneratorOperations.CountInput.integer (.ofNat n))
 let total := GeneratorOperations.CountInput.integer (.ofNat 7)
 let words ← finiteBosonOccupations costs total
 let uv ← ultravioletClosed costs total
 let scales ← [1,2,3,4,5,6].mapM (fun n => occupationScaleCovariant costs total (.integer (.ofNat n)))
 let double ← radiationPowerRatio (wholeRatio 2)
 let tripleHalf ← radiationPowerRatio (natRatio 3 2 (by decide))
 let modes ← acousticLadder (natRatio 1 6 (by decide)) (.integer (.ofNat 4))
 let laser ← laserLedger (.integer (.ofNat 3)) (.integer (.ofNat 2)) (natRatio 4 3 (by decide)) (natRatio 5 4 (by decide)) (.integer (.ofNat 7))
 let plasma ← plasmaSquaredCarriers (wholeRatio 3) (wholeRatio 2) (wholeRatio 5) (wholeRatio 7) (wholeRatio 11)
 let alfven ← alfvenSquaredCarrier (wholeRatio 3) (wholeRatio 5) (wholeRatio 7)
 pure ⟨words.length, words.all (fun w => wordEnergy [1,2,3,5,8] w == 7),uv,scales.all id,
  VelocityComposition.ratEqual double (wholeRatio 16) && VelocityComposition.ratEqual tripleHalf (natRatio 81 16 (by decide)),
  modes == [natRatio 1 6 (by decide),natRatio 1 3 (by decide),natRatio 1 2 (by decide),natRatio 2 3 (by decide)],
  laser.populationInverted && laser.aboveThreshold && VelocityComposition.ratEqual laser.linewidthTimeProduct (wholeRatio 1),
  VelocityComposition.ratEqual plasma.frequencySquared (natRatio 12 35 (by decide)) && VelocityComposition.ratEqual plasma.debyeLengthSquared (natRatio 77 12 (by decide)),
  VelocityComposition.ratEqual alfven (natRatio 9 35 (by decide))⟩

theorem originalCount : certificate.toOption.map Certificate.occupationCount = some 10 := by decide +kernel
theorem originalFlags : certificate.toOption.map (fun c => c.energyExact && c.uvClosed && c.scaleCovariant && c.fourthPower && c.acoustic && c.laser && c.plasma && c.alfven) = some true := by decide +kernel
end SFT.Physics.CollectiveRadiationCertificate
