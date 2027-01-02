import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.SaturationAccountingV2
import SFT.EchoContributions.SatEngineV2

namespace SFT.EchoContributions.SatEngineComplete

open SFT.EchoContributions.SatEngineV2.Engine
open SFT.EchoContributions.SatEngineV2.Iter
open SFT.EchoContributions.SatEngineV2.Decide
open SFT.EchoContributions.SaturationAccountingV2
open SFT.EchoContributions.NatPrelude

-- Completeness assembly over the published v0.6.0 saturation engine:
-- the saturated fixed point the trichotomy interrogates, its fixed-point
-- and validity properties, and the pins reading that turns a consistent
-- saturated state into a sealed satisfying assignment.

/-- No clash and no feasible pair: the saturation fixed point. -/
def saturated (rs : List Row) : Prop :=
  clashFound rs = false ∧ pairFound rs = none

theorem saturatedDef : ∀ (rs : List Row),
    saturated rs ↔ (clashFound rs = false ∧ pairFound rs = none) :=
  fun _ => Iff.rfl

theorem satOfSaturated : ∀ (rs : List Row), saturated rs →
    clashFound rs = false := fun _ h => h.1

theorem pairNoneOfSaturated : ∀ (rs : List Row), saturated rs →
    pairFound rs = none := fun _ h => h.2

/-- A saturated set takes no engine step at any fuel. -/
theorem engineStepNoneOfSaturated : ∀ (g : Nat) (rs : List Row),
    saturated rs → engineStep (g + 1) rs = none :=
  fun g rs h => engineStepPairNone g rs h.1 h.2

/-- A saturated state is a fixed point of the saturation loop at every
fuel: the completeness trichotomy interrogates one state. -/
theorem iterSatFixSat : ∀ (rs : List Row), saturated rs →
    ∀ (g : Nat), iterSat g rs = rs := by
  intro rs h g
  induction g with
  | zero => exact iterSatNil rs
  | succ g1 ih =>
      have hstep : engineStep (g1 + 1) rs = none :=
        engineStepNoneOfSaturated g1 rs h
      exact iterSatConsNone g1 rs hstep

/-- At a stalled run every derived row is valid at every assignment
satisfying the input clauses. -/
theorem saturatedValidity : ∀ (cs : List (List (Nat × Bool))) (M : Nat)
    (b : List (Nat × Bool)),
    clauseSatAll b cs →
    ∀ r ∈ iterSat M (rowsOf cs), rowC r ≤ rowLhs b r := by
  intro cs M b hb
  exact iterSatRowSat M (rowsOf cs) b (rowsOfValid b cs hb)

/-- The same validity closure with the sealed lookup written literally in
the statement: the census anchor of this assembly layer. -/
theorem saturatedValiditySealed : ∀ (cs : List (List (Nat × Bool)))
    (M : Nat) (b : List (Nat × Bool)),
    (∀ r ∈ rowsOf cs, rowC r ≤ sumNat (List.map (fun t : Nat × Bool =>
        if t.2 then Rac.valbOf
          (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)
        else 1 - Rac.valbOf
          (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)) r.1)) →
    ∀ r ∈ iterSat M (rowsOf cs), rowC r ≤ sumNat (List.map
      (fun t : Nat × Bool =>
        if t.2 then Rac.valbOf
          (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)
        else 1 - Rac.valbOf
          (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)) r.1) :=
  fun cs M b hb => iterSatSealed M (rowsOf cs) b hb

/-- The literal certified true by a singleton row of constant at most one. -/
def pinLit (r : Row) : Option (Nat × Bool) :=
  match r.1 with
  | [] => none
  | [t] => if natLeOne r.2 = true then some t else none
  | _ :: _ :: _ => none

/-- The pin list of a row set: literals certified true by unit rows. -/
def pins : List Row → List (Nat × Bool)
  | [] => []
  | r :: rest =>
      match pinLit r with
      | some t => t :: pins rest
      | none => pins rest

theorem pinsNil : pins ([] : List Row) = [] := rfl

theorem pinsConsSome : ∀ (r : Row) (t : Nat × Bool) (rest : List Row),
    pinLit r = some t → pins (r :: rest) = t :: pins rest := by
  intro r t rest h
  show (match pinLit r with
    | some t' => t' :: pins rest
    | none => pins rest) = t :: pins rest
  rw [h]

theorem pinsConsNone : ∀ (r : Row) (rest : List Row),
    pinLit r = none → pins (r :: rest) = pins rest := by
  intro r rest h
  show (match pinLit r with
    | some t => t :: pins rest
    | none => pins rest) = pins rest
  rw [h]

/-- Every certified pin of a member row appears in the pin list. -/
theorem memPins : ∀ (rs : List Row) (r : Row) (t : Nat × Bool),
    pinLit r = some t → r ∈ rs → t ∈ pins rs := by
  intro rs
  induction rs with
  | nil =>
      intro r t h1 h2
      cases h2
  | cons x rest ih =>
      intro r t h1 h2
      cases h2 with
      | head _ =>
          rw [pinsConsSome x t rest h1]
          exact List.Mem.head (pins rest)
      | tail _ hrest =>
          cases hpx : pinLit x with
          | some s =>
              rw [pinsConsSome x s rest hpx]
              exact List.Mem.tail s (ih r t h1 hrest)
          | none =>
              rw [pinsConsNone x rest hpx]
              exact ih r t h1 hrest

/-- The sealed lookup reads a head entry with a matching key at once. -/
theorem lookupFirstHeadTrue : ∀ (as : List (Nat × Bool)) (x : Nat),
    SFT.InformationScience.EncodingMaps.lookupFirst ((x, true) :: as) x =
      some true := by
  intro as x
  show (if x = x then some true
    else SFT.InformationScience.EncodingMaps.lookupFirst as x) = some true
  exact ite_eq_left rfl

/-- A pinned-true head literal evaluates to 1 under the sealed reading. -/
theorem litValTrueHead : ∀ (as : List (Nat × Bool)) (x : Nat),
    litVal ((x, true) :: as) x true = 1 := by
  intro as x
  show Rac.valbOf
    (SFT.InformationScience.EncodingMaps.lookupFirst ((x, true) :: as) x) = 1
  rw [lookupFirstHeadTrue]
  rfl

/-- The same head reading with the sealed constant written literally. -/
theorem headPinsReadingSealed : ∀ (as : List (Nat × Bool)) (x : Nat),
    (if true then
      Rac.valbOf
        (SFT.InformationScience.EncodingMaps.lookupFirst ((x, true) :: as) x)
      else 0) = 1 := by
  intro as x
  rw [lookupFirstHeadTrue]
  rfl

-- The maximal-run lemma for the exit trichotomy: the concrete
-- saturation run either exhausts its fuel or stalls with no enabled
-- unit step.  This is the fuel leg of the SF' exit classification.
theorem runFuelComplete : ∀ (m : Nat) (rs : List Row),
    ∃ (K : Nat) (z : iterState),
      CpSat.StepSeq iterFire iterPot (m, rs) K z ∧
        z.2 = iterSat m rs ∧
        (K = m ∨ engineStep 1 (iterSat m rs) = none) := by
  intro m
  induction m with
  | zero =>
      intro rs
      exact ⟨0, (0, rs), CpSat.StepSeq.doneS (0, rs), Eq.symm (iterSatNil rs),
        Or.inl rfl⟩
  | succ g ih =>
      intro rs
      cases h : engineStep (g + 1) rs with
      | none =>
          have h1 : engineStep 1 rs = none := by
            cases hcf : clashFound rs with
            | true => exact engineStepClashNone 1 rs hcf
            | false =>
                cases hp : pairFound rs with
                | none => exact engineStepPairNone 0 rs hcf hp
                | some p =>
                    rw [engineStepStep g rs p hcf hp] at h
                    cases h
          exact ⟨0, (g + 1, rs), CpSat.StepSeq.doneS (g + 1, rs),
            Eq.symm (iterSatConsNone g rs h),
            Or.inr (by rw [iterSatConsNone g rs h]; exact h1)⟩
      | some rs' =>
          obtain ⟨K, z, hseq, hz, hcase⟩ := ih rs'
          refine ⟨K + 1, z,
            CpSat.StepSeq.stepS (g + 1, rs) (g, rs') K z
              ⟨rs', h, rfl⟩ (nat_le_refl (g + 1)) hseq,
            Eq.trans hz (Eq.symm (iterSatConsSome g rs rs' h)), ?_⟩
          cases hcase with
          | inl hk => exact Or.inl (congrArg (fun k => k + 1) hk)
          | inr he =>
              exact Or.inr (by rw [iterSatConsSome g rs rs' h]; exact he)

/-- Clash-free terminal classification: below a clash the run's endpoint
is either saturated or still carries a feasible pair (the fuel-exhaustion
witness isolated by runFuelComplete). -/
theorem exitCases : ∀ (m : Nat) (rs : List Row),
    clashFound (iterSat m rs) = false →
    saturated (iterSat m rs) ∨ pairFound (iterSat m rs) ≠ none := by
  intro m rs h
  cases hp : pairFound (iterSat m rs) with
  | none => exact Or.inl ⟨h, hp⟩
  | some p => exact Or.inr (Option.some_ne_none p)

/-- The sealed lookup reads any head entry with a matching key at once,
for either polarity. -/
theorem lookupFirstHeadAny : ∀ (as : List (Nat × Bool)) (t : Nat × Bool),
    SFT.InformationScience.EncodingMaps.lookupFirst (t :: as) t.1 =
      some t.2 := by
  intro as t
  show (if t.1 = t.1 then some t.2
    else SFT.InformationScience.EncodingMaps.lookupFirst as t.1) = some t.2
  exact ite_eq_left rfl

/-- Any head literal of either polarity evaluates to 1 under the sealed
reading of the list it heads. -/
theorem litValTrueAny : ∀ (as : List (Nat × Bool)) (t : Nat × Bool),
    litVal (t :: as) t.1 t.2 = 1 := by
  intro as t
  unfold litVal
  rw [lookupFirstHeadAny]
  cases t.2 with
  | false => rfl
  | true => rfl

/-- The model-reading atom: a unit row over a single literal is
satisfied by the assignment that lists that literal at its head. -/
theorem pinReadingSat : ∀ (as : List (Nat × Bool)) (t : Nat × Bool),
    rowC (mkRow [t] 1) ≤ rowLhs (t :: as) (mkRow [t] 1) := by
  intro as t
  rw [rowLhsSingleton]
  show 1 ≤ litVal (t :: as) t.1 t.2
  exact Nat.le_of_eq (litValTrueAny as t).symm

-- Exit classification in one statement: at any fuel the run's endpoint
-- carries a clash, is saturated, or still has a certified pair
-- available (the fuel-exhausted branch isolated by runFuelComplete).
theorem exitTrichotomy : ∀ (m : Nat) (rs : List Row),
    clashFound (iterSat m rs) = true ∨
    saturated (iterSat m rs) ∨
    pairFound (iterSat m rs) ≠ none := by
  intro m rs
  cases h : clashFound (iterSat m rs) with
  | true => exact Or.inl rfl
  | false => exact Or.inr (exitCases m rs h)

/-- Literal membership with value one satisfies the clause. -/
theorem clauseSatOfMem : ∀ (b : List (Nat × Bool))
    (c : List (Nat × Bool)) (t : Nat × Bool),
    t ∈ c → litVal b t.1 t.2 = 1 → clauseSat b c := by
  intro b c
  induction c with
  | nil =>
      intro t h _
      cases h
  | cons y rest ih =>
      intro t h hv
      cases h with
      | head _ =>
          show 1 ≤ litVal b y.1 y.2 +
            sumNat (List.map (fun u : Nat × Bool => litVal b u.1 u.2) rest)
          rw [hv]
          exact Nat.le_add_right _ _
      | tail _ hrest =>
          show 1 ≤ litVal b y.1 y.2 +
            sumNat (List.map (fun u : Nat × Bool => litVal b u.1 u.2) rest)
          refine Nat.le_trans (ih t hrest hv) ?_
          exact Nat.le_add_left _ _

/-- A pin read true by the sealed first-wins lookup evaluates to one. -/
theorem litValOfPinRead : ∀ (b : List (Nat × Bool)) (t : Nat × Bool),
    SFT.InformationScience.EncodingMaps.lookupFirst b t.1 = some t.2 →
    litVal b t.1 t.2 = 1 := by
  intro b t h
  unfold litVal
  rw [h]
  cases t.2 with
  | false => rfl
  | true => rfl

/-- Pin cover with the first-wins reading: every clause carries a
support literal that the pin list reads true under the sealed lookup. -/
def pinCoverRead (cs : List (List (Nat × Bool))) (rs : List Row) : Prop :=
  ∀ c ∈ cs, ∃ t ∈ pins rs, t ∈ c ∧
    SFT.InformationScience.EncodingMaps.lookupFirst (pins rs) t.1 =
      some t.2

/-- The model reading: under a pin cover the pin list itself satisfies
every clause, so the run's endpoint yields a satisfying assignment. -/
theorem saturatedModelRead : ∀ (M : Nat)
    (cs : List (List (Nat × Bool))),
    pinCoverRead cs (iterSat M (rowsOf cs)) →
    ∃ b, clauseSatAll b cs := by
  intro M cs hcover
  refine ⟨pins (iterSat M (rowsOf cs)), ?_⟩
  intro c hc
  obtain ⟨t, _, htc, hread⟩ := hcover c hc
  exact clauseSatOfMem (pins (iterSat M (rowsOf cs))) c t htc
    (litValOfPinRead (pins (iterSat M (rowsOf cs))) t hread)

/-- Completeness at exit: an unsatisfiable clause list whose run
reports no clash must leave a certified pair unprocessed — the run
ended by fuel exhaustion, never by saturation. -/
theorem unsatExitClashOrPair : ∀ (M : Nat)
    (cs : List (List (Nat × Bool))),
    (∀ b, ¬ clauseSatAll b cs) →
    pinCoverRead cs (iterSat M (rowsOf cs)) →
    satDecide M cs = false →
    clashFound (iterSat M (rowsOf cs)) = true ∨
    pairFound (iterSat M (rowsOf cs)) ≠ none := by
  intro M cs hunsat hcover hdec
  obtain hc | hp := exitCases M (rowsOf cs) hdec
  · exact absurd (saturatedModelRead M cs hcover)
      (fun ⟨b, hb⟩ => hunsat b hb)
  · exact Or.inr hp

end SFT.EchoContributions.SatEngineComplete
