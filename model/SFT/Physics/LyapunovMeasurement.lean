import SFT.Physics.LyapunovExperiment
namespace SFT.Physics.LyapunovMeasurement
open SFT.Host SFT.Host.Canonical LyapunovKSCorrespondence RunningConvergenceMeasurement
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def targetCount (target : Value) (key : String) : Except String Int := do
 let raw ← text (← field target key)
 match LeptonDecimal.exponent (Text.chars raw) with | some n => .ok n | none => .error "ValueError"
set_option genInjectivity false in
structure Analysis where
 generatedCarrier : Int
 registeredPieceCount : Int
 absoluteSlope : Int
 preimageCount : Int
 outputAlphabetSize : Int
 depths : List Nat
 completeSupport : List Nat
 successorRatios : List Nat
 separationMultipliers : List Int
 allExactCarriersEqual : Bool
 uniformIndependentSymbols : Bool
 conventionalLabels : List String
 entropyScope : String
 entropyRelation : String
 analyticValueImported : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩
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
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    rfl

def exactMeasurementAnalysis (target : Value) : Except String Analysis := do
 let m ← targetCount target "map_piece_count"
 let depths := [1,2,3,4,5]
 let support ← depths.mapM (fun d => exactSupportCount (.integer m) (.integer (.ofNat d)))
 let ratios ← (List.range (support.length-1)).mapM (fun i =>
  match (support.drop (i+1)).head?,(support.drop i).head? with
  | some next,some previous => .ok (next/previous)
  | none,none => .error "IndexError"
  | none,some _ => .error "IndexError"
  | some _,none => .error "IndexError")
 let separation ← [1,2,3,5,8].mapM (fun parts => do
  let value ← separationCarrier (.integer m) (.integer (.ofNat parts))
  pure (value/Int.ofNat parts))
 let slope ← targetCount target "absolute_branch_slope"
 let preimages ← targetCount target "preimage_count"
 let alphabet ← targetCount target "output_alphabet_size"
 let distribution ← text (← field target "stationary_distribution")
 let symbols ← text (← field target "output_symbols")
 pure ⟨m,m,slope,preimages,alphabet,depths,support,ratios,separation,
  ([slope,preimages,alphabet] ++ ratios.map Int.ofNat ++ separation).all (fun v => decide (v=m)),
  Text.equal distribution "uniform" && Text.equal symbols "independent-and-equiprobable",
  [← text (← field target "conventional_lyapunov_label"),← text (← field target "conventional_information_rate_label")],
  ← text (← field target "entropy_formula_scope"),← text (← field target "entropy_formula_relation"),false⟩
def analysisValue (a : Analysis) : Value :=
 let ns := fun xs : List Nat => Value.array (xs.map (fun n => .integer (.ofNat n)))
 .object [("generated_carrier",.integer a.generatedCarrier),("registered_piece_count",.integer a.registeredPieceCount),("registered_absolute_slope",.integer a.absoluteSlope),("registered_preimage_count",.integer a.preimageCount),("registered_output_alphabet_size",.integer a.outputAlphabetSize),("depths",ns a.depths),("complete_support",ns a.completeSupport),("support_successor_ratios",ns a.successorRatios),("separation_multipliers",.array (a.separationMultipliers.map Value.integer)),("all_exact_carriers_equal",.boolean a.allExactCarriersEqual),("uniform_independent_symbol_record_retained",.boolean a.uniformIndependentSymbols),("conventional_labels_retained",.array (a.conventionalLabels.map Value.text)),("entropy_formula_scope_retained",.text a.entropyScope),("entropy_formula_relation_retained",.text a.entropyRelation),("analytic_value_computed_or_imported",.boolean a.analyticValueImported)]
end SFT.Physics.LyapunovMeasurement
