import SFT.Historical.Vacuum
import SFT.Host.Text

namespace HistoricalVacuum.Records
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

-- Preserve the source type test. An integer One and a fraction One
-- have different input types even though their magnitudes coincide.
set_option genInjectivity false in
inductive Input where
 | fraction (numerator : Int) (positiveDenominator : Nat)
 | integer (n : Int)
 | boolean (b : Bool)
 | other

theorem _root_.HistoricalVacuum.Records.Input.fraction.inj : ∀ {numerator : Int} {positiveDenominator : Nat} {numerator_1 : Int} {positiveDenominator_1 : Nat},
  HistoricalVacuum.Records.Input.fraction numerator positiveDenominator =
      HistoricalVacuum.Records.Input.fraction numerator_1 positiveDenominator_1 →
    numerator = numerator_1 ∧ positiveDenominator = positiveDenominator_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalVacuum.Records.Input.fraction.inj_iff : ∀ (numerator : Int) (positiveDenominator : Nat) (numerator_1 : Int) (positiveDenominator_1 : Nat),
  HistoricalVacuum.Records.Input.fraction numerator positiveDenominator =
      HistoricalVacuum.Records.Input.fraction numerator_1 positiveDenominator_1 ↔
    numerator = numerator_1 ∧ positiveDenominator = positiveDenominator_1 := by
  intros
  constructor
  · exact HistoricalVacuum.Records.Input.fraction.inj
  · rintro ⟨rfl, rfl⟩
    rfl

theorem _root_.HistoricalVacuum.Records.Input.integer.inj : ∀ {n n_1 : Int}, HistoricalVacuum.Records.Input.integer n = HistoricalVacuum.Records.Input.integer n_1 → n = n_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalVacuum.Records.Input.integer.inj_iff : ∀ (n n_1 : Int), HistoricalVacuum.Records.Input.integer n = HistoricalVacuum.Records.Input.integer n_1 ↔ n = n_1 := by
  intros
  constructor
  · exact HistoricalVacuum.Records.Input.integer.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalVacuum.Records.Input.boolean.inj : ∀ {b b_1 : Bool}, HistoricalVacuum.Records.Input.boolean b = HistoricalVacuum.Records.Input.boolean b_1 → b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalVacuum.Records.Input.boolean.inj_iff : ∀ (b b_1 : Bool), HistoricalVacuum.Records.Input.boolean b = HistoricalVacuum.Records.Input.boolean b_1 ↔ b = b_1 := by
  intros
  constructor
  · exact HistoricalVacuum.Records.Input.boolean.inj
  · rintro rfl
    rfl

def partError := "cycle carriers must be exact positive parts of the One"
def countError := "cycle count must be a positive finite count"
def positivePart : Input → Except String Part
 | .fraction n d => match fromPair n d with
   | .ok x => .ok x
   | .error _ => .error partError
 | .integer _ => .error partError
 | .boolean _ => .error partError
 | .other => .error partError

def positiveCount : Input → Except String Nat
 | .integer (.ofNat (n+1)) => .ok (n+1)
 | .integer (.ofNat 0) => .error countError
 | .integer (.negSucc _) => .error countError
 | .fraction _ _ => .error countError
 | .boolean _ => .error countError
 | .other => .error countError

def sumPart (a b : Part) : Except String Part :=
 fromPair (a.numerator*b.denominator+b.numerator*a.denominator : Nat)
          (a.denominator*b.denominator : Nat)

set_option genInjectivity false in
structure Work where
 source : String
 initial_vacuum : Part
 outward_retained_vacuum : Part
 first_work : Part
 recurrent_vacuum : Part
 second_work : Part
 final_vacuum : Part
 work_outputs : Part × Part
 combined_work : Part
 vacuum_restored : Bool

theorem Work.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Work.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Work.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Work.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Work.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Work.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Work.mk.inj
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


def work : Except String Work := do
 let initial ← positivePart (.fraction 1 2)
 let residual ← positivePart (.fraction 1 3)
 let first ← takePart initial residual
 let recurrent := foldPart residual
 unless same recurrent upper do throw "the admitted odd recurrence did not reach two-thirds"
 let second ← takePart recurrent initial
 let final ← takePart recurrent second
 pure ⟨"admitted-Fold-recurrence",initial,residual,first,recurrent,second,final,
        (first,second),← sumPart first second,same final initial⟩

set_option genInjectivity false in
structure Series where
 cycle_count : Nat
 work_pairs : List (Part × Part)
 final_vacuum : Part
 all_pairs_exact : Bool

theorem Series.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Series.mk x0 x1 x2 x3 = Series.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Series.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Series.mk x0 x1 x2 x3 = Series.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Series.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def correctPair (x : Part × Part) := same x.1 sixth && same x.2 sixth
def checkPairs : List (Part × Part) → Bool
 | [] => true
 | x::xs => correctPair x && checkPairs xs
def repetition (x : Input) : Except String Series := do
 let n ← positiveCount x
 let l ← run n
 pure ⟨n,l.outputs,l.vacuum,checkPairs l.outputs⟩

set_option genInjectivity false in
structure Boundary where
 source : String
 cyclic_subsystem : List String
 output_boundary : List String
 controller_initial : List String
 controller_final : List String
 vacuum_initial : Part
 vacuum_final : Part
 work_outputs : Part × Part
 audit_output : List String
 cyclic_subsystem_restored : Bool
 global_state_restored : Bool

theorem Boundary.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : Boundary.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Boundary.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Boundary.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : Boundary.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Boundary.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  constructor
  · exact Boundary.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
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
    rfl


def sameController : List String → List String → Bool
 | [],[] => true
 | a::xs,b::ys => SFT.Host.Text.equal a b && sameController xs ys
 | [],_::_ => false
 | _::_,[] => false

def boundaryRecord : Except String Boundary := do
 let c ← work
 let l ← run 1
 -- advance preserves the supplied controller. The output ledger is
 -- append-only. A nonempty ledger cannot equal the initial empty ledger.
 let localOK := sameController initial.controller l.controller && same c.initial_vacuum l.vacuum
 pure ⟨c.source,["vacuum-carrier","controller-configuration"],
       ["two-work-carriers","append-only-audit-carrier"],initial.controller,l.controller,
       c.initial_vacuum,l.vacuum,c.work_outputs,l.audit.headD [],localOK,
       localOK && l.outputs.isEmpty && l.audit.isEmpty⟩

theorem inputTypes :
 positivePart (.fraction 2 4) = .ok half ∧ positivePart (.fraction 1 1) = .ok one ∧
 positivePart (.integer 1) = .error partError ∧ positivePart (.fraction 0 1) = .error partError ∧
 positivePart (.fraction (-1) 2) = .error partError ∧ positivePart (.fraction 3 2) = .error partError ∧
 positivePart (.fraction 1 0) = .error partError ∧
 repetition (.boolean true) = .error countError ∧ repetition (.integer 0) = .error countError ∧
 repetition (.integer (-1)) = .error countError := by repeat' first | constructor | rfl

theorem workFields : work = .ok ⟨"admitted-Fold-recurrence",half,lower,sixth,upper,sixth,
 half,(sixth,sixth),lower,true⟩ := rfl

theorem boundaryFields : boundaryRecord = .ok ⟨"admitted-Fold-recurrence",
 ["vacuum-carrier","controller-configuration"],["two-work-carriers","append-only-audit-carrier"],
 ready,ready,half,half,(sixth,sixth),trace,true,false⟩ := rfl

theorem checkAppend (xs : List (Part × Part)) :
 checkPairs (xs ++ [(sixth,sixth)]) = checkPairs xs := by
 induction xs with
 | nil => rfl
 | cons x xs ih => exact congrArg (fun b => correctPair x && b) ih

theorem checkCopies (n : Nat) : checkPairs (copies (sixth,sixth) n) = true := by
 induction n with
 | zero => rfl
 | succ n ih => rw [copies,checkAppend,ih]

theorem everyCount (n : Nat) : repetition (.integer (.ofNat (n+1))) =
 .ok ⟨n+1,copies (sixth,sixth) (n+1),half,true⟩ := by
 change (run (n+1)).bind (fun l => Except.ok (Series.mk (n+1) l.outputs l.vacuum (checkPairs l.outputs))) = _
 rw [repeatExact]
 change Except.ok (Series.mk (n+1) (copies (sixth,sixth) (n+1)) half (checkPairs (copies (sixth,sixth) (n+1)))) = _
 rw [checkCopies]

-- Count retained work in sixths without casting an accumulated amount
-- back into a single part. Each cycle contributes two separate carriers.
def sixthCount : List (Part × Part) → Option Nat
 | [] => some 0
 | x::xs => if correctPair x then (sixthCount xs).map (· + 2) else none

theorem countAppend (xs : List (Part × Part)) :
 sixthCount (xs ++ [(sixth,sixth)]) = (sixthCount xs).map (· + 2) := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
   change (if correctPair x then (sixthCount (xs ++ [(sixth,sixth)])).map (· + 2) else none) =
     (if correctPair x then (sixthCount xs).map (· + 2) else none).map (· + 2)
   rw [ih]
   cases correctPair x <;> rfl

theorem retainedSixths (n : Nat) : sixthCount (copies (sixth,sixth) n) = some (2*n) := by
 induction n with
 | zero => rfl
 | succ n ih => rw [copies,countAppend,ih,Nat.mul_succ]; rfl
end HistoricalVacuum.Records

namespace HistoricalVacuum.Records
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

theorem admittedFraction (n d : Nat) (hn : 0<n) (hd : 0<d) (h : n≤d) :
 positivePart (.fraction (.ofNat n) d) = .ok (normalizePart n d hn h) := by
 change (match fromPair (.ofNat n) (.ofNat d) with
         | .ok p => Except.ok p
         | .error _ => Except.error partError) = _
 rw [fromPairAdmitted n d hn hd h]

theorem restoredWithOutputs (n : Nat) :
 ∃ s l, repetition (.integer (.ofNat (n+1))) = .ok s ∧ run (n+1) = .ok l ∧
 s.final_vacuum = half ∧ l.controller = ready ∧ s.work_pairs = l.outputs ∧
 s.work_pairs.length = n+1 ∧ sixthCount s.work_pairs = some (2*(n+1)) ∧
 l.audit.length = n+1 ∧ l ≠ initial := by
 refine ⟨_,_,everyCount n,repeatExact (n+1),rfl,rfl,rfl,countCopies _ _,retainedSixths _,countCopies _ _,?_⟩
 intro h
 have e := congrArg (fun l : Ledger => l.outputs.length) h
 change (copies (sixth,sixth) (n+1)).length = 0 at e
 rw [countCopies] at e
 cases e

theorem outputControls :
 sameController ready ["ready"] = false ∧
 sixthCount [(sixth,sixth),(sixth,lower)] = none ∧
 sixthCount (copies (sixth,sixth) 4) = some 8 ∧
 repetition (.other) = .error countError := ⟨rfl,rfl,rfl,rfl⟩
end HistoricalVacuum.Records
