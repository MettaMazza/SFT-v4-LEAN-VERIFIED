import SFT.Physics.ReggeMeasuredSupport
import SFT.Physics.CosmicMeasuredMeasurement
namespace SFT.Physics.ReggeMeasuredAnalysis
open LeptonIntervals ReggeMeasuredSupport SFT.Host.Canonical
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Row where
 state : String
 spinRank : Int
 jpc : String
 tableStatus : String
 mass : Rat
 massUncertainty : Rat
 width : Rat
 widthLowerUncertainty : Rat

theorem Row.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Row.mk x0 x1 x2 x3 x4 x5 x6 x7 = Row.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Row.mk x0 x1 x2 x3 x4 x5 x6 x7 = Row.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Row.mk.inj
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

set_option genInjectivity false in
structure Target where
 rows : List Row
 noFit : Bool
 noWidening : Bool

theorem Target.mk.inj {x0 x1 x2 y0 y1 y2} (h : Target.mk x0 x1 x2 = Target.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Target.mk x0 x1 x2 = Target.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def exactAnalysis (target : Target) : Except String Value := do
 let rows := target.rows
 let ordered := rows.length==5 && (rows.zipWith (fun row rank => @decide (row.spinRank=rank) (Int.decEq row.spinRank rank)) [1,2,3,4,5]).all id
 if !ordered then .error "Regge spin ordering changed" else do
 let supports ← rows.mapM (fun row=> mostRestrictiveResonanceSupport row.mass row.massUncertainty row.width row.widthLowerUncertainty)
 let carriers ← [1,2,3,4,5].mapM (fun rank=>ReggeDimensional.squaredResonanceCarrier (.count (.integer rank)))
 let passes := carriers.zipWith (fun c s=>CosmicComponentTransportMeasurement.within s.squaredInterval c) supports
 let results := ((rows.zip carriers).zip (supports.zip passes)).map (fun ((row,c),(s,passed)) =>
  .object [("state",.text row.state),("spin_J",.integer row.spinRank),("JPC",.text row.jpc),
  ("exact_squared_carrier_GeV2",RunningConvergenceCertificate.rat c),
  ("minimum_measured_width_MeV",RunningConvergenceCertificate.rat s.minimumWidth),
  ("most_restrictive_energy_interval_MeV",CosmicMeasuredMeasurement.pair s.energyInterval),
  ("most_restrictive_squared_interval_GeV2",CosmicMeasuredMeasurement.pair s.squaredInterval),
  ("inside_measured_resonance_support",.boolean passed),("table_status",.text row.tableStatus)])
 let last := match rows.getLast? with | none => "" | some row => row.tableStatus
 .ok (.object [("row_results",.array results),("complete_five_rows",.boolean (rows.length==5)),
 ("natural_parity_vector",.boolean (rows.map Row.jpc == ["1--","2++","3--","4++","5--"])),
 ("exact_carrier_vector",.boolean (carriers == [normalize 3 5 (by decide),normalize 9 5 (by decide),normalize 3 1 (by decide),normalize 21 5 (by decide),normalize 27 5 (by decide)])),
 ("all_five_inside_measured_support",.boolean (passes.all id)),
 ("rho5_omission_retained",.boolean (SFT.Host.Text.contains last "OMITTED FROM SUMMARY TABLE")),
 ("no_fit_declared",.boolean target.noFit),("no_widening_declared",.boolean target.noWidening)])
#print axioms exactAnalysis
end SFT.Physics.ReggeMeasuredAnalysis
