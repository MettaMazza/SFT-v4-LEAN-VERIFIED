import SFT.Chemistry.PeriodicRecurrenceTrace
namespace SFT.Chemistry.GroupPeriodCoordinates
open PeriodicRecurrenceTrace

-- V3 GROUP_PERIOD: each closure-to-reopening step retains its return and
-- subsequent distinct outer class; depth counts these generated witnesses.
set_option genInjectivity false in
structure Reopening (observations : List (Outer → List String)) where
 earlier : Outer
 closed : Outer
 reopened : Outer
 closure : returns observations earlier closed
 successor : PeriodicOrderTrace.coordinate reopened.row = PeriodicOrderTrace.coordinate closed.row + 1
 distinction : ¬ equivalent observations closed reopened

theorem Reopening.mk.inj {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {earlier closed reopened : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {closure : SFT.Chemistry.PeriodicRecurrenceTrace.returns observations earlier closed} {successor : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row reopened) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row closed) + 1} {distinction : ¬SFT.Chemistry.PeriodicRecurrenceTrace.equivalent observations closed reopened} {earlier_1 closed_1 reopened_1 : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {closure_1 : SFT.Chemistry.PeriodicRecurrenceTrace.returns observations earlier_1 closed_1} {successor_1 : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row reopened_1) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row closed_1) + 1} {distinction_1 : ¬SFT.Chemistry.PeriodicRecurrenceTrace.equivalent observations closed_1 reopened_1} (h : Reopening.mk earlier closed reopened closure successor distinction = Reopening.mk earlier_1 closed_1 reopened_1 closure_1 successor_1 distinction_1) :
    earlier = earlier_1 ∧ closed = closed_1 ∧ reopened = reopened_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Reopening.mk.inj_iff {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {earlier closed reopened : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {closure : SFT.Chemistry.PeriodicRecurrenceTrace.returns observations earlier closed} {successor : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row reopened) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row closed) + 1} {distinction : ¬SFT.Chemistry.PeriodicRecurrenceTrace.equivalent observations closed reopened} {earlier_1 closed_1 reopened_1 : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {closure_1 : SFT.Chemistry.PeriodicRecurrenceTrace.returns observations earlier_1 closed_1} {successor_1 : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row reopened_1) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row closed_1) + 1} {distinction_1 : ¬SFT.Chemistry.PeriodicRecurrenceTrace.equivalent observations closed_1 reopened_1} :
    Reopening.mk earlier closed reopened closure successor distinction = Reopening.mk earlier_1 closed_1 reopened_1 closure_1 successor_1 distinction_1 ↔ earlier = earlier_1 ∧ closed = closed_1 ∧ reopened = reopened_1 := by
  constructor
  · exact Reopening.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Coordinate (observations : List (Outer → List String)) where
 element : Outer
 first : Reopening observations
 further : List (Reopening observations)

theorem Coordinate.mk.inj {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {element : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {first : Reopening observations} {further : List (Reopening observations)} {element_1 : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {first_1 : Reopening observations} {further_1 : List (Reopening observations)} (h : Coordinate.mk element first further = Coordinate.mk element_1 first_1 further_1) :
    element = element_1 ∧ first = first_1 ∧ further = further_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Coordinate.mk.inj_iff {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {element : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {first : Reopening observations} {further : List (Reopening observations)} {element_1 : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {first_1 : Reopening observations} {further_1 : List (Reopening observations)} :
    Coordinate.mk element first further = Coordinate.mk element_1 first_1 further_1 ↔ element = element_1 ∧ first = first_1 ∧ further = further_1 := by
  constructor
  · exact Coordinate.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def group (observations : List (Outer → List String)) (coordinate : Coordinate observations) (member : Outer) : Prop :=
 equivalent observations coordinate.element member

def depth {observations : List (Outer → List String)} (coordinate : Coordinate observations) : Nat :=
 1 + coordinate.further.length

def extend {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next : Reopening observations) : Coordinate observations :=
 { coordinate with element := next.reopened, further := coordinate.further ++ [next] }

theorem groupExactly (observations : List (Outer → List String)) (coordinate : Coordinate observations) (member : Outer) :
 group observations coordinate member ↔ ledger observations coordinate.element = ledger observations member :=
 (completeTraceExactly _ _ _).symm

theorem completeClass (observations : List (Outer → List String)) (coordinate : Coordinate observations) :
 group observations coordinate coordinate.element := equivalentReflexive _ _

theorem positiveDepth {observations : List (Outer → List String)} (coordinate : Coordinate observations) : 0 < depth coordinate :=
 by
 unfold depth
 rw [Nat.add_comm]
 exact Nat.zero_lt_succ _

theorem firstDepth (observations : List (Outer → List String)) (first : Reopening observations) :
 depth (⟨first.reopened,first,[]⟩ : Coordinate observations) = 1 := rfl

theorem successorDepth {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next : Reopening observations) : depth (extend coordinate next) = depth coordinate + 1 := by
 unfold depth extend
 rw [SFT.Foundation.CommonRefinement.appendLength]
 exact (Nat.add_assoc _ _ _).symm

theorem preservesClosures {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next prior : Reopening observations) (held : prior ∈ coordinate.further) : prior ∈ (extend coordinate next).further :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem retainsFirstClosure {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next : Reopening observations) : (extend coordinate next).first = coordinate.first := rfl

theorem predecessorOrder {observations : List (Outer → List String)} (step : Reopening observations) :
 PeriodicOrderTrace.coordinate step.closed.row < PeriodicOrderTrace.coordinate step.reopened.row := by
 rw [step.successor]
 exact Nat.lt_succ_self _

theorem witnessedReturn {observations : List (Outer → List String)} (step : Reopening observations) :
 ledger observations step.earlier = ledger observations step.closed := (completeTraceExactly _ _ _).mpr step.closure.2

theorem reopeningDistinguished {observations : List (Outer → List String)} (step : Reopening observations) :
 ledger observations step.closed ≠ ledger observations step.reopened := fun h => step.distinction ((completeTraceExactly _ _ _).mp h)

-- A page drawing is attached metadata. Neither component reads it.
set_option genInjectivity false in
structure Drawn (observations : List (Outer → List String)) where
 coordinate : Coordinate observations
 page : String

theorem Drawn.mk.inj {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {coordinate : Coordinate observations} {page : String} {coordinate_1 : Coordinate observations} {page_1 : String} (h : Drawn.mk coordinate page = Drawn.mk coordinate_1 page_1) :
    coordinate = coordinate_1 ∧ page = page_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Drawn.mk.inj_iff {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {coordinate : Coordinate observations} {page : String} {coordinate_1 : Coordinate observations} {page_1 : String} :
    Drawn.mk coordinate page = Drawn.mk coordinate_1 page_1 ↔ coordinate = coordinate_1 ∧ page = page_1 := by
  constructor
  · exact Drawn.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def redraw {observations : List (Outer → List String)} (drawn : Drawn observations) (page : String) : Drawn observations :=
 {drawn with page := page}

theorem layoutIndependent {observations : List (Outer → List String)} (drawn : Drawn observations) (page : String) :
 (redraw drawn page).coordinate = drawn.coordinate := rfl

-- A successor between reopening events changes the element, not the counted depth.
def advance {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next : Outer) : Coordinate observations := {coordinate with element := next}

set_option genInjectivity false in
inductive History (observations : List (Outer → List String)) : Coordinate observations → Type where
 | first (opening : Reopening observations) : History observations ⟨opening.reopened,opening,[]⟩
 | next {prior : Coordinate observations} (history : History observations prior) (next : Outer)
   (successor : PeriodicOrderTrace.coordinate next.row = PeriodicOrderTrace.coordinate prior.element.row + 1) :
   History observations (advance prior next)
 | reopen {prior : Coordinate observations} (history : History observations prior) (opening : Reopening observations)
   (linked : opening.closed = prior.element) : History observations (extend prior opening)

theorem History.next.inj {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {prior : Coordinate observations} {history : History observations prior} {next : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {successor : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row next) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row (Coordinate.element prior)) + 1} {history_1 : History observations prior} {successor_1 : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row next) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row (Coordinate.element prior)) + 1} (h : History.next history next successor = History.next history_1 next successor_1) :
    history = history_1 := by
  cases h
  exact rfl

theorem History.next.inj_iff {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {prior : Coordinate observations} {history : History observations prior} {next : SFT.Chemistry.PeriodicRecurrenceTrace.Outer} {successor : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row next) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row (Coordinate.element prior)) + 1} {history_1 : History observations prior} {successor_1 : SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row next) = SFT.Chemistry.PeriodicOrderTrace.coordinate (SFT.Chemistry.PeriodicRecurrenceTrace.Outer.row (Coordinate.element prior)) + 1} :
    History.next history next successor = History.next history_1 next successor_1 ↔ history = history_1 := by
  constructor
  · exact History.next.inj
  · rintro h0
    cases h0
    rfl

theorem History.reopen.inj {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {prior : Coordinate observations} {history : History observations prior} {opening : Reopening observations} {linked : Reopening.closed opening = Coordinate.element prior} {history_1 : History observations prior} {linked_1 : Reopening.closed opening = Coordinate.element prior} (h : History.reopen history opening linked = History.reopen history_1 opening linked_1) :
    history = history_1 := by
  cases h
  exact rfl

theorem History.reopen.inj_iff {observations : List (SFT.Chemistry.PeriodicRecurrenceTrace.Outer → List String)} {prior : Coordinate observations} {history : History observations prior} {opening : Reopening observations} {linked : Reopening.closed opening = Coordinate.element prior} {history_1 : History observations prior} {linked_1 : Reopening.closed opening = Coordinate.element prior} :
    History.reopen history opening linked = History.reopen history_1 opening linked_1 ↔ history = history_1 := by
  constructor
  · exact History.reopen.inj
  · rintro h0
    cases h0
    rfl


def records {observations : List (Outer → List String)} {last : Coordinate observations} :
 History observations last → List (Coordinate observations)
 | .first opening => [⟨opening.reopened,opening,[]⟩]
 | @History.next _ prior history next _ => records history ++ [advance prior next]
 | @History.reopen _ prior history opening _ => records history ++ [extend prior opening]

def pair {observations : List (Outer → List String)} (coordinate : Coordinate observations) :=
 (ledger observations coordinate.element,depth coordinate)

def classifiedPrefix {observations : List (Outer → List String)} {last : Coordinate observations}
 (history : History observations last) := (records history).map (fun c => (c.element,pair c))

theorem everyCoordinateHasBoth {observations : List (Outer → List String)} (coordinate : Coordinate observations) :
 (pair coordinate).1 = ledger observations coordinate.element ∧ (pair coordinate).2 = depth coordinate := ⟨rfl,rfl⟩

theorem unchangedDepthBetweenReopenings {observations : List (Outer → List String)}
 (coordinate : Coordinate observations) (next : Outer) : depth (advance coordinate next) = depth coordinate := rfl

theorem successorClassExactly {observations : List (Outer → List String)} (coordinate : Coordinate observations)
 (next member : Outer) : group observations (advance coordinate next) member ↔ equivalent observations next member := ⟨id,id⟩

theorem everyRecordAssigned {observations : List (Outer → List String)} {last : Coordinate observations}
 (history : History observations last) (coordinate : Coordinate observations) (held : coordinate ∈ records history) :
 (coordinate.element,pair coordinate) ∈ classifiedPrefix history := SFT.Foundation.Count.TraceDerivation.memMap _ coordinate _ held

theorem noRecordLost {observations : List (Outer → List String)} {last : Coordinate observations}
 (history : History observations last) : (classifiedPrefix history).length = (records history).length := SFT.Foundation.CommonRefinement.mapLength _ _

theorem nextRetainsCoordinate {observations : List (Outer → List String)} {last : Coordinate observations}
 (history : History observations last) (next : Outer)
 (successor : PeriodicOrderTrace.coordinate next.row = PeriodicOrderTrace.coordinate last.element.row + 1)
 (old : Coordinate observations) (held : old ∈ records history) : old ∈ records (.next history next successor) :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem reopeningRetainsCoordinate {observations : List (Outer → List String)} {last : Coordinate observations}
 (history : History observations last) (opening : Reopening observations) (linked : opening.closed = last.element)
 (old : Coordinate observations) (held : old ∈ records history) : old ∈ records (.reopen history opening linked) :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem namedFamilyCannotMerge {observations : List (Outer → List String)} (a b : Coordinate observations)
 (different : ¬ equivalent observations a.element b.element) : (pair a).1 ≠ (pair b).1 :=
 fun equal => different ((completeTraceExactly _ _ _).mp equal)

theorem sharedGroupExactly {observations : List (Outer → List String)} (a b : Coordinate observations) :
 (pair a).1 = (pair b).1 ↔ equivalent observations a.element b.element := completeTraceExactly _ _ _

end SFT.Chemistry.GroupPeriodCoordinates
