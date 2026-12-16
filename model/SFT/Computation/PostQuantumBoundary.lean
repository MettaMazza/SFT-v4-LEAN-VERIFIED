import SFT.Computation.SecurityDefinition
import SFT.Computation.StateTransition
namespace SFT.Computation.PostQuantumBoundary
open SFT.Mathematics.DiscreteObjects SFT.Mathematics.GeometryTopology SFT.Mathematics.AlgebraOperations

inductive Capability where
  | classical | quantumInterface
  deriving DecidableEq
set_option genInjectivity false in
structure Oracle where
  identity : String
  capability : Capability
  deriving DecidableEq

theorem Oracle.mk.inj {x0 x1 y0 y1} (h : Oracle.mk x0 x1 = Oracle.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Oracle.mk.inj_iff {x0 x1 y0 y1} : Oracle.mk x0 x1 = Oracle.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Oracle.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure Query where
  oracle : Oracle
  input : String
  response : String
  cost : Nat
  deriving DecidableEq

theorem Query.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Query.mk x0 x1 x2 x3 = Query.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Query.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Query.mk x0 x1 x2 x3 = Query.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Query.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Model where
  scheme : StateTransition.System
  interface : List Oracle
  queryRows : List Query
  queryLimit : Nat
  resourceLimit : Nat
  reductionDependencies : List String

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


def admitted (m : Model) (q : Query) : Bool := has m.interface q.oracle && has m.queryRows q
def queryCost : List Query → Nat
  | [] => 0
  | q::qs => q.cost + queryCost qs

def ledgerAdmitted (m : Model) (queries : List Query) : Bool :=
  queries.all (admitted m) && decide (queries.length ≤ m.queryLimit) && decide (queryCost queries ≤ m.resourceLimit)

theorem queryMeaning (m : Model) (q : Query) : admitted m q = true ↔ q.oracle ∈ m.interface ∧ q ∈ m.queryRows := by
  constructor
  · intro h; have p := (andTrue _ _).mp h; exact ⟨(hasIff _ _).mp p.1,(hasIff _ _).mp p.2⟩
  · intro h; exact (andTrue _ _).mpr ⟨(hasIff _ _).mpr h.1,(hasIff _ _).mpr h.2⟩

theorem ledgerMeaning (m : Model) (queries : List Query) : ledgerAdmitted m queries = true ↔
    (∀ q, q ∈ queries → q.oracle ∈ m.interface ∧ q ∈ m.queryRows) ∧
    queries.length ≤ m.queryLimit ∧ queryCost queries ≤ m.resourceLimit := by
  constructor
  · intro h; have p := (andTrue _ _).mp h; have q := (andTrue _ _).mp p.1
    exact ⟨fun x held => (queryMeaning _ _).mp (allTrueAtMember _ _ q.1 x held),of_decide_eq_true q.2,of_decide_eq_true p.2⟩
  · intro h; exact (andTrue _ _).mpr ⟨(andTrue _ _).mpr ⟨(allTrueIffMembers _ _).mpr (fun q held => (queryMeaning _ _).mpr (h.1 q held)),decide_eq_true h.2.1⟩,decide_eq_true h.2.2⟩

def classical (queries : List Query) : Bool := queries.all (fun q => decide (q.oracle.capability = .classical))
set_option genInjectivity false in
structure DeclaredLedger (m : Model) where
  queries : List Query
  admitted : ledgerAdmitted m queries = true

theorem DeclaredLedger.mk.inj {m : Model} {queries : List Query} {admitted : ledgerAdmitted m queries = Bool.true} {queries_1 : List Query} {admitted_1 : ledgerAdmitted m queries_1 = Bool.true} (h : DeclaredLedger.mk queries admitted = DeclaredLedger.mk queries_1 admitted_1) :
    queries = queries_1 := by
  cases h
  exact rfl

theorem DeclaredLedger.mk.inj_iff {m : Model} {queries : List Query} {admitted : ledgerAdmitted m queries = Bool.true} {queries_1 : List Query} {admitted_1 : ledgerAdmitted m queries_1 = Bool.true} :
    DeclaredLedger.mk queries admitted = DeclaredLedger.mk queries_1 admitted_1 ↔ queries = queries_1 := by
  constructor
  · exact DeclaredLedger.mk.inj
  · rintro h0
    cases h0
    rfl

set_option genInjectivity false in
structure ClassicalLedger (m : Model) extends DeclaredLedger m where
  operational : classical queries = true

theorem ClassicalLedger.mk.inj {m : Model} {toDeclaredLedger : DeclaredLedger m} {operational : classical (DeclaredLedger.queries toDeclaredLedger) = Bool.true} {toDeclaredLedger_1 : DeclaredLedger m} {operational_1 : classical (DeclaredLedger.queries toDeclaredLedger_1) = Bool.true} (h : ClassicalLedger.mk toDeclaredLedger operational = ClassicalLedger.mk toDeclaredLedger_1 operational_1) :
    toDeclaredLedger = toDeclaredLedger_1 := by
  cases h
  exact rfl

theorem ClassicalLedger.mk.inj_iff {m : Model} {toDeclaredLedger : DeclaredLedger m} {operational : classical (DeclaredLedger.queries toDeclaredLedger) = Bool.true} {toDeclaredLedger_1 : DeclaredLedger m} {operational_1 : classical (DeclaredLedger.queries toDeclaredLedger_1) = Bool.true} :
    ClassicalLedger.mk toDeclaredLedger operational = ClassicalLedger.mk toDeclaredLedger_1 operational_1 ↔ toDeclaredLedger = toDeclaredLedger_1 := by
  constructor
  · exact ClassicalLedger.mk.inj
  · rintro h0
    cases h0
    rfl


theorem classicalOnly (m : Model) (ledger : ClassicalLedger m) (q : Query) (held : q ∈ ledger.queries) : q.oracle.capability = .classical :=
  of_decide_eq_true (allTrueAtMember _ _ ledger.operational q held)

theorem declaredQuantumNotClassical (m : Model) (ledger : ClassicalLedger m) (q : Query)
    (held : q ∈ ledger.queries) (quantum : q.oracle.capability = .quantumInterface) : False := by
  have h := classicalOnly m ledger q held
  rw [quantum] at h; cases h

set_option genInjectivity false in
structure ClassicalExecution (m : Model) where
  ledger : ClassicalLedger m
  initial : String
  actions : List String
  trace : List String
  run : StateTransition.run m.scheme initial actions = .ok trace

theorem ClassicalExecution.mk.inj {m : Model} {ledger : ClassicalLedger m} {initial : String} {actions trace : List String} {run : SFT.Computation.StateTransition.run (Model.scheme m) initial actions = Except.ok trace} {ledger_1 : ClassicalLedger m} {initial_1 : String} {actions_1 trace_1 : List String} {run_1 : SFT.Computation.StateTransition.run (Model.scheme m) initial_1 actions_1 = Except.ok trace_1} (h : ClassicalExecution.mk ledger initial actions trace run = ClassicalExecution.mk ledger_1 initial_1 actions_1 trace_1 run_1) :
    ledger = ledger_1 ∧ initial = initial_1 ∧ actions = actions_1 ∧ trace = trace_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem ClassicalExecution.mk.inj_iff {m : Model} {ledger : ClassicalLedger m} {initial : String} {actions trace : List String} {run : SFT.Computation.StateTransition.run (Model.scheme m) initial actions = Except.ok trace} {ledger_1 : ClassicalLedger m} {initial_1 : String} {actions_1 trace_1 : List String} {run_1 : SFT.Computation.StateTransition.run (Model.scheme m) initial_1 actions_1 = Except.ok trace_1} :
    ClassicalExecution.mk ledger initial actions trace run = ClassicalExecution.mk ledger_1 initial_1 actions_1 trace_1 run_1 ↔ ledger = ledger_1 ∧ initial = initial_1 ∧ actions = actions_1 ∧ trace = trace_1 := by
  constructor
  · exact ClassicalExecution.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


theorem classicalTrace (m : Model) (e : ClassicalExecution m) :
    StateTransition.Execution m.scheme e.initial e.actions e.trace :=
  (StateTransition.runFromMeaning _ _ _ _).mp ((StateTransition.runAdmission _ _ _ _).mp e.run).2

def unmetDependencies (m : Model) (available : List String) : List String :=
  m.reductionDependencies.filter (fun d => !has available d)

theorem missingDependencyMeaning (m : Model) (available : List String) (d : String) : d ∈ unmetDependencies m available ↔
    d ∈ m.reductionDependencies ∧ d ∉ available := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h
    refine ⟨p.1,?_⟩; intro yes; have no := (notTrue _).mp p.2
    rw [(hasIff _ _).mpr yes] at no; cases no
  · intro h
    have no : has available d = false := by
      cases test : has available d with
      | false => rfl
      | true => exact False.elim (h.2 ((hasIff _ _).mp test))
    exact (filterMemberIff _ _ _).mpr ⟨h.1,(notTrue _).mpr no⟩

structure Migration (first second : Model) : Prop where
  interface : ∀ x, x ∈ first.interface → x ∈ second.interface
  queries : ∀ x, x ∈ first.queryRows → x ∈ second.queryRows
  queryLimit : first.queryLimit ≤ second.queryLimit
  resourceLimit : first.resourceLimit ≤ second.resourceLimit
  dependencies : ∀ x, x ∈ first.reductionDependencies → x ∈ second.reductionDependencies
  runs : ∀ initial actions trace, StateTransition.run first.scheme initial actions = .ok trace → StateTransition.run second.scheme initial actions = .ok trace

theorem ledgerMigration (first second : Model) (inc : Migration first second) (queries : List Query)
    (h : ledgerAdmitted first queries = true) : ledgerAdmitted second queries = true := by
  have p := (ledgerMeaning _ _).mp h
  exact (ledgerMeaning _ _).mpr ⟨fun q held => ⟨inc.interface _ (p.1 q held).1,inc.queries _ (p.1 q held).2⟩,
    Nat.le_trans p.2.1 inc.queryLimit,Nat.le_trans p.2.2 inc.resourceLimit⟩

def migrateClassical (first second : Model) (inc : Migration first second) (e : ClassicalExecution first) : ClassicalExecution second :=
  ⟨⟨⟨e.ledger.queries,ledgerMigration _ _ inc _ e.ledger.admitted⟩,e.ledger.operational⟩,e.initial,e.actions,e.trace,inc.runs _ _ _ e.run⟩

theorem migrationRetainsQueries (first second : Model) (inc : Migration first second) (e : ClassicalExecution first) :
    (migrateClassical _ _ inc e).ledger.queries = e.ledger.queries := rfl

set_option genInjectivity false in
structure ReductionUse (m : Model) (first second : SecurityDefinition.Model) where
  available : List String
  dependencies : ∀ d, d ∈ m.reductionDependencies → d ∈ available
  certificate : SecurityDefinition.Reduction first second

theorem ReductionUse.mk.inj {m : Model} {first second : SFT.Computation.SecurityDefinition.Model} {available : List String} {dependencies : ∀ (d : String), d ∈ Model.reductionDependencies m → d ∈ available} {certificate : SFT.Computation.SecurityDefinition.Reduction first second} {available_1 : List String} {dependencies_1 : ∀ (d : String), d ∈ Model.reductionDependencies m → d ∈ available_1} {certificate_1 : SFT.Computation.SecurityDefinition.Reduction first second} (h : ReductionUse.mk available dependencies certificate = ReductionUse.mk available_1 dependencies_1 certificate_1) :
    available = available_1 ∧ certificate = certificate_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ReductionUse.mk.inj_iff {m : Model} {first second : SFT.Computation.SecurityDefinition.Model} {available : List String} {dependencies : ∀ (d : String), d ∈ Model.reductionDependencies m → d ∈ available} {certificate : SFT.Computation.SecurityDefinition.Reduction first second} {available_1 : List String} {dependencies_1 : ∀ (d : String), d ∈ Model.reductionDependencies m → d ∈ available_1} {certificate_1 : SFT.Computation.SecurityDefinition.Reduction first second} :
    ReductionUse.mk available dependencies certificate = ReductionUse.mk available_1 dependencies_1 certificate_1 ↔ available = available_1 ∧ certificate = certificate_1 := by
  constructor
  · exact ReductionUse.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


theorem dependencyComplete (m : Model) (first second : SecurityDefinition.Model) (use : ReductionUse m first second) (d : String) :
    d ∉ unmetDependencies m use.available := by
  intro h; have p := (missingDependencyMeaning _ _ _).mp h
  exact p.2 (use.dependencies d p.1)

theorem certifiedBoundedTransfer (m : Model) (first second : SecurityDefinition.Model) (use : ReductionUse m first second)
    (budget : Nat) (checked : SecurityDefinition.boundedFail second budget = true) :
    SecurityDefinition.boundedFail first budget = true :=
  SecurityDefinition.reductionBoundedFailure _ _ use.certificate budget checked

end SFT.Computation.PostQuantumBoundary
