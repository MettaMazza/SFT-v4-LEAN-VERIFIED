import SFT.Computation.SecurityPartition
import SFT.Computation.StateTransition
namespace SFT.Computation.Adversarial
open SFT.Mathematics.DiscreteObjects SFT.Mathematics.GeometryTopology SFT.Mathematics.AlgebraOperations

set_option genInjectivity false in
structure Schedule where
  strategy : String
  initial : String
  actions : List String
  trace : List String
  finalState : String
  deriving DecidableEq

theorem Schedule.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Schedule.mk x0 x1 x2 x3 x4 = Schedule.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Schedule.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Schedule.mk x0 x1 x2 x3 x4 = Schedule.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Schedule.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure Model where
  system : StateTransition.System
  strategies : List String
  schedules : List Schedule
  resources : Nat
  secureStates : List String
  stoppingStates : List String

theorem Model.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Model.mk x0 x1 x2 x3 x4 x5 = Model.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Model.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Model.mk x0 x1 x2 x3 x4 x5 = Model.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Model.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def admitted (m : Model) (s : Schedule) : Bool :=
  has m.strategies s.strategy && decide (s.actions.length ≤ m.resources)
def rows (m : Model) : List Schedule := m.schedules.filter (admitted m)
def favorable (m : Model) : List Schedule := (rows m).filter (fun s => has m.secureStates s.finalState)
def unfavorable (m : Model) : List Schedule := (rows m).filter (fun s => !has m.secureStates s.finalState)

theorem rowMeaning (m : Model) (s : Schedule) : s ∈ rows m ↔
    s ∈ m.schedules ∧ s.strategy ∈ m.strategies ∧ s.actions.length ≤ m.resources := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; have q := (andTrue _ _).mp p.2
    exact ⟨p.1,(hasIff _ _).mp q.1,of_decide_eq_true q.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(andTrue _ _).mpr ⟨(hasIff _ _).mpr h.2.1,decide_eq_true h.2.2⟩⟩

theorem favorableMeaning (m : Model) (s : Schedule) : s ∈ favorable m ↔ s ∈ rows m ∧ s.finalState ∈ m.secureStates := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; exact ⟨p.1,(hasIff _ _).mp p.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(hasIff _ _).mpr h.2⟩

theorem unfavorableMeaning (m : Model) (s : Schedule) : s ∈ unfavorable m ↔ s ∈ rows m ∧ s.finalState ∉ m.secureStates := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h
    refine ⟨p.1,?_⟩; intro held
    have yes := (hasIff _ _).mpr held; have no := (notTrue _).mp p.2
    rw [yes] at no; cases no
  · intro h
    have no : has m.secureStates s.finalState = false := by
      cases yes : has m.secureStates s.finalState with
      | false => rfl
      | true => exact False.elim (h.2 ((hasIff _ _).mp yes))
    exact (filterMemberIff _ _ _).mpr ⟨h.1,(notTrue _).mpr no⟩

theorem outcomeExhaustion (m : Model) (s : Schedule) (held : s ∈ rows m) : s ∈ favorable m ∨ s ∈ unfavorable m := by
  cases h : has m.secureStates s.finalState with
  | false => exact .inr ((filterMemberIff _ _ _).mpr ⟨held,(notTrue _).mpr h⟩)
  | true => exact .inl ((favorableMeaning _ _).mpr ⟨held,(hasIff _ _).mp h⟩)

theorem outcomeDisjoint (m : Model) (s : Schedule) (h : s ∈ favorable m) : s ∉ unfavorable m :=
  fun bad => ((unfavorableMeaning _ _).mp bad).2 ((favorableMeaning _ _).mp h).2

def secure (m : Model) : Bool := (rows m).all (fun s => has m.secureStates s.finalState)
theorem exactSecurity (m : Model) : secure m = true ↔ ∀ s, s ∈ rows m → s.finalState ∈ m.secureStates := by
  constructor
  · intro h s held; exact (hasIff _ _).mp (allTrueAtMember _ _ h s held)
  · intro h; exact (allTrueIffMembers _ _).mpr (fun s held => (hasIff _ _).mpr (h s held))

def stops (m : Model) (s : Schedule) : Bool := has m.stoppingStates s.finalState
set_option genInjectivity false in
structure Execution (m : Model) where
  schedule : Schedule
  source : schedule ∈ rows m
  execution : StateTransition.run m.system schedule.initial schedule.actions = .ok schedule.trace
  terminal : schedule.trace.getLast? = some schedule.finalState

theorem _root_.SFT.Computation.Adversarial.Execution.mk.inj : ∀ {m : SFT.Computation.Adversarial.Model} {schedule : SFT.Computation.Adversarial.Schedule}
  {source : schedule ∈ SFT.Computation.Adversarial.rows m}
  {execution :
    SFT.Computation.StateTransition.run (SFT.Computation.Adversarial.Model.system m)
        (SFT.Computation.Adversarial.Schedule.initial schedule)
        (SFT.Computation.Adversarial.Schedule.actions schedule) =
      Except.ok (SFT.Computation.Adversarial.Schedule.trace schedule)}
  {terminal :
    List.getLast? (SFT.Computation.Adversarial.Schedule.trace schedule) =
      Option.some (SFT.Computation.Adversarial.Schedule.finalState schedule)}
  {schedule_1 : SFT.Computation.Adversarial.Schedule} {source_1 : schedule_1 ∈ SFT.Computation.Adversarial.rows m}
  {execution_1 :
    SFT.Computation.StateTransition.run (SFT.Computation.Adversarial.Model.system m)
        (SFT.Computation.Adversarial.Schedule.initial schedule_1)
        (SFT.Computation.Adversarial.Schedule.actions schedule_1) =
      Except.ok (SFT.Computation.Adversarial.Schedule.trace schedule_1)}
  {terminal_1 :
    List.getLast? (SFT.Computation.Adversarial.Schedule.trace schedule_1) =
      Option.some (SFT.Computation.Adversarial.Schedule.finalState schedule_1)},
  SFT.Computation.Adversarial.Execution.mk schedule source execution terminal =
      SFT.Computation.Adversarial.Execution.mk schedule_1 source_1 execution_1 terminal_1 →
    schedule = schedule_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Computation.Adversarial.Execution.mk.inj_iff : ∀ {m : SFT.Computation.Adversarial.Model} (schedule : SFT.Computation.Adversarial.Schedule)
  (source : schedule ∈ SFT.Computation.Adversarial.rows m)
  (execution :
    SFT.Computation.StateTransition.run (SFT.Computation.Adversarial.Model.system m)
        (SFT.Computation.Adversarial.Schedule.initial schedule)
        (SFT.Computation.Adversarial.Schedule.actions schedule) =
      Except.ok (SFT.Computation.Adversarial.Schedule.trace schedule))
  (terminal :
    List.getLast? (SFT.Computation.Adversarial.Schedule.trace schedule) =
      Option.some (SFT.Computation.Adversarial.Schedule.finalState schedule))
  (schedule_1 : SFT.Computation.Adversarial.Schedule) (source_1 : schedule_1 ∈ SFT.Computation.Adversarial.rows m)
  (execution_1 :
    SFT.Computation.StateTransition.run (SFT.Computation.Adversarial.Model.system m)
        (SFT.Computation.Adversarial.Schedule.initial schedule_1)
        (SFT.Computation.Adversarial.Schedule.actions schedule_1) =
      Except.ok (SFT.Computation.Adversarial.Schedule.trace schedule_1))
  (terminal_1 :
    List.getLast? (SFT.Computation.Adversarial.Schedule.trace schedule_1) =
      Option.some (SFT.Computation.Adversarial.Schedule.finalState schedule_1)),
  SFT.Computation.Adversarial.Execution.mk schedule source execution terminal =
      SFT.Computation.Adversarial.Execution.mk schedule_1 source_1 execution_1 terminal_1 ↔
    schedule = schedule_1 := by
  intros
  constructor
  · exact SFT.Computation.Adversarial.Execution.mk.inj
  · rintro rfl
    rfl

set_option genInjectivity false in
structure StoppedExecution (m : Model) extends Execution m where
  stopped : stops m schedule = true

theorem _root_.SFT.Computation.Adversarial.StoppedExecution.mk.inj : ∀ {m : SFT.Computation.Adversarial.Model} {toExecution : SFT.Computation.Adversarial.Execution m}
  {stopped :
    SFT.Computation.Adversarial.stops m (SFT.Computation.Adversarial.Execution.schedule toExecution) = Bool.true}
  {toExecution_1 : SFT.Computation.Adversarial.Execution m}
  {stopped_1 :
    SFT.Computation.Adversarial.stops m (SFT.Computation.Adversarial.Execution.schedule toExecution_1) = Bool.true},
  SFT.Computation.Adversarial.StoppedExecution.mk toExecution stopped =
      SFT.Computation.Adversarial.StoppedExecution.mk toExecution_1 stopped_1 →
    toExecution = toExecution_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Computation.Adversarial.StoppedExecution.mk.inj_iff : ∀ {m : SFT.Computation.Adversarial.Model} (toExecution : SFT.Computation.Adversarial.Execution m)
  (stopped :
    SFT.Computation.Adversarial.stops m (SFT.Computation.Adversarial.Execution.schedule toExecution) = Bool.true)
  (toExecution_1 : SFT.Computation.Adversarial.Execution m)
  (stopped_1 :
    SFT.Computation.Adversarial.stops m (SFT.Computation.Adversarial.Execution.schedule toExecution_1) = Bool.true),
  SFT.Computation.Adversarial.StoppedExecution.mk toExecution stopped =
      SFT.Computation.Adversarial.StoppedExecution.mk toExecution_1 stopped_1 ↔
    toExecution = toExecution_1 := by
  intros
  constructor
  · exact SFT.Computation.Adversarial.StoppedExecution.mk.inj
  · rintro rfl
    rfl

theorem executionMeaning (m : Model) (e : Execution m) :
    StateTransition.Execution m.system e.schedule.initial e.schedule.actions e.schedule.trace :=
  (StateTransition.runFromMeaning _ _ _ _).mp ((StateTransition.runAdmission _ _ _ _).mp e.execution).2

theorem actualSecurity (m : Model) (checked : secure m = true) (e : Execution m) : e.schedule.finalState ∈ m.secureStates :=
  (exactSecurity m).mp checked _ e.source

theorem undefinedAdversary (m : Model) (s : Schedule) (absent : s.strategy ∉ m.strategies) : s ∉ rows m :=
  fun h => absent ((rowMeaning _ _).mp h).2.1

theorem overBudget (m : Model) (s : Schedule) (over : ¬ s.actions.length ≤ m.resources) : s ∉ rows m :=
  fun h => over ((rowMeaning _ _).mp h).2.2

structure Extension (first second : Model) : Prop where
  strategies : ∀ x, x ∈ first.strategies → x ∈ second.strategies
  schedules : ∀ x, x ∈ first.schedules → x ∈ second.schedules
  resources : first.resources ≤ second.resources
  secureStates : ∀ x, x ∈ first.secureStates ↔ x ∈ second.secureStates
  stoppingStates : ∀ x, x ∈ first.stoppingStates → x ∈ second.stoppingStates
  runs : ∀ initial actions trace, StateTransition.run first.system initial actions = .ok trace → StateTransition.run second.system initial actions = .ok trace

theorem rowExtension (first second : Model) (inc : Extension first second) (s : Schedule) (held : s ∈ rows first) : s ∈ rows second := by
  have p := (rowMeaning _ _).mp held
  exact (rowMeaning _ _).mpr ⟨inc.schedules _ p.1,inc.strategies _ p.2.1,Nat.le_trans p.2.2 inc.resources⟩

theorem favorableExtension (first second : Model) (inc : Extension first second) (s : Schedule) (h : s ∈ favorable first) : s ∈ favorable second := by
  have p := (favorableMeaning _ _).mp h
  exact (favorableMeaning _ _).mpr ⟨rowExtension _ _ inc _ p.1,(inc.secureStates _).mp p.2⟩

theorem unfavorableExtension (first second : Model) (inc : Extension first second) (s : Schedule) (h : s ∈ unfavorable first) : s ∈ unfavorable second := by
  have p := (unfavorableMeaning _ _).mp h
  exact (unfavorableMeaning _ _).mpr ⟨rowExtension _ _ inc _ p.1,fun bad => p.2 ((inc.secureStates _).mpr bad)⟩

def extendExecution (first second : Model) (inc : Extension first second) (e : Execution first) : Execution second :=
  ⟨e.schedule,rowExtension _ _ inc _ e.source,inc.runs _ _ _ e.execution,e.terminal⟩

def extendStopped (first second : Model) (inc : Extension first second) (e : StoppedExecution first) : StoppedExecution second :=
  ⟨extendExecution _ _ inc e.toExecution,(hasIff _ _).mpr (inc.stoppingStates _ ((hasIff _ _).mp e.stopped))⟩

theorem retainedSchedule (first second : Model) (inc : Extension first second) (e : Execution first) :
    (extendExecution _ _ inc e).schedule = e.schedule := rfl

theorem noUnfavorable (m : Model) (checked : secure m = true) (s : Schedule) : s ∉ unfavorable m := by
  intro bad; have p := (unfavorableMeaning _ _).mp bad
  exact p.2 ((exactSecurity m).mp checked s p.1)

theorem counterexampleRejectsSecurity (m : Model) (s : Schedule) (h : s ∈ unfavorable m) : secure m ≠ true :=
  fun checked => noUnfavorable m checked s h

end SFT.Computation.Adversarial
