import SFT.Computation.SymbolicValues
namespace SFT.Computation.SymbolicEvaluation
open NumericalError SymbolicValues SFT.Foundation.ExactOperations
open SFT.Mathematics.DiscreteObjects SFT.InformationScience.EncodingMaps

set_option genInjectivity false in
inductive Expr where
 | value : Option Number → Expr
 | name : String → Expr
 | join : Expr → Expr → Expr
 | outside : String → Expr

theorem Expr.join.inj {a a_1 a_2 a_3 : Expr} (h : Expr.join a a_1 = Expr.join a_2 a_3) :
    a = a_2 ∧ a_1 = a_3 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Expr.join.inj_iff {a a_1 a_2 a_3 : Expr} :
    Expr.join a a_1 = Expr.join a_2 a_3 ↔ a = a_2 ∧ a_1 = a_3 := by
  constructor
  · exact Expr.join.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

theorem Expr.name.inj {a a_1 : String} (h : Expr.name a = Expr.name a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Expr.name.inj_iff {a a_1 : String} :
    Expr.name a = Expr.name a_1 ↔ a = a_1 := by
  constructor
  · exact Expr.name.inj
  · rintro h0
    cases h0
    rfl

theorem Expr.outside.inj {a a_1 : String} (h : Expr.outside a = Expr.outside a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Expr.outside.inj_iff {a a_1 : String} :
    Expr.outside a = Expr.outside a_1 ↔ a = a_1 := by
  constructor
  · exact Expr.outside.inj
  · rintro h0
    cases h0
    rfl

theorem Expr.value.inj {a a_1 : Option SFT.Computation.NumericalError.Number} (h : Expr.value a = Expr.value a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Expr.value.inj_iff {a a_1 : Option SFT.Computation.NumericalError.Number} :
    Expr.value a = Expr.value a_1 ↔ a = a_1 := by
  constructor
  · exact Expr.value.inj
  · rintro h0
    cases h0
    rfl


abbrev Environment := List (String × Number)

def evaluate (environment : Environment) (expression : Expr) : Except String Number :=
  if distinct (environment.map Prod.fst) then
    match expression with
    | .value value => match value with
      | none => .error "only exact positive parts are semantic values"
      | some number => match number with
        | .zero => .error "only exact positive parts are semantic values"
        | .negative _ => .error "only exact positive parts are semantic values"
        | .positive part => .ok (.positive part)
    | .name label => match lookupFirst environment label with
      | none => .error "unbound name"
      | some value => .ok value
    | .join left right => match evaluate environment left with
      | .error reason => .error reason
      | .ok a => match evaluate environment right with
        | .error reason => .error reason
        | .ok b => .ok (add a b)
    | .outside _ => .error "expression constructor is outside the generated syntax"
  else .error "binding identity occurs twice"

private theorem stepEval (environment : Environment) (expression : Expr) :
    evaluate environment expression =
  if distinct (environment.map Prod.fst) then
    match expression with
    | .value value => match value with
      | none => .error "only exact positive parts are semantic values"
      | some number => match number with
        | .zero => .error "only exact positive parts are semantic values"
        | .negative _ => .error "only exact positive parts are semantic values"
        | .positive part => .ok (.positive part)
    | .name label => match lookupFirst environment label with
      | none => .error "unbound name"
      | some value => .ok value
    | .join left right => match evaluate environment left with
      | .error reason => .error reason
      | .ok a => match evaluate environment right with
        | .error reason => .error reason
        | .ok b => .ok (add a b)
    | .outside _ => .error "expression constructor is outside the generated syntax"
  else .error "binding identity occurs twice" := by cases expression <;> rfl

inductive Evaluation (environment : Environment) : Expr → Number → Prop where
 | value (part : PositiveFraction) : Evaluation environment (.value (some (.positive part))) (.positive part)
 | name (label : String) (value : Number) (bound : lookupFirst environment label = some value) :
     Evaluation environment (.name label) value
 | join (left right : Expr) (a b : Number) (first : Evaluation environment left a) (second : Evaluation environment right b) :
     Evaluation environment (.join left right) (add a b)

private def fromName (v : Option Number) : Except String Number :=
 match v with
 | none => .error "unbound name"
 | some x => .ok x
private def fromRight (a : Number) (v : Except String Number) : Except String Number :=
 match v with
 | .error reason => .error reason
 | .ok b => .ok (add a b)
private def fromPair (v u : Except String Number) : Except String Number :=
 match v with
 | .error reason => .error reason
 | .ok a => fromRight a u
private theorem nameStep (env : Environment) (key : String) (h : distinct (env.map Prod.fst) = true) :
    evaluate env (.name key) = fromName (lookupFirst env key) := by
  rw [stepEval,h]; rfl
private theorem pairStep (env : Environment) (l r : Expr) (h : distinct (env.map Prod.fst) = true) :
    evaluate env (.join l r) = fromPair (evaluate env l) (evaluate env r) := by
  rw [stepEval,h]; rfl
theorem duplicateEnvironment (environment : Environment) (expression : Expr)
    (duplicate : distinct (environment.map Prod.fst) = false) :
    evaluate environment expression = .error "binding identity occurs twice" := by
  rw [stepEval]; rw [duplicate]; rfl

theorem replay (environment : Environment) (expression : Expr) (value : Number)
    (unique : distinct (environment.map Prod.fst) = true)
    (derivation : Evaluation environment expression value) : evaluate environment expression = .ok value := by
  induction derivation with
  | value part => rw [stepEval]; rw [unique]; rfl
  | name label value bound => rw [nameStep _ _ unique,bound]; rfl
  | join left right a b first second il ir => rw [pairStep _ _ _ unique,il,ir]; rfl

theorem reconstruct (environment : Environment) (expression : Expr) (value : Number)
    (accepted : evaluate environment expression = .ok value) : Evaluation environment expression value := by
  cases u : distinct (environment.map Prod.fst) with
  | false => rw [duplicateEnvironment _ _ u] at accepted; cases accepted
  | true =>
   induction expression generalizing value with

   | value number =>
     rw [stepEval,u] at accepted
     cases number with
     | none => cases accepted
     | some number => cases number with
       | zero => cases accepted
       | negative part => cases accepted
       | positive part => cases accepted; exact .value _
   | name label =>
     rw [nameStep _ _ u] at accepted
     cases bound : lookupFirst environment label with
     | none => rw [bound] at accepted; cases accepted
     | some number => rw [bound] at accepted; cases accepted; exact .name _ _ bound
   | join left right il ir =>
     rw [pairStep _ _ _ u] at accepted
     cases first : evaluate environment left with
     | error reason => rw [first] at accepted; cases accepted
     | ok a =>
       rw [first] at accepted
       cases second : evaluate environment right with
       | error reason => rw [second] at accepted; cases accepted
       | ok b => rw [second] at accepted; cases accepted; exact .join _ _ _ _ (il _ first) (ir _ second)
   | outside tag => rw [stepEval,u] at accepted; cases accepted

theorem sourceAdmission (environment : Environment) (expression : Expr) (value : Number) :
    evaluate environment expression = .ok value ↔
      distinct (environment.map Prod.fst) = true ∧ Evaluation environment expression value := by
  constructor
  · intro accepted
    cases guard : distinct (environment.map Prod.fst) with
    | false => rw [duplicateEnvironment _ _ guard] at accepted; cases accepted
    | true => exact ⟨rfl,reconstruct _ _ _ accepted⟩
  · intro h; exact replay _ _ _ h.1 h.2

theorem nameProvenance (environment : Environment) (label : String) (value : Number)
    (accepted : evaluate environment (.name label) = .ok value) : (label,value) ∈ environment := by
  have derivation := reconstruct _ _ _ accepted
  cases derivation with
  | name label value bound => exact lookupRow _ _ _ bound

theorem literalPositivity (environment : Environment) (literal : Option Number) (value : Number)
    (accepted : evaluate environment (.value literal) = .ok value) :
    ∃ part : PositiveFraction, literal = some (.positive part) ∧ value = .positive part := by
  have derivation := reconstruct _ _ _ accepted
  cases derivation with
  | value part => exact ⟨part,rfl,rfl⟩

theorem joinReconstruction (environment : Environment) (left right : Expr) (value : Number)
    (accepted : evaluate environment (.join left right) = .ok value) :
    ∃ a b, evaluate environment left = .ok a ∧ evaluate environment right = .ok b ∧ value = add a b := by
  have h := (sourceAdmission _ _ _).mp accepted
  cases h.2 with
  | join left right a b first second => exact ⟨a,b,replay _ _ _ h.1 first,replay _ _ _ h.1 second,rfl⟩

end SFT.Computation.SymbolicEvaluation
