import SFT.Physics.DimensionReferenceTransport
import SFT.Host.Canonical
namespace SFT.Physics.ReferenceRealization
open SFT.Physics.DimensionReferenceTransport
open SFT.Foundation.ExactOperations
-- measurement_laws.py REFERENCE_REALIZATION and CALIBRATION:
-- every exact comparison and its held source record remain in execution order.
set_option genInjectivity false in
structure Step (a b : Reference) where
  comparison : Comparison a b
  sourceIdentity : String
  record : SFT.Host.Canonical.Value

theorem Step.mk.inj {a b : SFT.Physics.DimensionReferenceTransport.Reference} {comparison : SFT.Physics.DimensionReferenceTransport.Comparison a b} {sourceIdentity : String} {record : SFT.Host.Canonical.Value} {comparison_1 : SFT.Physics.DimensionReferenceTransport.Comparison a b} {sourceIdentity_1 : String} {record_1 : SFT.Host.Canonical.Value} (h : Step.mk comparison sourceIdentity record = Step.mk comparison_1 sourceIdentity_1 record_1) :
    comparison = comparison_1 ∧ sourceIdentity = sourceIdentity_1 ∧ record = record_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Step.mk.inj_iff {a b : SFT.Physics.DimensionReferenceTransport.Reference} {comparison : SFT.Physics.DimensionReferenceTransport.Comparison a b} {sourceIdentity : String} {record : SFT.Host.Canonical.Value} {comparison_1 : SFT.Physics.DimensionReferenceTransport.Comparison a b} {sourceIdentity_1 : String} {record_1 : SFT.Host.Canonical.Value} :
    Step.mk comparison sourceIdentity record = Step.mk comparison_1 sourceIdentity_1 record_1 ↔ comparison = comparison_1 ∧ sourceIdentity = sourceIdentity_1 ∧ record = record_1 := by
  constructor
  · exact Step.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
inductive Process : Reference → Reference → Type
  | first {a b} : Step a b → Process a b
  | append {a b c} : Process a b → Step b c → Process a c

theorem Process.append.inj {a b c : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 : Process a b} {a_2 : Step b c} {b_1 : SFT.Physics.DimensionReferenceTransport.Reference} {a_3 : Process a b_1} {a_4 : Step b_1 c} (h : Process.append a_1 a_2 = Process.append a_3 a_4) :
    b = b_1 ∧ a_1 ≍ a_3 ∧ a_2 ≍ a_4 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl⟩

theorem Process.append.inj_iff {a b c : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 : Process a b} {a_2 : Step b c} {b_1 : SFT.Physics.DimensionReferenceTransport.Reference} {a_3 : Process a b_1} {a_4 : Step b_1 c} :
    Process.append a_1 a_2 = Process.append a_3 a_4 ↔ b = b_1 ∧ a_1 ≍ a_3 ∧ a_2 ≍ a_4 := by
  constructor
  · exact Process.append.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

theorem Process.first.inj {a b : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 a_2 : Step a b} (h : Process.first a_1 = Process.first a_2) :
    a_1 = a_2 := by
  cases h
  exact rfl

theorem Process.first.inj_iff {a b : SFT.Physics.DimensionReferenceTransport.Reference} {a_1 a_2 : Step a b} :
    Process.first a_1 = Process.first a_2 ↔ a_1 = a_2 := by
  constructor
  · exact Process.first.inj
  · rintro h0
    cases h0
    rfl


def result {a b : Reference} : Process a b → Comparison a b
  | .first step => step.comparison
  | .append prior step => chain (result prior) step.comparison

set_option genInjectivity false in
structure Row where
  fromReference : String
  toReference : String
  sourceIdentity : String
  record : SFT.Host.Canonical.Value
  factor : PositiveFraction
  cumulative : PositiveFraction

theorem Row.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Row.mk x0 x1 x2 x3 x4 x5 = Row.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Row.mk x0 x1 x2 x3 x4 x5 = Row.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def row {a b : Reference} (step : Step a b) (cumulative : PositiveFraction) : Row :=
  ⟨a.name,b.name,step.sourceIdentity,step.record,step.comparison.ratio,cumulative⟩

def trace {a b : Reference} : Process a b → List Row
  | .first step => [row step step.comparison.ratio]
  | .append prior step => trace prior ++ [row step (chain (result prior) step.comparison).ratio]

def records {a b : Reference} : Process a b → List (String × SFT.Host.Canonical.Value)
  | .first step => [(step.sourceIdentity,step.record)]
  | .append prior step => records prior ++ [(step.sourceIdentity,step.record)]

def length {a b : Reference} : Process a b → Nat
  | .first _ => 1
  | .append prior _ => length prior + 1

theorem mapAppendOne {A B : Type} (f : A → B) (xs : List A) (x : A) :
    (xs ++ [x]).map f = xs.map f ++ [f x] := by
  induction xs with
  | nil => rfl
  | cons a rest ih => exact congrArg (fun tail => f a :: tail) ih

theorem lengthAppendOne {A : Type} (xs : List A) (x : A) :
    (xs ++ [x]).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons a rest ih =>
    change (rest ++ [x]).length + 1 = (rest.length + 1) + 1
    rw [ih]

theorem allRecordsRetained {a b : Reference} (p : Process a b) :
    (trace p).map (fun r => (r.sourceIdentity,r.record)) = records p := by
  induction p with
  | first step => rfl
  | append prior step ih =>
    change (trace prior ++ [_]).map _ = records prior ++ [_]
    rw [mapAppendOne,ih]
    rfl

theorem completeTraceLength {a b : Reference} (p : Process a b) :
    (trace p).length = length p := by
  induction p with
  | first step => rfl
  | append prior step ih =>
    change (trace prior ++ [_]).length = length prior + 1
    rw [lengthAppendOne,ih]

theorem positiveLength {a b : Reference} (p : Process a b) : 0 < length p := by
  cases p with
  | first step => exact Nat.zero_lt_succ 0
  | append prior step => exact Nat.zero_lt_succ _

theorem noNameOnlyRealization {a b : Reference} (p : Process a b) :
    trace p ≠ [] := by
  intro empty
  have count := completeTraceLength p
  rw [empty] at count
  have positive := positiveLength p
  rw [← count] at positive
  exact Nat.not_lt_zero _ positive

theorem successorRetainsPrior {a b c : Reference} (p : Process a b) (step : Step b c) :
    trace (.append p step) = trace p ++ [row step (chain (result p) step.comparison).ratio] := rfl

theorem successorComputesRatio {a b c : Reference} (p : Process a b) (step : Step b c) :
    (result (.append p step)).ratio =
      SFT.Mathematics.ExactRatioRelations.compose (result p).ratio step.comparison.ratio := rfl

theorem realizedDimension {a b : Reference} (p : Process a b) :
    SFT.Physics.DimensionComposition.SameDimension a.dimension b.dimension :=
  (result p).sameDimension

theorem realizedRatioPositive {a b : Reference} (p : Process a b) :
    0 < (result p).ratio.numerator := (result p).ratio.positive

theorem rowRetainsEndpoints {a b : Reference} (step : Step a b) (x : PositiveFraction) :
    (row step x).fromReference = a.name ∧ (row step x).toReference = b.name :=
  ⟨rfl,rfl⟩

theorem rowRetainsSource {a b : Reference} (step : Step a b) (x : PositiveFraction) :
    (row step x).sourceIdentity = step.sourceIdentity ∧ (row step x).record = step.record :=
  ⟨rfl,rfl⟩
end SFT.Physics.ReferenceRealization
