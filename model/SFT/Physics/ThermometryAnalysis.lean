import SFT.Host.Canonical
namespace SFT.Physics.ThermometryAnalysis
open SFT.Host.Canonical
set_option genInjectivity false in
structure Target where
 exact : Int
 acousticCenter : Int
 acousticUncertainty : Int
 electronicCenter : Int
 electronicUncertainty : Int
 scale : Int
 routes : Int
 accuracy : Int
 distinctRoutes : Bool
 kinetic : Bool
 johnson : Bool
 dyadicNotClaimed : Bool
 responseNotClaimed : Bool
 allRows : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩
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
    rfl


-- The original exact_thermal_analysis integer operation; Boolean fields encode
-- the source's literal identity tests (is True / is False), not truthiness.
def exactAnalysis (t : Target) : Value :=
 let a := (t.acousticCenter-t.acousticUncertainty,t.acousticCenter+t.acousticUncertainty)
 let e := (t.electronicCenter-t.electronicUncertainty,t.electronicCenter+t.electronicUncertainty)
 let positive := [a.1,a.2,e.1,e.2,t.exact,t.acousticUncertainty,t.electronicUncertainty,t.scale].all
   (fun x => @decide (0<x) (Int.decLt 0 x)) && decide (a.1≤a.2) && decide (e.1≤e.2)
 .object [
 ("positive_exact_carriers",.boolean positive),
 ("acoustic_interval",.array [.integer a.1,.integer a.2]),
 ("electronic_interval",.array [.integer e.1,.integer e.2]),
 ("acoustic_contains_exact",.boolean (decide (a.1≤t.exact) && decide (t.exact≤a.2))),
 ("electronic_contains_exact",.boolean (decide (e.1≤t.exact) && decide (t.exact≤e.2))),
 ("route_count_exact",.boolean (decide (t.routes=2))),
 ("routes_distinct",.boolean t.distinctRoutes),
 ("kinetic_temperature_relation",.boolean t.kinetic),
 ("johnson_response_relation",.boolean t.johnson),
 ("johnson_accuracy_retained",.boolean (decide (t.accuracy=1))),
 ("dyadic_direct_measurement_not_claimed",.boolean t.dyadicNotClaimed),
 ("fold_response_direct_measurement_not_claimed",.boolean t.responseNotClaimed),
 ("all_rows_retained",.boolean t.allRows)]

def registeredTarget : Target :=
 ⟨13806490,13806484,28,13806510,170,10^30,2,1,true,true,true,true,true,true⟩

theorem originalAcousticBounds :
 (registeredTarget.acousticCenter-registeredTarget.acousticUncertainty,
  registeredTarget.acousticCenter+registeredTarget.acousticUncertainty)=(13806456,13806512) := rfl

theorem originalElectronicBounds :
 (registeredTarget.electronicCenter-registeredTarget.electronicUncertainty,
  registeredTarget.electronicCenter+registeredTarget.electronicUncertainty)=(13806340,13806680) := rfl

theorem originalBothContain :
 (decide ((13806456:Int)≤registeredTarget.exact) && decide (registeredTarget.exact≤13806512)) &&
 (decide ((13806340:Int)≤registeredTarget.exact) && decide (registeredTarget.exact≤13806680))=true := rfl

theorem originalTamperedAcousticRejected :
 (decide ((13000000:Int)-registeredTarget.acousticUncertainty≤registeredTarget.exact) &&
  decide (registeredTarget.exact≤13000000+registeredTarget.acousticUncertainty))=false := rfl
end SFT.Physics.ThermometryAnalysis
