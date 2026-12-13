import SFT.Physics.YangMillsSpectrumMeasurement
import SFT.Physics.SymmetricRecords
namespace SFT.Physics.StrongCPObservationAnalysis
open SFT.Host SFT.Host.Canonical RunningConvergenceMeasurement LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
-- Original exact positive-power lifetime rows; the authoritative record binds all six exponents.
set_option genInjectivity false in
structure ProtonRow where
 mantissa : Rat
 power : Nat
 interpretation : Value
 candidateCountPresent : Bool
 confidence : Rat

theorem ProtonRow.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ProtonRow.mk x0 x1 x2 x3 x4 = ProtonRow.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ProtonRow.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ProtonRow.mk x0 x1 x2 x3 x4 = ProtonRow.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ProtonRow.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure Target where
 centralStatus : Value
 denominator : Int
 upperMantissa : Rat
 statisticalMantissa : Rat
 systematicMantissa : Rat
 neutronConfidence : Rat
 protonRows : List ProtonRow
 finiteLimits : Value
 nullNotProofZero : Value
 sourceCount : Nat

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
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
    rfl

def lifetimeValue (row : ProtonRow) : Rat := multiply row.mantissa (wholeRatio (10^row.power))
def acceptedStatuses : List String := ["no-proton-decay-signal","consistent-with-atmospheric-neutrino-background","no-significant-excess-no-indication-of-proton-decay","compatible-with-expected-atmospheric-neutrino-background"]
def exactAnalysis (record : Target) : Except String Value := do
 let denominator := normalize record.denominator 1 (by decide)
 let upper ← LeptonRatios.divide record.upperMantissa denominator
 let statistical ← LeptonRatios.divide record.statisticalMantissa denominator
 let systematic ← LeptonRatios.divide record.systematicMantissa denominator
 let limits := record.protonRows.map lifetimeValue
 let confidence := normalize 9 10 (by decide)
 let rat := RunningConvergenceCertificate.rat
 .ok (.object [
 ("nedm_reported_central_status",record.centralStatus),
 ("nedm_upper_limit",rat upper),
 ("nedm_statistical_uncertainty",rat statistical),
 ("nedm_systematic_uncertainty",rat systematic),
 ("nedm_direct_record_consistent",.boolean (sameValue record.centralStatus (.text "null-central-estimate") && zero.blt upper && zero.blt statistical && zero.blt systematic)),
 ("proton_lifetime_lower_limits_years",.array (limits.map rat)),
 ("proton_mode_count",.integer record.protonRows.length),
 ("all_proton_limits_positive",.boolean (limits.all (fun q=>(wholeRatio 1).blt q))),
 ("no_significant_decay_signal",.boolean (record.protonRows.all (fun row=>acceptedStatuses.any (fun status=>sameValue row.interpretation (.text status))))),
 ("background_candidates_retained",.boolean ((record.protonRows.filter ProtonRow.candidateCountPresent).length==4)),
 ("all_confidence_rows_retained",.boolean (record.protonRows.all (fun row=>row.confidence==confidence) && record.neutronConfidence==confidence)),
 ("finite_limits_not_infinity",record.finiteLimits),
 ("null_not_proof_zero",record.nullNotProofZero),
 ("all_sources_retained",.boolean (record.sourceCount==4))])
#print axioms lifetimeValue
#print axioms exactAnalysis
end SFT.Physics.StrongCPObservationAnalysis
