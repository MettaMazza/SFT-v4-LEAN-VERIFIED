import SFT.Applications.FoldProse.CodecSoundness

/-!
# FoldProse Layer 12c: Universal Zero-Axiom Static Type & Exhaustiveness Soundness

Proves **universally** with **zero axioms** (`0 propext`, `0 Classical.choice`,
`0 Quot.sound`, `0 Lean.ofReduceBool`) that for EVERY FoldProse program `p` accepted by
`Checker.checkProgram p = .ok p'`, EVERY call/loop fuel bound `fuel : Nat`, and EVERY
`IOState` `io`:

1. **Progress & Preservation (`checkProgram_sound`)**:
   `Semantics.evalProgram p' fuel io` NEVER fails with any type error, unbound variable,
   undeclared `Set` target, unknown function, argument arity mismatch, missing record field,
   non-exhaustive `Check` match, or missing `Give back` return path.
   - If it succeeds with `.ok outcome`, then `outcome.value` has the statically declared
     return type of `main` (`HasType p'.records p'.choices outcome.value mainSig.retType`).
   - If it terminates with `.error err`, then `err` is strictly an explicit SFT domain
     guard error (e.g. `countSubGuarded` underflow, `mirror` of `1/1`, `take` underflow,
     `charFromCountGuarded` surrogate/range guard, empty-list head/tail, index bounds) or
     fuel exhaustion (`IsSFTDomainOrFuelError err`).

2. **End-to-End Compiled & Serialized Type Soundness (`checked_compiled_vm_sound`)**:
   Combining `checkProgram_sound` with `Soundness.compileProgram_sound` and
   `CodecSoundness.decodeProgram_encodeProgram_universal`, executing the serialized
   prefix-free `.sftbc` bytecode on `SFT-VM` inherits the exact same universal type
   and exhaustiveness soundness.
-/

namespace SFT.Applications.FoldProse.CheckerSoundness

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Foundation.FoldDynamics
open SFT.Foundation.FoldFibres
open SFT.Foundation.HalfOneDerivation
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler
open SFT.Applications.FoldProse.Soundness
open SFT.Applications.FoldProse.CodecSoundness

/-! ### 1. Zero-Axiom Constructive Equality & List Helpers -/

private theorem ite_true_eq {α : Sort u} (a b : α) : (if (true = true) then a else b) = a := rfl
private theorem ite_false_eq {α : Sort u} (a b : α) : (if (false = true) then a else b) = b := rfl

private theorem bool_cases {P : Prop} (b : Bool) (ht : b = true → P) (hf : b = false → P) : P := by
  cases b with
  | true => exact ht rfl
  | false => exact hf rfl

private theorem listDrop_append_exact {α : Type} (xs ys : List α) :
    (xs ++ ys).drop xs.length = ys := by
  induction xs with
  | nil => rfl
  | cons _ rest ih => exact ih

private theorem lenAppend {α : Type} (a b : List α) : (a ++ b).length = a.length + b.length := by
  induction a with
  | nil => change b.length = 0 + b.length; rw [Nat.zero_add]
  | cons _ rest ih =>
    change (rest ++ b).length + 1 = (rest.length + 1) + b.length
    rw [ih, Nat.add_right_comm]

private theorem nat_add_sub_cancel_right (a b : Nat) : a + b - b = a := by
  induction b with
  | zero => rw [Nat.add_zero]; rfl
  | succ k ih => rw [Nat.add_succ, Nat.succ_sub_succ]; exact ih

private theorem nat_sub_self (n : Nat) : n - n = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [Nat.succ_sub_succ]; exact ih

private theorem byteArrayEqLoop_eq (a b : ByteArray) (len rem idx : Nat)
    (hsz : a.size = b.size) (hrem : a.size - idx ≤ rem)
    (h : byteArrayEqLoop a b len rem idx = true) :
    ∀ (k : Nat) (hka : k < a.size) (hkb : k < b.size), idx ≤ k → a.get k hka = b.get k hkb := by
  induction rem generalizing idx with
  | zero =>
    intro k hka hkb hle
    have hge : a.size ≤ idx := by
      cases Nat.lt_or_ge idx a.size with
      | inl hlt =>
        have hpos : 0 < a.size - idx := by
          have : ∀ x y, y < x → 0 < x - y := by
            intro x y
            induction y generalizing x with
            | zero => intro hx; exact hx
            | succ m ihm =>
              cases x with
              | zero => intro hx; exact False.elim (Nat.not_lt_zero _ hx)
              | succ n => intro hx; rw [Nat.succ_sub_succ]; exact ihm n (Nat.lt_of_succ_lt_succ hx)
          exact this a.size idx hlt
        exact False.elim (Nat.not_lt_zero 0 (Nat.lt_of_lt_of_le hpos hrem))
      | inr hg => exact hg
    exact False.elim (Nat.lt_irrefl k (Nat.lt_of_lt_of_le hka (Nat.le_trans hge hle)))
  | succ r ih =>
    intro k hka hkb hle
    have hidxLt : idx < a.size := Nat.lt_of_le_of_lt hle hka
    have hidxLtB : idx < b.size := by rw [← hsz]; exact hidxLt
    unfold byteArrayEqLoop at h
    rw [dite_eq_left hidxLt, dite_eq_left hidxLtB] at h
    cases heqb : ((a.get idx hidxLt).toNat == (b.get idx hidxLtB).toNat) with
    | false => rw [heqb] at h; cases h
    | true =>
      rw [heqb] at h
      cases Nat.lt_or_ge idx k with
      | inl hlt =>
        have hrem2 : a.size - (idx + 1) ≤ r := by
          have hstep : a.size - idx = (a.size - (idx + 1)) + 1 := by
            have : ∀ x y, y < x → x - y = (x - (y + 1)) + 1 := by
              intro x y
              induction y generalizing x with
              | zero => cases x with | zero => intro hx; exact False.elim (Nat.not_lt_zero _ hx) | succ _ => intro _; rfl
              | succ m ihm =>
                cases x with
                | zero => intro hx; exact False.elim (Nat.not_lt_zero _ hx)
                | succ n => intro hx; rw [Nat.succ_sub_succ, Nat.succ_sub_succ]; exact ihm n (Nat.lt_of_succ_lt_succ hx)
            exact this a.size idx hidxLt
          rw [hstep] at hrem
          exact Nat.le_of_succ_le_succ hrem
        exact ih (idx + 1) hrem2 h k hka hkb hlt
      | inr hge =>
        have keq : k = idx := Nat.le_antisymm hge hle
        cases keq
        have hnat : (a.get idx hka).toNat = (b.get idx hkb).toNat := of_decide_eq_true heqb
        cases ha : a.get idx hka with
        | ofBitVec bva =>
          cases bva with
          | ofFin fa =>
            cases fa with
            | mk na hna =>
              cases hb : b.get idx hkb with
              | ofBitVec bvb =>
                cases bvb with
                | ofFin fb =>
                  cases fb with
                  | mk nb hnb =>
                    rw [ha, hb] at hnat
                    change na = nb at hnat
                    cases hnat
                    rfl

private theorem list_eq_of_get {α : Type} (xs ys : List α)
    (hlen : xs.length = ys.length)
    (hget : ∀ (i : Nat) (hx : i < xs.length) (hy : i < ys.length), xs.get ⟨i, hx⟩ = ys.get ⟨i, hy⟩) :
    xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons _ _ => cases hlen
  | cons x xr ih =>
    cases ys with
    | nil => cases hlen
    | cons y yr =>
      have hxy : x = y := hget 0 (Nat.zero_lt_succ _) (Nat.zero_lt_succ _)
      have hrest : xr = yr := ih yr (Nat.succ.inj hlen) fun i hx hy =>
        hget (i + 1) (Nat.succ_lt_succ hx) (Nat.succ_lt_succ hy)
      rw [hxy, hrest]

theorem strEq_eq {a b : String} (h : strEq a b = true) : a = b := by
  unfold strEq at h
  dsimp only at h
  cases hsz : (a.toByteArray.size == b.toByteArray.size) with
  | false => rw [hsz] at h; cases h
  | true =>
    rw [hsz] at h
    have hszEq : a.toByteArray.size = b.toByteArray.size := of_decide_eq_true hsz
    have hbytes := byteArrayEqLoop_eq a.toByteArray b.toByteArray a.toByteArray.size a.toByteArray.size 0 hszEq (Nat.le_refl _) h
    have hlist : a.toByteArray.data.toList = b.toByteArray.data.toList :=
      list_eq_of_get _ _ hszEq fun i hia hib => hbytes i hia hib (Nat.zero_le i)
    have hba : a.toByteArray = b.toByteArray := by
      cases ha : a.toByteArray with
      | mk arrA =>
        cases arrA with
        | mk lsA =>
          cases hb : b.toByteArray with
          | mk arrB =>
            cases arrB with
            | mk lsB =>
              rw [ha, hb] at hlist
              change lsA = lsB at hlist
              cases hlist
              rfl
    cases a
    cases b
    cases hba
    rfl

theorem ftypeBeq_eq {a b : FType} (h : ftypeBeq a b = true) : a = b := by
  induction a generalizing b with
  | tCount => cases b <;> first | rfl | cases h
  | tPart => cases b <;> first | rfl | cases h
  | tRatio => cases b <;> first | rfl | cases h
  | tScalar => cases b <;> first | rfl | cases h
  | tBool => cases b <;> first | rfl | cases h
  | tText => cases b <;> first | rfl | cases h
  | tList inner ih =>
    cases b with
    | tList inner' => exact congrArg FType.tList (ih h)
    | _ => cases h
  | tRecord r =>
    cases b with
    | tRecord r' => exact congrArg FType.tRecord (strEq_eq h)
    | _ => cases h
  | tChoice c =>
    cases b with
    | tChoice c' => exact congrArg FType.tChoice (strEq_eq h)
    | _ => cases h

theorem expectTy_ok_eq {ctx : String} {expected actual : FType}
    (h : expectTy ctx expected actual = .ok ()) : expected = actual := by
  unfold expectTy at h
  cases hb : ftypeBeq expected actual with
  | true => exact ftypeBeq_eq hb
  | false => rw [hb] at h; cases h

/-! ### 2. SFT Domain & Fuel Error Predicate (Zero Type/Scope/Exhaustiveness Errors) -/

/-- The exact class of runtime errors permitted in a statically verified FoldProse program:
    explicit SFT mathematical domain guards and explicit fuel bounds.
    Every type error, unbound variable, unknown function, arity mismatch, missing field,
    non-exhaustive `Check`, and missing `Give back` is strictly excluded. -/
def IsSFTDomainOrFuelError (err : String) : Prop :=
  (∃ p : Part, complement p = .error err) ∨
  (∃ c : Count, charFromCountGuarded c = .error err) ∨
  (∃ xs : List SFTVal, listHead xs = .error err) ∨
  (∃ xs : List SFTVal, listTail xs = .error err) ∨
  (∃ a b : Count, countSubGuarded a b = .error err) ∨
  (∃ a b : Count, countQuoGuarded a b = .error err) ∨
  (∃ a b : Part, takePart a b = .error err) ∨
  (∃ n d : Count, partFromCounts n d = .error err) ∨
  (∃ s : String, ∃ pos : Count, textCharCodeOneBased s pos = .error err) ∨
  (err = "list index out of bounds") ∨
  (err = "list_set index out of bounds") ∨
  (∃ s : String, ∃ st ln : Count, textSliceOneBased s st ln = .error err) ∨
  (err = "call fuel exhausted") ∨
  (err = "while loop fuel exhausted")

/-! ### 3. Constructive Value Typing Relation (`HasType`) -/

mutual
  def HasType (recs : List RecordDef) (choices : List ChoiceDef) : SFTVal → FType → Prop
    | .vCount _, ty => ty = .tCount
    | .vPart _, ty => ty = .tPart
    | .vRatio _, ty => ty = .tRatio
    | .vScalar _, ty => ty = .tScalar
    | .vBool _, ty => ty = .tBool
    | .vText _, ty => ty = .tText
    | .vList xs, ty => ∃ inner, ty = .tList inner ∧ AllHasType recs choices xs inner
    | .vRecord rname fvals, ty =>
        ty = .tRecord rname ∧
        ∃ rdef, lookupRecord recs rname = some rdef ∧ FieldsHasType recs choices fvals rdef.fields
    | .vChoice cname vname args, ty =>
        ty = .tChoice cname ∧
        ∃ cdef vdef, lookupChoice choices cname = some cdef ∧
          lookupVariant cdef.variants vname = some vdef ∧
          ArgsHasType recs choices args vdef.payload

  def AllHasType (recs : List RecordDef) (choices : List ChoiceDef) : List SFTVal → FType → Prop
    | [], _ => True
    | v :: vs, ty => HasType recs choices v ty ∧ AllHasType recs choices vs ty

  def FieldsHasType (recs : List RecordDef) (choices : List ChoiceDef) :
      List (String × SFTVal) → List (String × FType) → Prop
    | [], [] => True
    | [], _ :: _ => False
    | _ :: _, [] => False
    | (k1, v) :: vrest, (k2, ft) :: frest =>
        k1 = k2 ∧ HasType recs choices v ft ∧ FieldsHasType recs choices vrest frest

  def ArgsHasType (recs : List RecordDef) (choices : List ChoiceDef) :
      List SFTVal → List (String × FType) → Prop
    | [], [] => True
    | [], _ :: _ => False
    | _ :: _, [] => False
    | v :: vrest, (_, pt) :: prest =>
        HasType recs choices v pt ∧ ArgsHasType recs choices vrest prest
end

/-! ### 4. Canonical Forms Lemmas -/

private theorem hasType_tCount {recs choices v} (h : HasType recs choices v .tCount) :
    ∃ c, v = .vCount c := by
  cases v with
  | vCount c => exact ⟨c, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tPart {recs choices v} (h : HasType recs choices v .tPart) :
    ∃ p, v = .vPart p := by
  cases v with
  | vPart p => exact ⟨p, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tRatio {recs choices v} (h : HasType recs choices v .tRatio) :
    ∃ r, v = .vRatio r := by
  cases v with
  | vRatio r => exact ⟨r, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tScalar {recs choices v} (h : HasType recs choices v .tScalar) :
    ∃ s, v = .vScalar s := by
  cases v with
  | vScalar s => exact ⟨s, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tBool {recs choices v} (h : HasType recs choices v .tBool) :
    ∃ b, v = .vBool b := by
  cases v with
  | vBool b => exact ⟨b, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tText {recs choices v} (h : HasType recs choices v .tText) :
    ∃ s, v = .vText s := by
  cases v with
  | vText s => exact ⟨s, rfl⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tList {recs choices v inner} (h : HasType recs choices v (.tList inner)) :
    ∃ xs, v = .vList xs ∧ AllHasType recs choices xs inner := by
  cases v with
  | vList xs =>
    obtain ⟨inner', hEq, hall⟩ := h
    cases FType.tList.inj hEq
    exact ⟨xs, rfl, hall⟩
  | vRecord _ _ => cases h.1
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tRecord {recs choices v rname} (h : HasType recs choices v (.tRecord rname)) :
    ∃ fvals rdef, v = .vRecord rname fvals ∧ lookupRecord recs rname = some rdef ∧
      FieldsHasType recs choices fvals rdef.fields := by
  cases v with
  | vRecord rn fvals =>
    have hEq := FType.tRecord.inj h.1
    cases hEq
    obtain ⟨rdef, hlu, hft⟩ := h.2
    exact ⟨fvals, rdef, rfl, hlu, hft⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vChoice _ _ _ => cases h.1
  | _ => cases h

private theorem hasType_tChoice {recs choices v cname} (h : HasType recs choices v (.tChoice cname)) :
    ∃ vname args cdef vdef, v = .vChoice cname vname args ∧
      lookupChoice choices cname = some cdef ∧
      lookupVariant cdef.variants vname = some vdef ∧
      ArgsHasType recs choices args vdef.payload := by
  cases v with
  | vChoice cn vn args =>
    have hEq := FType.tChoice.inj h.1
    cases hEq
    obtain ⟨cdef, vdef, hlc, hlv, hargs⟩ := h.2
    exact ⟨vn, args, cdef, vdef, rfl, hlc, hlv, hargs⟩
  | vList _ => obtain ⟨_, hEq, _⟩ := h; cases hEq
  | vRecord _ _ => cases h.1
  | _ => cases h

/-! ### 5. List & Field Operation Typing Lemmas -/

private theorem allHasType_append {recs choices xs ys ty}
    (hx : AllHasType recs choices xs ty) (hy : AllHasType recs choices ys ty) :
    AllHasType recs choices (xs ++ ys) ty := by
  induction xs with
  | nil => exact hy
  | cons _ _ ih => exact ⟨hx.1, ih hx.2⟩

private theorem allHasType_reverseAux {recs choices xs acc ty}
    (hx : AllHasType recs choices xs ty) (ha : AllHasType recs choices acc ty) :
    AllHasType recs choices (List.reverseAux xs acc) ty := by
  induction xs generalizing acc with
  | nil => exact ha
  | cons _ _ ih => exact ih hx.2 ⟨hx.1, ha⟩

private theorem allHasType_listReverse {recs choices xs ty}
    (hx : AllHasType recs choices xs ty) :
    AllHasType recs choices (listReverse xs) ty :=
  allHasType_reverseAux hx trivial

private theorem allHasType_listPush {recs choices xs x ty}
    (hxs : AllHasType recs choices xs ty) (hx : HasType recs choices x ty) :
    AllHasType recs choices (listPush xs x) ty := by
  induction xs with
  | nil => exact ⟨hx, trivial⟩
  | cons _ _ ih => exact ⟨hxs.1, ih hxs.2⟩

private theorem allHasType_listGetOneBased {recs choices xs n v ty}
    (hxs : AllHasType recs choices xs ty) (hget : listGetOneBased xs n = some v) :
    HasType recs choices v ty := by
  induction xs generalizing n with
  | nil => cases n <;> cases hget
  | cons x rest ih =>
    cases n with
    | zero => cases hget
    | succ m =>
      cases m with
      | zero => cases hget; exact hxs.1
      | succ k => exact ih hxs.2 hget

private theorem allHasType_listSetOneBased {recs choices xs n v xs' ty}
    (hxs : AllHasType recs choices xs ty) (hv : HasType recs choices v ty)
    (hset : listSetOneBased xs n v = some xs') :
    AllHasType recs choices xs' ty := by
  induction xs generalizing n xs' with
  | nil => cases n <;> cases hset
  | cons x rest ih =>
    cases n with
    | zero => cases hset
    | succ m =>
      cases m with
      | zero =>
        cases hset
        exact ⟨hv, hxs.2⟩
      | succ k =>
        unfold listSetOneBased at hset
        cases hrec : listSetOneBased rest (k + 1) v with
        | none => rw [hrec] at hset; cases hset
        | some rest' =>
          rw [hrec] at hset
          cases hset
          exact ⟨hxs.1, ih hxs.2 hrec⟩

private theorem extractTextVals_ok_of_allText {recs choices xs}
    (h : AllHasType recs choices xs .tText) :
    ∃ ss, extractTextVals xs = .ok ss := by
  induction xs with
  | nil => exact ⟨[], rfl⟩
  | cons v rest ih =>
    obtain ⟨s, rfl⟩ := hasType_tText h.1
    obtain ⟨ss, hss⟩ := ih h.2
    refine ⟨s :: ss, ?_⟩
    change (match extractTextVals rest with | Except.error e => Except.error e | Except.ok r => Except.ok (s :: r)) = Except.ok (s :: ss)
    rw [hss]

private theorem fieldsHasType_lookup {recs choices fvals ftypes fname fty}
    (hft : FieldsHasType recs choices fvals ftypes)
    (hlu : lookupFieldType ftypes fname = some fty) :
    ∃ v, lookupField fvals fname = some v ∧ HasType recs choices v fty := by
  induction fvals generalizing ftypes with
  | nil =>
    cases ftypes with
    | nil => cases hlu
    | cons _ _ => exact False.elim hft
  | cons kv vrest ih =>
    cases ftypes with
    | nil => exact False.elim hft
    | cons kf frest =>
      obtain ⟨hkEq, hvt, hrest⟩ := hft
      unfold lookupFieldType at hlu
      apply bool_cases (strEq kf.1 fname)
      · intro hcmp
        rw [hcmp] at hlu
        cases hlu
        refine ⟨kv.2, ?_, hvt⟩
        unfold lookupField
        rw [hkEq, hcmp]
        rfl
      · intro hcmp
        rw [hcmp] at hlu
        obtain ⟨v, hv, hty⟩ := ih hrest hlu
        refine ⟨v, ?_, hty⟩
        unfold lookupField
        rw [hkEq, hcmp]
        exact hv

/-! ### 6. Unary & Binary Primitive Soundness -/

private theorem evalUnOp_sound {recs choices op argTy resTy v}
    (hchk : checkUnOp op argTy = .ok resTy) (hv : HasType recs choices v argTy) :
    (∃ w, evalUnOp op v = .ok w ∧ HasType recs choices w resTy) ∨
    (∃ err, evalUnOp op v = .error err ∧ IsSFTDomainOrFuelError err) := by
  cases op with
  | uNot =>
    unfold checkUnOp at hchk
    cases hx : expectTy "not" .tBool argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨b, rfl⟩ := hasType_tBool hv
      exact Or.inl ⟨.vBool (!b), rfl, rfl⟩
  | uFold =>
    unfold checkUnOp at hchk
    cases hx : expectTy "fold" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vPart (foldPart p), rfl, rfl⟩
  | uLowerPreimage =>
    unfold checkUnOp at hchk
    cases hx : expectTy "lower_preimage" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vPart (preimages p).1, rfl, rfl⟩
  | uUpperPreimage =>
    unfold checkUnOp at hchk
    cases hx : expectTy "upper_preimage" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vPart (preimages p).2, rfl, rfl⟩
  | uMirror =>
    unfold checkUnOp at hchk
    cases hx : expectTy "mirror" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      cases hc : complement p with
      | error e =>
        exact Or.inr ⟨e, by unfold evalUnOp; dsimp only; rw [hc], Or.inl ⟨p, hc⟩⟩
      | ok q =>
        exact Or.inl ⟨.vPart q, by unfold evalUnOp; dsimp only; rw [hc], rfl⟩
  | uIsProper =>
    unfold checkUnOp at hchk
    cases hx : expectTy "is_proper" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vBool (partIsProper p), rfl, rfl⟩
  | uPartNum =>
    unfold checkUnOp at hchk
    cases hx : expectTy "part_num" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vCount (partNumCount p), rfl, rfl⟩
  | uPartDen =>
    unfold checkUnOp at hchk
    cases hx : expectTy "part_den" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vCount (partDenCount p), rfl, rfl⟩
  | uPartToRatio =>
    unfold checkUnOp at hchk
    cases hx : expectTy "part_to_ratio" .tPart argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨p, rfl⟩ := hasType_tPart hv
      exact Or.inl ⟨.vRatio (partToRatio p), rfl, rfl⟩
  | uRatioNum =>
    unfold checkUnOp at hchk
    cases hx : expectTy "ratio_num" .tRatio argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨r, rfl⟩ := hasType_tRatio hv
      exact Or.inl ⟨.vCount (ratioNumCount r), rfl, rfl⟩
  | uRatioDen =>
    unfold checkUnOp at hchk
    cases hx : expectTy "ratio_den" .tRatio argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨r, rfl⟩ := hasType_tRatio hv
      exact Or.inl ⟨.vCount (ratioDenCount r), rfl, rfl⟩
  | uReciprocal =>
    unfold checkUnOp at hchk
    cases hx : expectTy "reciprocal" .tRatio argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨r, rfl⟩ := hasType_tRatio hv
      exact Or.inl ⟨.vRatio (ratioReciprocal r), rfl, rfl⟩
  | uForward =>
    unfold checkUnOp at hchk
    cases hx : expectTy "forward" .tRatio argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨r, rfl⟩ := hasType_tRatio hv
      exact Or.inl ⟨.vScalar (.positive .forward r), rfl, rfl⟩
  | uCounter =>
    unfold checkUnOp at hchk
    cases hx : expectTy "counter" .tRatio argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨r, rfl⟩ := hasType_tRatio hv
      exact Or.inl ⟨.vScalar (.positive .counter r), rfl, rfl⟩
  | uNegate =>
    unfold checkUnOp at hchk
    cases hx : expectTy "negate" .tScalar argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨s, rfl⟩ := hasType_tScalar hv
      exact Or.inl ⟨.vScalar (SFT.Mathematics.FoldScalar.reverse s), rfl, rfl⟩
  | uIsEmptyOne =>
    unfold checkUnOp at hchk
    cases hx : expectTy "is_empty_one" .tScalar argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨s, rfl⟩ := hasType_tScalar hv
      exact Or.inl ⟨.vBool (scalarIsEmptyOne s), rfl, rfl⟩
  | uShow =>
    cases hchk
    exact Or.inl ⟨.vText (showVal v), rfl, rfl⟩
  | uTextEmpty =>
    unfold checkUnOp at hchk
    cases hx : expectTy "text_empty" .tText argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨s, rfl⟩ := hasType_tText hv
      exact Or.inl ⟨.vBool (decide (s.toByteArray.size = 0)), rfl, rfl⟩
  | uListEmpty =>
    cases argTy with
    | tList inner =>
      cases hchk
      obtain ⟨xs, rfl, _⟩ := hasType_tList hv
      cases xs with
      | nil => exact Or.inl ⟨.vBool true, rfl, rfl⟩
      | cons _ _ => exact Or.inl ⟨.vBool false, rfl, rfl⟩
    | _ => cases hchk
  | uCharFromCode =>
    unfold checkUnOp at hchk
    cases hx : expectTy "char_from_code" .tCount argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨c, rfl⟩ := hasType_tCount hv
      cases hg : charFromCountGuarded c with
      | error e =>
        exact Or.inr ⟨e, by unfold evalUnOp; dsimp only; rw [hg], Or.inr (Or.inl ⟨c, hg⟩)⟩
      | ok s =>
        exact Or.inl ⟨.vText s, by unfold evalUnOp; dsimp only; rw [hg], rfl⟩
  | uListHead =>
    cases argTy with
    | tList inner =>
      cases hchk
      obtain ⟨xs, rfl, hall⟩ := hasType_tList hv
      cases xs with
      | nil =>
        exact Or.inr ⟨_, rfl, Or.inr (Or.inr (Or.inl ⟨[], rfl⟩))⟩
      | cons x _ =>
        exact Or.inl ⟨x, rfl, hall.1⟩
    | _ => cases hchk
  | uListTail =>
    cases argTy with
    | tList inner =>
      cases hchk
      obtain ⟨xs, rfl, hall⟩ := hasType_tList hv
      cases xs with
      | nil =>
        exact Or.inr ⟨_, rfl, Or.inr (Or.inr (Or.inr (Or.inl ⟨[], rfl⟩)))⟩
      | cons _ rest =>
        exact Or.inl ⟨.vList rest, rfl, ⟨inner, rfl, hall.2⟩⟩
    | _ => cases hchk
  | uListReverse =>
    cases argTy with
    | tList inner =>
      cases hchk
      obtain ⟨xs, rfl, hall⟩ := hasType_tList hv
      exact Or.inl ⟨.vList (listReverse xs), rfl, ⟨inner, rfl, allHasType_listReverse hall⟩⟩
    | _ => cases hchk
  | uTextJoin =>
    unfold checkUnOp at hchk
    cases hx : expectTy "text_join" (.tList .tText) argTy with
    | error e => rw [hx] at hchk; cases hchk
    | ok u =>
      rw [hx] at hchk; cases hchk
      cases expectTy_ok_eq hx
      obtain ⟨xs, rfl, hall⟩ := hasType_tList hv
      obtain ⟨ss, hss⟩ := extractTextVals_ok_of_allText hall
      exact Or.inl ⟨.vText (textJoinList ss), by unfold evalUnOp; dsimp only; rw [hss], rfl⟩

private theorem evalBinOp_sound {recs choices op lt rt resTy lv rv}
    (hchk : checkBinOp op lt rt = .ok resTy)
    (hl : HasType recs choices lv lt) (hr : HasType recs choices rv rt) :
    (∃ w, evalBinOp op lv rv = .ok w ∧ HasType recs choices w resTy) ∨
    (∃ err, evalBinOp op lv rv = .error err ∧ IsSFTDomainOrFuelError err) := by
  cases op with
  | bAdd =>
    cases lt with
    | tCount =>
      unfold checkBinOp at hchk
      cases hx : expectTy "plus" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vCount (countAdd a b), rfl, rfl⟩
    | tRatio =>
      unfold checkBinOp at hchk
      cases hx : expectTy "plus" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vRatio (ratioAdd a b), rfl, rfl⟩
    | tScalar =>
      unfold checkBinOp at hchk
      cases hx : expectTy "plus" .tScalar rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tScalar hl; obtain ⟨b, rfl⟩ := hasType_tScalar hr
        exact Or.inl ⟨.vScalar (SFT.Mathematics.FoldScalar.add a b), rfl, rfl⟩
    | _ => cases hchk
  | bSub =>
    cases lt with
    | tCount =>
      unfold checkBinOp at hchk
      cases hx : expectTy "minus" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        cases hs : countSubGuarded a b with
        | error e =>
          exact Or.inr ⟨e, by unfold evalBinOp; dsimp only; rw [hs], Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨a, b, hs⟩))))⟩
        | ok c =>
          exact Or.inl ⟨.vCount c, by unfold evalBinOp; dsimp only; rw [hs], rfl⟩
    | tScalar =>
      unfold checkBinOp at hchk
      cases hx : expectTy "minus" .tScalar rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tScalar hl; obtain ⟨b, rfl⟩ := hasType_tScalar hr
        exact Or.inl ⟨.vScalar (SFT.Mathematics.FoldScalar.subtract a b), rfl, rfl⟩
    | _ => cases hchk
  | bMul =>
    cases lt with
    | tCount =>
      unfold checkBinOp at hchk
      cases hx : expectTy "times" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vCount (countMul a b), rfl, rfl⟩
    | tRatio =>
      unfold checkBinOp at hchk
      cases hx : expectTy "times" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok u =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vRatio (ratioMul a b), rfl, rfl⟩
    | _ => cases hchk
  | bDiv =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "divided_by" .tRatio lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "divided_by" .tRatio rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vRatio (ratioDiv a b), rfl, rfl⟩
  | bQuo =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "quotient_by" .tCount lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "quotient_by" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        cases hq : countQuoGuarded a b with
        | error e =>
          exact Or.inr ⟨e, by unfold evalBinOp evalCountPair; dsimp only; rw [hq],
            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨a, b, hq⟩)))))⟩
        | ok q =>
          exact Or.inl ⟨.vCount q, by unfold evalBinOp evalCountPair; dsimp only; rw [hq], rfl⟩
  | bHeldRem =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "held_remainder_by" .tCount lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "held_remainder_by" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vCount (countHeldRem a b), rfl, rfl⟩
  | bIsMultiple =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "is_multiple_of" .tCount lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "is_multiple_of" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (countIsMultiple a b), rfl, rfl⟩
  | bTake =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "take" .tPart lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "take" .tPart rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tPart hl; obtain ⟨b, rfl⟩ := hasType_tPart hr
        cases ht : takePart a b with
        | error e =>
          exact Or.inr ⟨e, by unfold evalBinOp; dsimp only; rw [ht],
            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨a, b, ht⟩))))))⟩
        | ok q =>
          exact Or.inl ⟨.vPart q, by unfold evalBinOp; dsimp only; rw [ht], rfl⟩
  | bMakePart =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "make_part" .tCount lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "make_part" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨n, rfl⟩ := hasType_tCount hl; obtain ⟨d, rfl⟩ := hasType_tCount hr
        cases hp : partFromCounts n d with
        | error e =>
          exact Or.inr ⟨e, by unfold evalBinOp evalCountPair; dsimp only; rw [hp],
            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨n, d, hp⟩)))))))⟩
        | ok p =>
          exact Or.inl ⟨.vPart p, by unfold evalBinOp evalCountPair; dsimp only; rw [hp], rfl⟩
  | bMakeRatio =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "make_ratio" .tCount lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "make_ratio" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨n, rfl⟩ := hasType_tCount hl; obtain ⟨d, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vRatio (ratioFromCounts n d), rfl, rfl⟩
  | bEq =>
    unfold checkBinOp at hchk
    cases hx : expectTy "equals" lt rt with
    | error e => rw [hx] at hchk; cases hchk
    | ok _ => rw [hx] at hchk; cases hchk; exact Or.inl ⟨.vBool (valBeq lv rv), rfl, rfl⟩
  | bNeq =>
    unfold checkBinOp at hchk
    cases hx : expectTy "differs_from" lt rt with
    | error e => rw [hx] at hchk; cases hchk
    | ok _ => rw [hx] at hchk; cases hchk; exact Or.inl ⟨.vBool (!(valBeq lv rv)), rfl, rfl⟩
  | bLt =>
    unfold checkBinOp checkOrderCmp at hchk
    cases lt with
    | tCount =>
      cases hx : expectTy "is_below" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (decide (a.val < b.val)), rfl, rfl⟩
    | tPart =>
      cases hx : expectTy "is_below" .tPart rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tPart hl; obtain ⟨b, rfl⟩ := hasType_tPart hr
        exact Or.inl ⟨.vBool (partLt a b), rfl, rfl⟩
    | tRatio =>
      cases hx : expectTy "is_below" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vBool (ratioLt a b), rfl, rfl⟩
    | _ => cases hchk
  | bGt =>
    unfold checkBinOp checkOrderCmp at hchk
    cases lt with
    | tCount =>
      cases hx : expectTy "is_above" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (decide (b.val < a.val)), rfl, rfl⟩
    | tPart =>
      cases hx : expectTy "is_above" .tPart rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tPart hl; obtain ⟨b, rfl⟩ := hasType_tPart hr
        exact Or.inl ⟨.vBool (partLt b a), rfl, rfl⟩
    | tRatio =>
      cases hx : expectTy "is_above" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vBool (ratioLt b a), rfl, rfl⟩
    | _ => cases hchk
  | bLe =>
    unfold checkBinOp checkOrderCmp at hchk
    cases lt with
    | tCount =>
      cases hx : expectTy "is_at_most" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (decide (a.val ≤ b.val)), rfl, rfl⟩
    | tPart =>
      cases hx : expectTy "is_at_most" .tPart rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tPart hl; obtain ⟨b, rfl⟩ := hasType_tPart hr
        exact Or.inl ⟨.vBool (partLe a b), rfl, rfl⟩
    | tRatio =>
      cases hx : expectTy "is_at_most" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vBool (ratioLe a b), rfl, rfl⟩
    | _ => cases hchk
  | bGe =>
    unfold checkBinOp checkOrderCmp at hchk
    cases lt with
    | tCount =>
      cases hx : expectTy "is_at_least" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tCount hl; obtain ⟨b, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (decide (b.val ≤ a.val)), rfl, rfl⟩
    | tPart =>
      cases hx : expectTy "is_at_least" .tPart rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tPart hl; obtain ⟨b, rfl⟩ := hasType_tPart hr
        exact Or.inl ⟨.vBool (partLe b a), rfl, rfl⟩
    | tRatio =>
      cases hx : expectTy "is_at_least" .tRatio rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨a, rfl⟩ := hasType_tRatio hl; obtain ⟨b, rfl⟩ := hasType_tRatio hr
        exact Or.inl ⟨.vBool (ratioLe b a), rfl, rfl⟩
    | _ => cases hchk
  | bAnd =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "and_also" .tBool lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "and_also" .tBool rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tBool hl; obtain ⟨b, rfl⟩ := hasType_tBool hr
        exact Or.inl ⟨.vBool (a && b), rfl, rfl⟩
  | bOr =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "or_else" .tBool lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "or_else" .tBool rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tBool hl; obtain ⟨b, rfl⟩ := hasType_tBool hr
        exact Or.inl ⟨.vBool (a || b), rfl, rfl⟩
  | bJoin =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "joined_with" .tText lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "joined_with" .tText rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨a, rfl⟩ := hasType_tText hl; obtain ⟨b, rfl⟩ := hasType_tText hr
        exact Or.inl ⟨.vText (strApp a b), rfl, rfl⟩
  | bTextHas =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "text_has" .tText lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "text_has" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨s, rfl⟩ := hasType_tText hl; obtain ⟨pos, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (textHasOneBased s pos), rfl, rfl⟩
  | bCharCode =>
    unfold checkBinOp at hchk
    cases hx1 : expectTy "char_code" .tText lt with
    | error e => rw [hx1] at hchk; cases hchk
    | ok _ =>
      rw [hx1] at hchk
      dsimp only at hchk
      cases hx2 : expectTy "char_code" .tCount rt with
      | error e => rw [hx2] at hchk; cases hchk
      | ok _ =>
        rw [hx2] at hchk; cases hchk
        cases expectTy_ok_eq hx1; cases expectTy_ok_eq hx2
        obtain ⟨s, rfl⟩ := hasType_tText hl; obtain ⟨pos, rfl⟩ := hasType_tCount hr
        cases hc : textCharCodeOneBased s pos with
        | error e =>
          exact Or.inr ⟨e, by unfold evalBinOp; dsimp only; rw [hc],
            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨s, pos, hc⟩))))))))⟩
        | ok c =>
          exact Or.inl ⟨.vCount c, by unfold evalBinOp; dsimp only; rw [hc], rfl⟩
  | bListHas =>
    cases lt with
    | tList inner =>
      unfold checkBinOp at hchk
      cases hx : expectTy "list_has" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨xs, rfl, _⟩ := hasType_tList hl; obtain ⟨pos, rfl⟩ := hasType_tCount hr
        exact Or.inl ⟨.vBool (listHasOneBased xs pos), rfl, rfl⟩
    | _ => cases hchk
  | bListGet =>
    cases lt with
    | tList inner =>
      unfold checkBinOp at hchk
      cases hx : expectTy "item" .tCount rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨xs, rfl, hall⟩ := hasType_tList hl; obtain ⟨pos, rfl⟩ := hasType_tCount hr
        cases hg : listGetOneBased xs pos.val with
        | none =>
          exact Or.inr ⟨"list index out of bounds", by unfold evalBinOp; dsimp only; rw [hg],
            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))))))⟩
        | some v =>
          exact Or.inl ⟨v, by unfold evalBinOp; dsimp only; rw [hg], allHasType_listGetOneBased hall hg⟩
    | _ => cases hchk
  | bListPush =>
    cases lt with
    | tList inner =>
      unfold checkBinOp at hchk
      dsimp only at hchk
      cases hx : expectTy "list_push" inner rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨xs, rfl, hall⟩ := hasType_tList hl
        exact Or.inl ⟨.vList (listPush xs rv), rfl, ⟨rt, rfl, allHasType_listPush hall hr⟩⟩
    | _ => cases hchk
  | bListPrepend =>
    cases lt with
    | tList inner =>
      unfold checkBinOp at hchk
      dsimp only at hchk
      cases hx : expectTy "list_prepend" inner rt with
      | error e => rw [hx] at hchk; cases hchk
      | ok _ =>
        rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
        obtain ⟨xs, rfl, hall⟩ := hasType_tList hl
        exact Or.inl ⟨.vList (listPrepend xs rv), rfl, ⟨rt, rfl, ⟨hr, hall⟩⟩⟩
    | _ => cases hchk

/-! ### 7. Environment Typing & Scope-Frame Invariants -/

/-- Runtime `venv` and static `tenv` have identical frame length and every statically
    typed variable maps in `venv` to a value of that exact type. -/
def EnvTyped (recs : List RecordDef) (choices : List ChoiceDef)
    (venv : Env) (tenv : List (String × FType)) : Prop :=
  venv.length = tenv.length ∧
  ∀ name ty, lookupVarType tenv name = some ty →
    ∃ v, envLookup venv name = some v ∧ HasType recs choices v ty

/-- Runtime `venv` has the exact same variable names (in arbitrary order for the base
    parameter frame, and exact head extensions for inner `Let`/`When` bindings) with
    no missing bindings and exact type preservation. We additionally track `EnvDom`
    so `envSet` always succeeds on any statically declared variable and preserves `EnvTyped`
    across `envTrim`. -/
def EnvDomEq (venv : Env) (tenv : List (String × FType)) : Prop :=
  ∀ name, (∃ v, envLookup venv name = some v) ↔ (∃ ty, lookupVarType tenv name = some ty)

/-- Strong runtime/static environment correspondence:
    1. Same length (so `envTrim` recovers the exact outer frame).
    2. Exact variable-set agreement (`EnvDomEq`).
    3. Every variable in `venv` at its first binding has the type declared in `tenv`
       (and every duplicate shadowed binding is absent because `Checker` forbids shadowing). -/
def EnvWellTyped (recs : List RecordDef) (choices : List ChoiceDef)
    (venv : Env) (tenv : List (String × FType)) : Prop :=
  venv.length = tenv.length ∧
  (∀ name ty, lookupVarType tenv name = some ty →
    ∃ v, envLookup venv name = some v ∧ HasType recs choices v ty) ∧
  (∀ name v, envLookup venv name = some v →
    ∃ ty, lookupVarType tenv name = some ty ∧ HasType recs choices v ty)

private theorem listAppendAssoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  induction a with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih

private theorem envLookup_append_left {a b : Env} {name : String} {v : SFTVal}
    (h : envLookup a name = some v) : envLookup (a ++ b) name = some v := by
  induction a with
  | nil => cases h
  | cons kv rest ih =>
    change (if strEq kv.1 name = true then some kv.2 else envLookup rest name) = some v at h
    change (if strEq kv.1 name = true then some kv.2 else envLookup (rest ++ b) name) = some v
    cases heq : strEq kv.1 name with
    | true => rw [heq] at h; exact h
    | false => rw [heq] at h; exact ih h

private theorem envLookup_append_none {a b : Env} {name : String}
    (h : envLookup a name = none) : envLookup (a ++ b) name = envLookup b name := by
  induction a with
  | nil => rfl
  | cons kv rest ih =>
    change (if strEq kv.1 name = true then some kv.2 else envLookup rest name) = none at h
    change (if strEq kv.1 name = true then some kv.2 else envLookup (rest ++ b) name) = envLookup b name
    cases heq : strEq kv.1 name with
    | true => rw [heq] at h; cases h
    | false => rw [heq] at h; exact ih h

private theorem envWellTyped_cons {recs choices venv tenv name v ty}
    (henv : EnvWellTyped recs choices venv tenv)
    (hv : HasType recs choices v ty) :
    EnvWellTyped recs choices ((name, v) :: venv) ((name, ty) :: tenv) := by
  refine ⟨congrArg Nat.succ henv.1, ?_, ?_⟩
  · intro x t hx
    unfold lookupVarType at hx
    apply bool_cases (strEq name x)
    · intro hc
      rw [hc] at hx; cases hx
      refine ⟨v, ?_, hv⟩
      unfold envLookup; rw [hc]; rfl
    · intro hc
      rw [hc] at hx
      obtain ⟨w, hw, hwt⟩ := henv.2.1 x t hx
      refine ⟨w, ?_, hwt⟩
      unfold envLookup; rw [hc]; exact hw
  · intro x w hx
    unfold envLookup at hx
    apply bool_cases (strEq name x)
    · intro hc
      rw [hc] at hx; cases hx
      refine ⟨ty, ?_, hv⟩
      unfold lookupVarType; rw [hc]; rfl
    · intro hc
      rw [hc] at hx
      obtain ⟨t, ht, hwt⟩ := henv.2.2 x w hx
      refine ⟨t, ?_, hwt⟩
      unfold lookupVarType; rw [hc]; exact ht

/-- `envSet` succeeds on any statically declared variable, preserves length and every
    suffix frame, and preserves `EnvWellTyped` when updating with a value of the declared type. -/
def TEnvExtends (inner outer : List (String × FType)) : Prop :=
  ∀ name ty, lookupVarType outer name = some ty → lookupVarType inner name = some ty

private theorem tEnvExtends_refl (tenv : List (String × FType)) : TEnvExtends tenv tenv :=
  fun _ _ h => h

private theorem tEnvExtends_trans {a b c : List (String × FType)}
    (hab : TEnvExtends a b) (hbc : TEnvExtends b c) : TEnvExtends a c :=
  fun n t h => hab n t (hbc n t h)

private theorem tEnvExtends_cons_fresh {tenv : List (String × FType)} {name : String} {ty : FType}
    (hfresh : lookupVarType tenv name = none) :
    TEnvExtends ((name, ty) :: tenv) tenv := by
  intro x t hx
  unfold lookupVarType
  cases hc : strEq name x with
  | true =>
    cases strEq_eq hc
    rw [hfresh] at hx
    cases hx
  | false => exact hx

/-- `envSet` succeeds on any statically declared variable, preserves both `added` and `outer`
    lengths, preserves `EnvWellTyped` on the full environment `added' ++ outer'`, AND preserves
    `EnvWellTyped` on the outer frame `outer'` with respect to `baseTenv`. -/
private theorem envSet_preserves_frame {recs choices added outer curTenv baseTenv name v ty}
    (hfull : EnvWellTyped recs choices (added ++ outer) curTenv)
    (houter : EnvWellTyped recs choices outer baseTenv)
    (hext : TEnvExtends curTenv baseTenv)
    (hlu : lookupVarType curTenv name = some ty)
    (hv : HasType recs choices v ty) :
    ∃ added' outer',
      envSet (added ++ outer) name v = .ok (added' ++ outer') ∧
      added'.length = added.length ∧
      outer'.length = outer.length ∧
      EnvWellTyped recs choices (added' ++ outer') curTenv ∧
      EnvWellTyped recs choices outer' baseTenv := by
  have hsingle : ∀ (e : Env),
      (∃ old, envLookup e name = some old) →
      ∃ e', envSet e name v = .ok e' ∧ e'.length = e.length ∧
        (∀ x, envLookup e' x = if strEq name x then some v else envLookup e x) := by
    intro e
    induction e with
    | nil => intro ⟨_, h⟩; cases h
    | cons kv rest ih =>
      intro hex
      apply bool_cases (strEq kv.1 name)
      · intro hc
        refine ⟨(kv.1, v) :: rest, by unfold envSet; rw [hc]; rfl, rfl, ?_⟩
        intro x
        unfold envLookup
        cases strEq_eq hc
        cases hcx : strEq kv.1 x <;> rfl
      · intro hc
        have hrest : ∃ old, envLookup rest name = some old := by
          obtain ⟨old, hold⟩ := hex
          unfold envLookup at hold
          rw [hc] at hold
          exact ⟨old, hold⟩
        obtain ⟨rest', hset, hlen, hlook⟩ := ih hrest
        refine ⟨(kv.1, kv.2) :: rest', by unfold envSet; rw [hc, ite_false_eq, hset], congrArg Nat.succ hlen, ?_⟩
        intro x
        unfold envLookup
        cases hkx : strEq kv.1 x with
        | true =>
          cases strEq_eq hkx
          have hne : strEq name kv.1 = false := by
            cases hrev : strEq name kv.1 with
            | false => rfl
            | true => cases strEq_eq hrev; rw [strEq_refl_val] at hc; cases hc
          rw [hne]; rfl
        | false => exact hlook x
  cases hadd : envLookup added name with
  | some oldA =>
    obtain ⟨added', hsetA, hlenA, hlookA⟩ := hsingle added ⟨oldA, hadd⟩
    have hsetFull : envSet (added ++ outer) name v = .ok (added' ++ outer) := by
      have happ : ∀ (a b a' : Env), envSet a name v = .ok a' → envSet (a ++ b) name v = .ok (a' ++ b) := by
        intro a b
        induction a with
        | nil => intro _ hs; cases hs
        | cons kv rest iha =>
          intro a' hs
          change (if strEq kv.1 name = true then Except.ok ((kv.1, v) :: rest) else match envSet rest name v with | .error e => Except.error e | .ok r' => .ok ((kv.1, kv.2) :: r')) = .ok a' at hs
          change (if strEq kv.1 name = true then Except.ok ((kv.1, v) :: (rest ++ b)) else match envSet (rest ++ b) name v with | .error e => Except.error e | .ok r' => .ok ((kv.1, kv.2) :: r')) = .ok (a' ++ b)
          cases hc : strEq kv.1 name with
          | true => rw [hc] at hs; cases hs; rfl
          | false =>
            rw [hc] at hs
            cases hr : envSet rest name v with
            | error _ => rw [hr] at hs; cases hs
            | ok r' => rw [hr] at hs; cases hs; rw [iha r' hr]; rfl
      exact happ added outer added' hsetA
    refine ⟨added', outer, hsetFull, hlenA, rfl, ?_, houter⟩
    refine ⟨by rw [lenAppend, hlenA, ← lenAppend]; exact hfull.1, ?_, ?_⟩
    · intro x t hxt
      cases hnx : strEq name x with
      | true =>
        cases strEq_eq hnx
        rw [hlu] at hxt; cases hxt
        have h1 : envLookup added' name = some v := by rw [hlookA name, strEq_refl_val]; rfl
        exact ⟨v, envLookup_append_left h1, hv⟩
      | false =>
        obtain ⟨w, hw, hwt⟩ := hfull.2.1 x t hxt
        refine ⟨w, ?_, hwt⟩
        cases hax : envLookup added x with
        | some wa =>
          rw [envLookup_append_left hax] at hw; cases hw
          have h1 : envLookup added' x = some w := by rw [hlookA x, hnx]; exact hax
          exact envLookup_append_left h1
        | none =>
          rw [envLookup_append_none hax] at hw
          have h1 : envLookup added' x = none := by rw [hlookA x, hnx]; exact hax
          rw [envLookup_append_none h1]; exact hw
    · intro x w hxw
      cases hnx : strEq name x with
      | true =>
        cases strEq_eq hnx
        have h1 : envLookup added' name = some v := by rw [hlookA name, strEq_refl_val]; rfl
        rw [envLookup_append_left h1] at hxw; cases hxw
        exact ⟨ty, hlu, hv⟩
      | false =>
        have hsame : envLookup (added' ++ outer) x = envLookup (added ++ outer) x := by
          cases hax : envLookup added x with
          | some wa =>
            have h1 : envLookup added' x = some wa := by rw [hlookA x, hnx]; exact hax
            rw [envLookup_append_left h1, envLookup_append_left hax]
          | none =>
            have h1 : envLookup added' x = none := by rw [hlookA x, hnx]; exact hax
            rw [envLookup_append_none h1, envLookup_append_none hax]
        rw [hsame] at hxw
        exact hfull.2.2 x w hxw
  | none =>
    obtain ⟨oldFull, holdFull, _⟩ := hfull.2.1 name ty hlu
    rw [envLookup_append_none hadd] at holdFull
    obtain ⟨tBase, htBase, _⟩ := houter.2.2 name oldFull holdFull
    have htyEq : tBase = ty := by
      have h1 := hext name tBase htBase
      rw [hlu] at h1
      cases h1
      rfl
    cases htyEq
    obtain ⟨outer', hsetO, hlenO, hlookO⟩ := hsingle outer ⟨oldFull, holdFull⟩
    have hsetFull : envSet (added ++ outer) name v = .ok (added ++ outer') := by
      have happNone : ∀ (a b b' : Env), envLookup a name = none → envSet b name v = .ok b' →
          envSet (a ++ b) name v = .ok (a ++ b') := by
        intro a b b'
        induction a with
        | nil => intro _ hs; exact hs
        | cons kv rest iha =>
          intro hna hs
          change (if strEq kv.1 name = true then some kv.2 else envLookup rest name) = none at hna
          change (if strEq kv.1 name = true then Except.ok ((kv.1, v) :: (rest ++ b)) else match envSet (rest ++ b) name v with | .error e => Except.error e | .ok r' => .ok ((kv.1, kv.2) :: r')) = .ok ((kv.1, kv.2) :: (rest ++ b'))
          cases hc : strEq kv.1 name with
          | true => rw [hc] at hna; cases hna
          | false => rw [hc] at hna; rw [iha hna hs]; rfl
      exact happNone added outer outer' hadd hsetO
    have houter' : EnvWellTyped recs choices outer' baseTenv := by
      refine ⟨hlenO.trans houter.1, ?_, ?_⟩
      · intro x t hxt
        cases hnx : strEq name x with
        | true =>
          cases strEq_eq hnx
          rw [htBase] at hxt; cases hxt
          refine ⟨v, ?_, hv⟩
          rw [hlookO name, strEq_refl_val]; rfl
        | false =>
          obtain ⟨w, hw, hwt⟩ := houter.2.1 x t hxt
          refine ⟨w, ?_, hwt⟩
          rw [hlookO x, hnx]; exact hw
      · intro x w hxw
        rw [hlookO x] at hxw
        cases hnx : strEq name x with
        | true =>
          cases strEq_eq hnx
          rw [strEq_refl_val] at hxw; cases hxw
          exact ⟨ty, htBase, hv⟩
        | false =>
          rw [hnx] at hxw
          exact houter.2.2 x w hxw
    refine ⟨added, outer', hsetFull, rfl, hlenO, ?_, houter'⟩
    refine ⟨by rw [lenAppend, hlenO, ← lenAppend]; exact hfull.1, ?_, ?_⟩
    · intro x t hxt
      cases hnx : strEq name x with
      | true =>
        cases strEq_eq hnx
        rw [hlu] at hxt; cases hxt
        have h1 : envLookup outer' name = some v := by rw [hlookO name, strEq_refl_val]; rfl
        exact ⟨v, by rw [envLookup_append_none hadd]; exact h1, hv⟩
      | false =>
        obtain ⟨w, hw, hwt⟩ := hfull.2.1 x t hxt
        refine ⟨w, ?_, hwt⟩
        cases hax : envLookup added x with
        | some wa =>
          rw [envLookup_append_left hax] at hw; cases hw
          exact envLookup_append_left hax
        | none =>
          rw [envLookup_append_none hax] at hw ⊢
          rw [hlookO x, hnx]; exact hw
    · intro x w hxw
      cases hnx : strEq name x with
      | true =>
        cases strEq_eq hnx
        rw [envLookup_append_none hadd, hlookO name, strEq_refl_val] at hxw
        cases hxw
        exact ⟨ty, hlu, hv⟩
      | false =>
        have hsame : envLookup (added ++ outer') x = envLookup (added ++ outer) x := by
          cases hax : envLookup added x with
          | some wa => rw [envLookup_append_left hax, envLookup_append_left hax]
          | none => rw [envLookup_append_none hax, envLookup_append_none hax, hlookO x, hnx]; rfl
        rw [hsame] at hxw
        exact hfull.2.2 x w hxw

/-! ### 8. Expression & Statement Type Soundness -/

def CallTyped (recs : List RecordDef) (choices : List ChoiceDef) (sigs : List FnSig) (callFn : CallFn) : Prop :=
  ∀ fname sig args io,
    lookupFnSig sigs fname = some sig →
    ArgsHasType recs choices args sig.params →
    (∃ v io', callFn fname args io = .ok (v, io') ∧ HasType recs choices v sig.retType) ∨
    (∃ err, callFn fname args io = .error err ∧ IsSFTDomainOrFuelError err)

def WhileTyped (ctx : CheckCtx) (whileFn : WhileFn) : Prop :=
  ∀ cond body added outer curTenv baseTenv io retFlag outTenv,
    checkExpr ctx curTenv cond = .ok .tBool →
    checkStmts ctx curTenv body = .ok (outTenv, retFlag) →
    EnvWellTyped ctx.records ctx.choices (added ++ outer) curTenv →
    EnvWellTyped ctx.records ctx.choices outer baseTenv →
    TEnvExtends curTenv baseTenv →
    (∃ added' outer' io', whileFn cond body (added ++ outer) io = .ok (.next (added' ++ outer') io') ∧
        outer'.length = outer.length ∧
        EnvWellTyped ctx.records ctx.choices (added' ++ outer') curTenv ∧
        EnvWellTyped ctx.records ctx.choices outer' baseTenv) ∨
    (∃ rv io', whileFn cond body (added ++ outer) io = .ok (.ret rv io') ∧
        HasType ctx.records ctx.choices rv ctx.retType) ∨
    (∃ err, whileFn cond body (added ++ outer) io = .error err ∧ IsSFTDomainOrFuelError err)

private theorem suffix_decomp {α : Type} {a1 b1 a2 b2 : List α} {n : Nat}
    (heq : a1 ++ b1 = a2 ++ b2) (hb1 : b1.length = n + b2.length) :
    ∃ addT, b1 = addT ++ b2 := by
  have hdrop : b1 = (a2 ++ b2).drop a1.length := by
    rw [← heq]
    exact (listDrop_append_exact a1 b1).symm
  have hle : a1.length ≤ a2.length := by
    have h0 : (a1 ++ b1).length = (a2 ++ b2).length := congrArg List.length heq
    rw [lenAppend, lenAppend, hb1] at h0
    have hsub := congrArg (fun m => m - b2.length) h0
    rw [← Nat.add_assoc, nat_add_sub_cancel_right, nat_add_sub_cancel_right] at hsub
    rw [← hsub]
    exact Nat.le_add_right a1.length n
  have hdropApp : ∀ (k : Nat) (xs ys : List α), k ≤ xs.length → (xs ++ ys).drop k = xs.drop k ++ ys := by
    intro k
    induction k with
    | zero => intro _ _ _; rfl
    | succ m ihm =>
      intro xs ys hle'
      cases xs with
      | nil => exact False.elim (Nat.not_succ_le_zero _ hle')
      | cons _ xr => exact ihm xr ys (Nat.le_of_succ_le_succ hle')
  exact ⟨a2.drop a1.length, hdrop.trans (hdropApp a1.length a2 b2 hle)⟩

mutual
  theorem checkExpr_sound (ctx : CheckCtx) (callFn : CallFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (venv : Env) (tenv : List (String × FType)) (io : IOState) (e : Expr) (ty : FType)
      (henv : EnvWellTyped ctx.records ctx.choices venv tenv)
      (hchk : checkExpr ctx tenv e = .ok ty) :
      (∃ v io', evalExprWith callFn venv io e = .ok (v, io') ∧ HasType ctx.records ctx.choices v ty) ∨
      (∃ err, evalExprWith callFn venv io e = .error err ∧ IsSFTDomainOrFuelError err) := by
    match e with
    | .eCount c => cases hchk; exact Or.inl ⟨.vCount c, io, rfl, rfl⟩
    | .ePart p => cases hchk; exact Or.inl ⟨.vPart p, io, rfl, rfl⟩
    | .eRatio r => cases hchk; exact Or.inl ⟨.vRatio r, io, rfl, rfl⟩
    | .eEmptyOne => cases hchk; exact Or.inl ⟨.vScalar .emptyOne, io, rfl, rfl⟩
    | .eBool b => cases hchk; exact Or.inl ⟨.vBool b, io, rfl, rfl⟩
    | .eText s => cases hchk; exact Or.inl ⟨.vText s, io, rfl, rfl⟩
    | .eEmptyList inner => cases hchk; exact Or.inl ⟨.vList [], io, rfl, ⟨inner, rfl, trivial⟩⟩
    | .eVar name =>
      unfold checkExpr at hchk
      cases hlu : lookupVarType tenv name with
      | none => rw [hlu] at hchk; cases hchk
      | some t =>
        rw [hlu] at hchk; cases hchk
        obtain ⟨v, hvlu, hvt⟩ := henv.2.1 name ty hlu
        exact Or.inl ⟨v, io, by unfold evalExprWith; rw [hvlu], hvt⟩
    | .eUn op arg =>
      unfold checkExpr at hchk
      cases ha : checkExpr ctx tenv arg with
      | error _ => rw [ha] at hchk; cases hchk
      | ok argTy =>
        rw [ha] at hchk
        dsimp only at hchk
        match checkExpr_sound ctx callFn hcall venv tenv io arg argTy henv ha with
        | .inr ⟨err, herr, hdom⟩ =>
          exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
        | .inl ⟨v, io1, hev, hvt⟩ =>
          match evalUnOp_sound hchk hvt with
          | .inl ⟨w, hw, hwt⟩ =>
            exact Or.inl ⟨w, io1, by unfold evalExprWith; rw [hev]; dsimp only; rw [hw], hwt⟩
          | .inr ⟨err, herr, hdom⟩ =>
            exact Or.inr ⟨err, by unfold evalExprWith; rw [hev]; dsimp only; rw [herr], hdom⟩
    | .eBin op l r =>
      unfold checkExpr at hchk
      cases hl : checkExpr ctx tenv l with
      | error _ => rw [hl] at hchk; cases hchk
      | ok lt =>
        rw [hl] at hchk
        dsimp only at hchk
        cases hr : checkExpr ctx tenv r with
        | error _ => rw [hr] at hchk; cases hchk
        | ok rt =>
          rw [hr] at hchk
          dsimp only at hchk
          match checkExpr_sound ctx callFn hcall venv tenv io l lt henv hl with
          | .inr ⟨err, herr, hdom⟩ =>
            exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
          | .inl ⟨lv, io1, hevl, hlvt⟩ =>
            match checkExpr_sound ctx callFn hcall venv tenv io1 r rt henv hr with
            | .inr ⟨err, herr, hdom⟩ =>
              exact Or.inr ⟨err, by unfold evalExprWith; rw [hevl]; dsimp only; rw [herr], hdom⟩
            | .inl ⟨rv, io2, hevr, hrvt⟩ =>
              match evalBinOp_sound hchk hlvt hrvt with
              | .inl ⟨w, hw, hwt⟩ =>
                exact Or.inl ⟨w, io2, by unfold evalExprWith; rw [hevl]; dsimp only; rw [hevr]; dsimp only; rw [hw], hwt⟩
              | .inr ⟨err, herr, hdom⟩ =>
                exact Or.inr ⟨err, by unfold evalExprWith; rw [hevl]; dsimp only; rw [hevr]; dsimp only; rw [herr], hdom⟩
    | .eListSet xs pos v =>
      unfold checkExpr at hchk
      cases hxs : checkExpr ctx tenv xs with
      | error _ => rw [hxs] at hchk; cases hchk
      | ok xsty =>
        rw [hxs] at hchk
        dsimp only at hchk
        cases xsty with
        | tList inner =>
          cases hpos : checkExpr ctx tenv pos with
          | error _ => rw [hpos] at hchk; cases hchk
          | ok pty =>
            rw [hpos] at hchk
            dsimp only at hchk
            cases hxp : expectTy "list_set index" .tCount pty with
            | error _ => rw [hxp] at hchk; cases hchk
            | ok _ =>
              rw [hxp] at hchk
              dsimp only at hchk
              cases expectTy_ok_eq hxp
              cases hv : checkExpr ctx tenv v with
              | error _ => rw [hv] at hchk; cases hchk
              | ok vty =>
                rw [hv] at hchk
                dsimp only at hchk
                cases hxv : expectTy "list_set value" inner vty with
                | error _ => rw [hxv] at hchk; cases hchk
                | ok _ =>
                  rw [hxv] at hchk; cases hchk
                  cases expectTy_ok_eq hxv
                  match checkExpr_sound ctx callFn hcall venv tenv io xs (.tList inner) henv hxs with
                  | .inr ⟨err, herr, hdom⟩ =>
                    exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
                  | .inl ⟨xsv, io1, hevxs, hxsvt⟩ =>
                    match checkExpr_sound ctx callFn hcall venv tenv io1 pos .tCount henv hpos with
                    | .inr ⟨err, herr, hdom⟩ =>
                      exact Or.inr ⟨err, by unfold evalExprWith; rw [hevxs]; dsimp only; rw [herr], hdom⟩
                    | .inl ⟨pv, io2, hevp, hpvt⟩ =>
                      match checkExpr_sound ctx callFn hcall venv tenv io2 v inner henv hv with
                      | .inr ⟨err, herr, hdom⟩ =>
                        exact Or.inr ⟨err, by unfold evalExprWith; rw [hevxs]; dsimp only; rw [hevp]; dsimp only; rw [herr], hdom⟩
                      | .inl ⟨vv, io3, hevv, hvvt⟩ =>
                        obtain ⟨elems, rfl, halle⟩ := hasType_tList hxsvt
                        obtain ⟨pc, rfl⟩ := hasType_tCount hpvt
                        cases hset : listSetOneBased elems pc.val vv with
                        | none =>
                          exact Or.inr ⟨"list_set index out of bounds",
                            by unfold evalExprWith; rw [hevxs]; dsimp only; rw [hevp]; dsimp only; rw [hevv]; dsimp only; unfold evalListSet; dsimp only; rw [hset],
                            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))⟩
                        | some elems' =>
                          exact Or.inl ⟨.vList elems', io3,
                            by unfold evalExprWith; rw [hevxs]; dsimp only; rw [hevp]; dsimp only; rw [hevv]; dsimp only; unfold evalListSet; dsimp only; rw [hset],
                            ⟨inner, rfl, allHasType_listSetOneBased halle hvvt hset⟩⟩
        | _ => cases hchk
    | .eTextSlice txt st ln =>
      unfold checkExpr at hchk
      cases ht : checkExpr ctx tenv txt with
      | error _ => rw [ht] at hchk; cases hchk
      | ok tty =>
        rw [ht] at hchk
        dsimp only at hchk
        cases hxt : expectTy "text_slice" .tText tty with
        | error _ => rw [hxt] at hchk; cases hchk
        | ok _ =>
          rw [hxt] at hchk; cases expectTy_ok_eq hxt
          cases hs : checkExpr ctx tenv st with
          | error _ => rw [hs] at hchk; cases hchk
          | ok sty =>
            rw [hs] at hchk
            dsimp only at hchk
            cases hxs : expectTy "text_slice start" .tCount sty with
            | error _ => rw [hxs] at hchk; cases hchk
            | ok _ =>
              rw [hxs] at hchk; cases expectTy_ok_eq hxs
              cases hl : checkExpr ctx tenv ln with
              | error _ => rw [hl] at hchk; cases hchk
              | ok lty =>
                rw [hl] at hchk
                dsimp only at hchk
                cases hxl : expectTy "text_slice length" .tCount lty with
                | error _ => rw [hxl] at hchk; cases hchk
                | ok _ =>
                  rw [hxl] at hchk; cases hchk; cases expectTy_ok_eq hxl
                  match checkExpr_sound ctx callFn hcall venv tenv io txt .tText henv ht with
                  | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
                  | .inl ⟨tv, io1, hevt, htvt⟩ =>
                    match checkExpr_sound ctx callFn hcall venv tenv io1 st .tCount henv hs with
                    | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [hevt]; dsimp only; rw [herr], hdom⟩
                    | .inl ⟨sv, io2, hevs, hsvt⟩ =>
                      match checkExpr_sound ctx callFn hcall venv tenv io2 ln .tCount henv hl with
                      | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [hevt]; dsimp only; rw [hevs]; dsimp only; rw [herr], hdom⟩
                      | .inl ⟨lv, io3, hevl, hlvt⟩ =>
                        obtain ⟨s, rfl⟩ := hasType_tText htvt
                        obtain ⟨sc, rfl⟩ := hasType_tCount hsvt
                        obtain ⟨lc, rfl⟩ := hasType_tCount hlvt
                        cases hsl : textSliceOneBased s sc lc with
                        | error err =>
                          exact Or.inr ⟨err,
                            by unfold evalExprWith; rw [hevt]; dsimp only; rw [hevs]; dsimp only; rw [hevl]; dsimp only; unfold evalTextSlice; dsimp only; rw [hsl],
                            Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨s, sc, lc, hsl⟩)))))))))))⟩
                        | ok sub =>
                          exact Or.inl ⟨.vText sub, io3,
                            by unfold evalExprWith; rw [hevt]; dsimp only; rw [hevs]; dsimp only; rw [hevl]; dsimp only; unfold evalTextSlice; dsimp only; rw [hsl], rfl⟩
    | .eRecord rname fargs =>
      unfold checkExpr at hchk
      cases hlu : lookupRecord ctx.records rname with
      | none => rw [hlu] at hchk; cases hchk
      | some rdef =>
        rw [hlu] at hchk
        dsimp only at hchk
        cases hfa : checkRecordFieldArgs ctx tenv rname rdef.fields fargs with
        | error _ => rw [hfa] at hchk; cases hchk
        | ok _ =>
          rw [hfa] at hchk; cases hchk
          match checkRecordFieldArgs_sound ctx callFn hcall venv tenv io rname rdef.fields fargs henv hfa with
          | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
          | .inl ⟨fvals, io1, hevf, hft⟩ =>
            exact Or.inl ⟨.vRecord rname fvals, io1, by unfold evalExprWith; rw [hevf],
              ⟨rfl, rdef, hlu, hft⟩⟩
    | .eField target fname =>
      unfold checkExpr at hchk
      cases ht : checkExpr ctx tenv target with
      | error _ => rw [ht] at hchk; cases hchk
      | ok tty =>
        rw [ht] at hchk
        dsimp only at hchk
        cases tty with
        | tRecord rname =>
          dsimp only at hchk
          cases hlu : lookupRecord ctx.records rname with
          | none => rw [hlu] at hchk; cases hchk
          | some rdef =>
            rw [hlu] at hchk
            dsimp only at hchk
            cases hft : lookupFieldType rdef.fields fname with
            | none => rw [hft] at hchk; cases hchk
            | some fty =>
              rw [hft] at hchk; cases hchk
              match checkExpr_sound ctx callFn hcall venv tenv io target (.tRecord rname) henv ht with
              | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
              | .inl ⟨tv, io1, hevt, htvt⟩ =>
                obtain ⟨fvals, rdef', rfl, hlu', hfields⟩ := hasType_tRecord htvt
                rw [hlu] at hlu'; cases hlu'
                obtain ⟨v, hfv, hvt⟩ := fieldsHasType_lookup hfields hft
                exact Or.inl ⟨v, io1, by unfold evalExprWith; rw [hevt]; dsimp only; unfold evalGetField; dsimp only; rw [hfv], hvt⟩
        | _ => cases hchk
    | .eChoice cname vname args =>
      unfold checkExpr at hchk
      cases hlc : lookupChoice ctx.choices cname with
      | none => rw [hlc] at hchk; cases hchk
      | some cdef =>
        rw [hlc] at hchk
        dsimp only at hchk
        cases hlv : lookupVariant cdef.variants vname with
        | none => rw [hlv] at hchk; cases hchk
        | some vdef =>
          rw [hlv] at hchk
          dsimp only at hchk
          cases ha : checkArgTypes ctx tenv (strApp cname (strApp "." vname)) vdef.payload args with
          | error _ => rw [ha] at hchk; cases hchk
          | ok _ =>
            rw [ha] at hchk; cases hchk
            match checkArgTypes_sound ctx callFn hcall venv tenv io _ vdef.payload args henv ha with
            | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
            | .inl ⟨vals, io1, heva, hat⟩ =>
              exact Or.inl ⟨.vChoice cname vname vals, io1, by unfold evalExprWith; rw [heva],
                ⟨rfl, cdef, vdef, hlc, hlv, hat⟩⟩
    | .eCall fname args =>
      unfold checkExpr at hchk
      cases hls : lookupFnSig ctx.fnSigs fname with
      | none => rw [hls] at hchk; cases hchk
      | some sig =>
        rw [hls] at hchk
        dsimp only at hchk
        cases ha : checkArgTypes ctx tenv fname sig.params args with
        | error _ => rw [ha] at hchk; cases hchk
        | ok _ =>
          rw [ha] at hchk; cases hchk
          match checkArgTypes_sound ctx callFn hcall venv tenv io fname sig.params args henv ha with
          | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprWith; rw [herr], hdom⟩
          | .inl ⟨vals, io1, heva, hat⟩ =>
            match hcall fname sig vals io1 hls hat with
            | .inl ⟨v, io2, hc, hvt⟩ =>
              exact Or.inl ⟨v, io2, by unfold evalExprWith; rw [heva]; dsimp only; rw [hc], hvt⟩
            | .inr ⟨err, herr, hdom⟩ =>
              exact Or.inr ⟨err, by unfold evalExprWith; rw [heva]; dsimp only; rw [herr], hdom⟩
    | .eReadLine => cases hchk; exact Or.inl ⟨.vText (ioReadLine io).1, (ioReadLine io).2, rfl, rfl⟩
    | .eReadSource => cases hchk; exact Or.inl ⟨.vText io.sourceText, io, rfl, rfl⟩

  theorem checkRecordFieldArgs_sound (ctx : CheckCtx) (callFn : CallFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (venv : Env) (tenv : List (String × FType)) (io : IOState) (rname : String)
      (ftypes : List (String × FType)) (fargs : List (String × Expr))
      (henv : EnvWellTyped ctx.records ctx.choices venv tenv)
      (hchk : checkRecordFieldArgs ctx tenv rname ftypes fargs = .ok ()) :
      (∃ fvals io', evalFieldExprsWith callFn venv io fargs = .ok (fvals, io') ∧
          FieldsHasType ctx.records ctx.choices fvals ftypes) ∨
      (∃ err, evalFieldExprsWith callFn venv io fargs = .error err ∧ IsSFTDomainOrFuelError err) := by
    match ftypes, fargs with
    | [], [] => exact Or.inl ⟨[], io, rfl, trivial⟩
    | [], _ :: _ => cases hchk
    | _ :: _, [] => cases hchk
    | (fn1, ft1) :: rrest, (fn2, fe2) :: arest =>
      unfold checkRecordFieldArgs at hchk
      cases hne : strEq fn1 fn2 with
      | false => rw [hne] at hchk; cases hchk
      | true =>
        rw [hne] at hchk
        have hnameEq : fn2 = fn1 := (strEq_eq hne).symm
        cases he : checkExpr ctx tenv fe2 with
        | error _ => rw [he] at hchk; cases hchk
        | ok aty =>
          rw [he] at hchk
          dsimp only at hchk
          cases hx : expectTy (strApp rname (strApp "." fn1)) ft1 aty with
          | error _ => rw [hx] at hchk; cases hchk
          | ok _ =>
            rw [hx] at hchk
            dsimp only at hchk
            cases expectTy_ok_eq hx
            match checkExpr_sound ctx callFn hcall venv tenv io fe2 ft1 henv he with
            | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalFieldExprsWith; rw [herr], hdom⟩
            | .inl ⟨v, io1, hev, hvt⟩ =>
              match checkRecordFieldArgs_sound ctx callFn hcall venv tenv io1 rname rrest arest henv hchk with
              | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalFieldExprsWith; rw [hev]; dsimp only; rw [herr], hdom⟩
              | .inl ⟨rvals, io2, hevr, hrt⟩ =>
                exact Or.inl ⟨(fn2, v) :: rvals, io2, by unfold evalFieldExprsWith; rw [hev]; dsimp only; rw [hevr],
                  ⟨hnameEq, hvt, hrt⟩⟩

  theorem checkArgTypes_sound (ctx : CheckCtx) (callFn : CallFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (venv : Env) (tenv : List (String × FType)) (io : IOState) (label : String)
      (params : List (String × FType)) (args : List Expr)
      (henv : EnvWellTyped ctx.records ctx.choices venv tenv)
      (hchk : checkArgTypes ctx tenv label params args = .ok ()) :
      (∃ vals io', evalExprListWith callFn venv io args = .ok (vals, io') ∧
          ArgsHasType ctx.records ctx.choices vals params) ∨
      (∃ err, evalExprListWith callFn venv io args = .error err ∧ IsSFTDomainOrFuelError err) := by
    match params, args with
    | [], [] => exact Or.inl ⟨[], io, rfl, trivial⟩
    | [], _ :: _ => cases hchk
    | _ :: _, [] => cases hchk
    | (pn, pt) :: prest, e :: erest =>
      unfold checkArgTypes at hchk
      cases he : checkExpr ctx tenv e with
      | error _ => rw [he] at hchk; cases hchk
      | ok aty =>
        rw [he] at hchk
        dsimp only at hchk
        cases hx : expectTy (strApp label (strApp " arg " pn)) pt aty with
        | error _ => rw [hx] at hchk; cases hchk
        | ok _ =>
          rw [hx] at hchk
          dsimp only at hchk
          cases expectTy_ok_eq hx
          match checkExpr_sound ctx callFn hcall venv tenv io e pt henv he with
          | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprListWith; rw [herr], hdom⟩
          | .inl ⟨v, io1, hev, hvt⟩ =>
            match checkArgTypes_sound ctx callFn hcall venv tenv io1 label prest erest henv hchk with
            | .inr ⟨err, herr, hdom⟩ => exact Or.inr ⟨err, by unfold evalExprListWith; rw [hev]; dsimp only; rw [herr], hdom⟩
            | .inl ⟨rvals, io2, hevr, hrt⟩ =>
              exact Or.inl ⟨v :: rvals, io2, by unfold evalExprListWith; rw [hev]; dsimp only; rw [hevr], ⟨hvt, hrt⟩⟩
end

private theorem bindVariantPayload_sound {recs choices}
    (binders : List String) (payload : List (String × FType)) (vals : List SFTVal)
    (venv : Env) (tenv tenv' : List (String × FType))
    (henv : EnvWellTyped recs choices venv tenv)
    (hbind : bindVariantPayload tenv binders payload = .ok tenv')
    (hvals : ArgsHasType recs choices vals payload) :
    ∃ added, envBindMany venv binders vals = .ok (added ++ venv) ∧
      EnvWellTyped recs choices (added ++ venv) tenv' ∧
      TEnvExtends tenv' tenv := by
  induction binders generalizing payload vals venv tenv with
  | nil =>
    cases payload with
    | nil =>
      cases vals with
      | nil =>
        cases hbind
        exact ⟨[], rfl, henv, tEnvExtends_refl tenv'⟩
      | cons _ _ => exact False.elim hvals
    | cons _ _ => cases hbind
  | cons b brest ih =>
    cases payload with
    | nil => cases hbind
    | cons p prest =>
      cases vals with
      | nil => exact False.elim hvals
      | cons v vrest =>
        unfold bindVariantPayload at hbind
        cases hlu : lookupVarType tenv b with
        | some _ => rw [hlu] at hbind; cases hbind
        | none =>
          rw [hlu] at hbind
          have henv1 := envWellTyped_cons (name := b) henv hvals.1
          have hext1 := tEnvExtends_cons_fresh (ty := p.2) hlu
          obtain ⟨added, hebm, henv2, hext2⟩ := ih prest vrest ((b, v) :: venv) ((b, p.2) :: tenv) henv1 hbind hvals.2
          refine ⟨added ++ [(b, v)], ?_, ?_, tEnvExtends_trans hext2 hext1⟩
          · change envBindMany ((b, v) :: venv) brest vrest = .ok ((added ++ [(b, v)]) ++ venv)
            rw [hebm]
            have hassoc : (added ++ [(b, v)]) ++ venv = added ++ ((b, v) :: venv) := by
              clear hebm henv2 hext2 hbind hvals henv henv1 hext1 hlu
              induction added with
              | nil => rfl
              | cons _ _ iha => exact congrArg (List.cons _) iha
            rw [hassoc]
          · have hassoc : (added ++ [(b, v)]) ++ venv = added ++ ((b, v) :: venv) := by
              clear hebm henv2 hext2 hbind hvals henv henv1 hext1 hlu
              induction added with
              | nil => rfl
              | cons _ _ iha => exact congrArg (List.cons _) iha
            rw [hassoc]
            exact henv2

private theorem checkAllVariantsCovered_contains {cname armNames variants vname vdef}
    (hcov : checkAllVariantsCovered cname armNames variants = .ok ())
    (hlv : lookupVariant variants vname = some vdef) :
    listContainsStr vname armNames = true := by
  induction variants with
  | nil => cases hlv
  | cons v rest ih =>
    unfold checkAllVariantsCovered at hcov
    cases hc : listContainsStr v.name armNames with
    | false => rw [hc] at hcov; cases hcov
    | true =>
      rw [hc] at hcov
      unfold lookupVariant at hlv
      cases hvn : strEq v.name vname with
      | true =>
        cases strEq_eq hvn
        exact hc
      | false =>
        rw [hvn] at hlv
        exact ih hcov hlv

private theorem envTrim_append (added outer : Env) :
    envTrim outer.length (added ++ outer) = outer := by
  unfold envTrim
  rw [lenAppend, nat_add_sub_cancel_right]
  exact listDrop_append_exact added outer

mutual
  theorem checkStmt_sound (ctx : CheckCtx) (callFn : CallFn) (whileFn : WhileFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (hwhile : WhileTyped ctx whileFn)
      (added outer : Env) (curTenv baseTenv outTenv : List (String × FType))
      (io : IOState) (s : Stmt) (didRet : Bool)
      (hfull : EnvWellTyped ctx.records ctx.choices (added ++ outer) curTenv)
      (houter : EnvWellTyped ctx.records ctx.choices outer baseTenv)
      (hext : TEnvExtends curTenv baseTenv)
      (hchk : checkStmt ctx curTenv s = .ok (outTenv, didRet)) :
      (∃ added' outer' io', evalStmtWith callFn whileFn (added ++ outer) io s = .ok (.next (added' ++ outer') io') ∧
          didRet = false ∧ outer'.length = outer.length ∧
          EnvWellTyped ctx.records ctx.choices (added' ++ outer') outTenv ∧
          EnvWellTyped ctx.records ctx.choices outer' baseTenv ∧
          TEnvExtends outTenv baseTenv) ∨
      (∃ rv io', evalStmtWith callFn whileFn (added ++ outer) io s = .ok (.ret rv io') ∧
          HasType ctx.records ctx.choices rv ctx.retType) ∨
      (∃ err, evalStmtWith callFn whileFn (added ++ outer) io s = .error err ∧
          IsSFTDomainOrFuelError err) := by
    match s with
    | .sLet v e =>
      unfold checkStmt at hchk
      cases hlu : lookupVarType curTenv v with
      | some _ => rw [hlu] at hchk; cases hchk
      | none =>
        rw [hlu] at hchk
        dsimp only at hchk
        cases he : checkExpr ctx curTenv e with
        | error _ => rw [he] at hchk; cases hchk
        | ok ty =>
          rw [he] at hchk; cases hchk
          match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io e ty hfull he with
          | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
          | .inl ⟨val, io1, hev, hvt⟩ =>
            exact Or.inl ⟨(v, val) :: added, outer, io1,
              by unfold evalStmtWith; rw [hev]; dsimp only; rfl,
              rfl, rfl, envWellTyped_cons hfull hvt, houter,
              tEnvExtends_trans (tEnvExtends_cons_fresh hlu) hext⟩
    | .sSet v e =>
      unfold checkStmt at hchk
      cases hlu : lookupVarType curTenv v with
      | none => rw [hlu] at hchk; cases hchk
      | some expected =>
        rw [hlu] at hchk
        dsimp only at hchk
        cases he : checkExpr ctx curTenv e with
        | error _ => rw [he] at hchk; cases hchk
        | ok actual =>
          rw [he] at hchk
          dsimp only at hchk
          cases hx : expectTy (strApp "Set " v) expected actual with
          | error _ => rw [hx] at hchk; cases hchk
          | ok _ =>
            rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
            match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io e expected hfull he with
            | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
            | .inl ⟨val, io1, hev, hvt⟩ =>
              obtain ⟨added', outer', hset, _, hlenO, hfull', houter'⟩ :=
                envSet_preserves_frame hfull houter hext hlu hvt
              exact Or.inl ⟨added', outer', io1,
                by unfold evalStmtWith; rw [hev]; dsimp only; rw [hset],
                rfl, hlenO, hfull', houter', hext⟩
    | .sSay e =>
      unfold checkStmt at hchk
      cases he : checkExpr ctx curTenv e with
      | error _ => rw [he] at hchk; cases hchk
      | ok ty =>
        rw [he] at hchk; cases hchk
        match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io e ty hfull he with
        | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
        | .inl ⟨val, io1, hev, _⟩ =>
          exact Or.inl ⟨added, outer, ioSay io1 (showVal val),
            by unfold evalStmtWith; rw [hev], rfl, rfl, hfull, houter, hext⟩
    | .sReturn e =>
      unfold checkStmt at hchk
      cases he : checkExpr ctx curTenv e with
      | error _ => rw [he] at hchk; cases hchk
      | ok actual =>
        rw [he] at hchk
        dsimp only at hchk
        cases hx : expectTy "Give back" ctx.retType actual with
        | error _ => rw [hx] at hchk; cases hchk
        | ok _ =>
          rw [hx] at hchk; cases hchk; cases expectTy_ok_eq hx
          match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io e ctx.retType hfull he with
          | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
          | .inl ⟨val, io1, hev, hvt⟩ =>
            exact Or.inr (Or.inl ⟨val, io1, by unfold evalStmtWith; rw [hev], hvt⟩)
    | .sIf cond tb eb =>
      unfold checkStmt at hchk
      cases hc : checkExpr ctx curTenv cond with
      | error _ => rw [hc] at hchk; cases hchk
      | ok cty =>
        rw [hc] at hchk
        dsimp only at hchk
        cases hxc : expectTy "If condition" .tBool cty with
        | error _ => rw [hxc] at hchk; cases hchk
        | ok _ =>
          rw [hxc] at hchk; cases expectTy_ok_eq hxc
          cases htb : checkStmts ctx curTenv tb with
          | error _ => rw [htb] at hchk; cases hchk
          | ok tbRes =>
            rw [htb] at hchk
            dsimp only at hchk
            cases heb : checkStmts ctx curTenv eb with
            | error _ => rw [heb] at hchk; cases hchk
            | ok ebRes =>
              rw [heb] at hchk; cases hchk
              match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io cond .tBool hfull hc with
              | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
              | .inl ⟨cv, io1, hevc, hcvt⟩ =>
                obtain ⟨b, rfl⟩ := hasType_tBool hcvt
                match b with
                | true =>
                  -- Run `tb` with `added := []`, `outer := added ++ outer` (so we also track `outer`!)
                  match checkStmts_sound ctx callFn whileFn hcall hwhile [] (added ++ outer) curTenv curTenv tbRes.1 io1 tb tbRes.2 hfull hfull (tEnvExtends_refl curTenv) htb with
                  | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                    exact Or.inr (Or.inr ⟨err, by change evalStmtsWith callFn whileFn (added ++ outer) io1 _ = _ at herr; unfold evalStmtWith; rw [hevc]; dsimp only; rw [herr], hdom⟩)
                  | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
                    exact Or.inr (Or.inl ⟨rv, io2, by change evalStmtsWith callFn whileFn (added ++ outer) io1 _ = _ at hret; unfold evalStmtWith; rw [hevc]; dsimp only; rw [hret], hrvt⟩)
                  | .inl ⟨addB, outB, io2, hnext, hrtFalse, hlenOutB, _, houtBTyped, _⟩ =>
                    -- Also run `checkStmts_sound` with `added` / `outer` to preserve `outer'`!
                    change evalStmtsWith callFn whileFn (added ++ outer) io1 tb = .ok (.next (addB ++ outB) io2) at hnext
                    match checkStmts_sound ctx callFn whileFn hcall hwhile added outer curTenv baseTenv tbRes.1 io1 tb tbRes.2 hfull houter hext htb with
                    | .inr (Or.inr ⟨err, herr, _⟩) => rw [hnext] at herr; cases herr
                    | .inr (Or.inl ⟨_, _, hret, _⟩) => rw [hnext] at hret; cases hret
                    | .inl ⟨add2, out2, io2', hnext2, _, hlenO2, _, hout2Typed, _⟩ =>
                      rw [hnext] at hnext2
                      injection hnext2 with hstEq
                      injection hstEq with heqEnv _
                      have htrim : envTrim (added ++ outer).length (addB ++ outB) = outB := by
                        rw [← hlenOutB]; exact envTrim_append addB outB
                      obtain ⟨addT, houtBEq⟩ := suffix_decomp heqEnv (by rw [hlenOutB, lenAppend, hlenO2])
                      refine Or.inl ⟨addT, out2, io2, ?_, by rw [hrtFalse]; rfl, hlenO2, ?_, hout2Typed, hext⟩
                      · unfold evalStmtWith; rw [hevc]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq]
                      · rw [← houtBEq]; exact houtBTyped
                | false =>
                  match checkStmts_sound ctx callFn whileFn hcall hwhile [] (added ++ outer) curTenv curTenv ebRes.1 io1 eb ebRes.2 hfull hfull (tEnvExtends_refl curTenv) heb with
                  | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                    exact Or.inr (Or.inr ⟨err, by change evalStmtsWith callFn whileFn (added ++ outer) io1 _ = _ at herr; unfold evalStmtWith; rw [hevc]; dsimp only; rw [herr], hdom⟩)
                  | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
                    exact Or.inr (Or.inl ⟨rv, io2, by change evalStmtsWith callFn whileFn (added ++ outer) io1 _ = _ at hret; unfold evalStmtWith; rw [hevc]; dsimp only; rw [hret], hrvt⟩)
                  | .inl ⟨addB, outB, io2, hnext, hreFalse, hlenOutB, _, houtBTyped, _⟩ =>
                    change evalStmtsWith callFn whileFn (added ++ outer) io1 eb = .ok (.next (addB ++ outB) io2) at hnext
                    match checkStmts_sound ctx callFn whileFn hcall hwhile added outer curTenv baseTenv ebRes.1 io1 eb ebRes.2 hfull houter hext heb with
                    | .inr (Or.inr ⟨err, herr, _⟩) => rw [hnext] at herr; cases herr
                    | .inr (Or.inl ⟨_, _, hret, _⟩) => rw [hnext] at hret; cases hret
                    | .inl ⟨add2, out2, io2', hnext2, _, hlenO2, _, hout2Typed, _⟩ =>
                      rw [hnext] at hnext2
                      injection hnext2 with hstEq
                      injection hstEq with heqEnv _
                      have htrim : envTrim (added ++ outer).length (addB ++ outB) = outB := by
                        rw [← hlenOutB]; exact envTrim_append addB outB
                      obtain ⟨addT, houtBEq⟩ := suffix_decomp heqEnv (by rw [hlenOutB, lenAppend, hlenO2])
                      refine Or.inl ⟨addT, out2, io2, ?_, by rw [hreFalse]; cases tbRes.2 <;> rfl, hlenO2, ?_, hout2Typed, hext⟩
                      · unfold evalStmtWith; rw [hevc]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq]
                      · rw [← houtBEq]; exact houtBTyped
    | .sWhile cond body =>
      unfold checkStmt at hchk
      cases hc : checkExpr ctx curTenv cond with
      | error _ => rw [hc] at hchk; cases hchk
      | ok cty =>
        rw [hc] at hchk
        dsimp only at hchk
        cases hxc : expectTy "While condition" .tBool cty with
        | error _ => rw [hxc] at hchk; cases hchk
        | ok _ =>
          rw [hxc] at hchk; cases expectTy_ok_eq hxc
          cases hb : checkStmts ctx curTenv body with
          | error _ => rw [hb] at hchk; cases hchk
          | ok bRes =>
            rw [hb] at hchk; cases hchk
            match hwhile cond body added outer curTenv baseTenv io bRes.2 bRes.1 hc hb hfull houter hext with
            | .inr (Or.inr ⟨err, herr, hdom⟩) => exact Or.inr (Or.inr ⟨err, herr, hdom⟩)
            | .inr (Or.inl ⟨rv, io1, hret, hrvt⟩) => exact Or.inr (Or.inl ⟨rv, io1, hret, hrvt⟩)
            | .inl ⟨add', out', io1, hnext, hlenO, hfull', hout'⟩ =>
              exact Or.inl ⟨add', out', io1, hnext, rfl, hlenO, hfull', hout', hext⟩
    | .sCheck scrut arms =>
      unfold checkStmt at hchk
      cases hs : checkExpr ctx curTenv scrut with
      | error _ => rw [hs] at hchk; cases hchk
      | ok sty =>
        rw [hs] at hchk
        dsimp only at hchk
        cases sty with
        | tChoice cname =>
          dsimp only at hchk
          cases hlc : lookupChoice ctx.choices cname with
          | none => rw [hlc] at hchk; cases hchk
          | some cdef =>
            rw [hlc] at hchk
            dsimp only at hchk
            cases hu : checkUniqueNames "When arm" (arms.map Prod.fst) [] with
            | error _ => rw [hu] at hchk; cases hchk
            | ok _ =>
              rw [hu] at hchk
              dsimp only at hchk
              cases hcov : checkAllVariantsCovered cname (arms.map Prod.fst) cdef.variants with
              | error _ => rw [hcov] at hchk; cases hchk
              | ok _ =>
                rw [hcov] at hchk
                dsimp only at hchk
                cases harms : checkCheckArms ctx curTenv cdef arms with
                | error _ => rw [harms] at hchk; cases hchk
                | ok allRet =>
                  rw [harms] at hchk; cases hchk
                  match checkExpr_sound ctx callFn hcall (added ++ outer) curTenv io scrut (.tChoice cname) hfull hs with
                  | .inr ⟨err, herr, hdom⟩ => exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [herr], hdom⟩)
                  | .inl ⟨sv, io1, hevs, hsvt⟩ =>
                    obtain ⟨vname, payload, cdef', vdef, rfl, hlc', hlv, hpay⟩ := hasType_tChoice hsvt
                    rw [hlc] at hlc'; cases hlc'
                    have hmem : listContainsStr vname (arms.map Prod.fst) = true :=
                      checkAllVariantsCovered_contains hcov hlv
                    match checkCheckArms_sound ctx callFn whileFn hcall hwhile added outer curTenv baseTenv io1 cdef arms vname payload vdef didRet hfull houter hext hlv hpay hmem harms with
                    | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                      exact Or.inr (Or.inr ⟨err, by unfold evalStmtWith; rw [hevs]; dsimp only; rw [herr], hdom⟩)
                    | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
                      exact Or.inr (Or.inl ⟨rv, io2, by unfold evalStmtWith; rw [hevs]; dsimp only; rw [hret], hrvt⟩)
                    | .inl ⟨add', out', io2, hnext, harFalse, hlenO, hfull', hout'⟩ =>
                      exact Or.inl ⟨add', out', io2, by unfold evalStmtWith; rw [hevs]; dsimp only; rw [hnext],
                        harFalse, hlenO, hfull', hout', hext⟩
        | _ => cases hchk

  theorem checkStmts_sound (ctx : CheckCtx) (callFn : CallFn) (whileFn : WhileFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (hwhile : WhileTyped ctx whileFn)
      (added outer : Env) (curTenv baseTenv outTenv : List (String × FType))
      (io : IOState) (ss : List Stmt) (didRet : Bool)
      (hfull : EnvWellTyped ctx.records ctx.choices (added ++ outer) curTenv)
      (houter : EnvWellTyped ctx.records ctx.choices outer baseTenv)
      (hext : TEnvExtends curTenv baseTenv)
      (hchk : checkStmts ctx curTenv ss = .ok (outTenv, didRet)) :
      (∃ added' outer' io', evalStmtsWith callFn whileFn (added ++ outer) io ss = .ok (.next (added' ++ outer') io') ∧
          didRet = false ∧ outer'.length = outer.length ∧
          EnvWellTyped ctx.records ctx.choices (added' ++ outer') outTenv ∧
          EnvWellTyped ctx.records ctx.choices outer' baseTenv ∧
          TEnvExtends outTenv baseTenv) ∨
      (∃ rv io', evalStmtsWith callFn whileFn (added ++ outer) io ss = .ok (.ret rv io') ∧
          HasType ctx.records ctx.choices rv ctx.retType) ∨
      (∃ err, evalStmtsWith callFn whileFn (added ++ outer) io ss = .error err ∧
          IsSFTDomainOrFuelError err) := by
    match ss with
    | [] =>
      cases hchk
      exact Or.inl ⟨added, outer, io, rfl, rfl, rfl, hfull, houter, hext⟩
    | s :: rest =>
      unfold checkStmts at hchk
      cases hs : checkStmt ctx curTenv s with
      | error _ => rw [hs] at hchk; cases hchk
      | ok sRes =>
        rw [hs] at hchk
        dsimp only at hchk
        cases hr : checkStmts ctx sRes.1 rest with
        | error _ => rw [hr] at hchk; cases hchk
        | ok rRes =>
          rw [hr] at hchk; cases hchk
          match checkStmt_sound ctx callFn whileFn hcall hwhile added outer curTenv baseTenv sRes.1 io s sRes.2 hfull houter hext hs with
          | .inr (Or.inr ⟨err, herr, hdom⟩) =>
            exact Or.inr (Or.inr ⟨err, by unfold evalStmtsWith; rw [herr], hdom⟩)
          | .inr (Or.inl ⟨rv, io1, hret, hrvt⟩) =>
            exact Or.inr (Or.inl ⟨rv, io1, by unfold evalStmtsWith; rw [hret], hrvt⟩)
          | .inl ⟨add1, out1, io1, hnext1, hr1False, hlen1, hfull1, hout1, hext1⟩ =>
            match checkStmts_sound ctx callFn whileFn hcall hwhile add1 out1 sRes.1 baseTenv rRes.1 io1 rest rRes.2 hfull1 hout1 hext1 hr with
            | .inr (Or.inr ⟨err, herr, hdom⟩) =>
              exact Or.inr (Or.inr ⟨err, by unfold evalStmtsWith; rw [hnext1]; dsimp only; rw [herr], hdom⟩)
            | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
              exact Or.inr (Or.inl ⟨rv, io2, by unfold evalStmtsWith; rw [hnext1]; dsimp only; rw [hret], hrvt⟩)
            | .inl ⟨add2, out2, io2, hnext2, hr2False, hlen2, hfull2, hout2, hext2⟩ =>
              exact Or.inl ⟨add2, out2, io2, by unfold evalStmtsWith; rw [hnext1]; dsimp only; rw [hnext2],
                by rw [hr1False, hr2False]; rfl, hlen2.trans hlen1, hfull2, hout2, hext2⟩

  theorem checkCheckArms_sound (ctx : CheckCtx) (callFn : CallFn) (whileFn : WhileFn)
      (hcall : CallTyped ctx.records ctx.choices ctx.fnSigs callFn)
      (hwhile : WhileTyped ctx whileFn)
      (added outer : Env) (curTenv baseTenv : List (String × FType))
      (io : IOState) (cdef : ChoiceDef) (arms : List (String × List String × List Stmt))
      (vname : String) (payload : List SFTVal) (vdef : VariantDef) (allRet : Bool)
      (hfull : EnvWellTyped ctx.records ctx.choices (added ++ outer) curTenv)
      (houter : EnvWellTyped ctx.records ctx.choices outer baseTenv)
      (hext : TEnvExtends curTenv baseTenv)
      (hlv : lookupVariant cdef.variants vname = some vdef)
      (hpay : ArgsHasType ctx.records ctx.choices payload vdef.payload)
      (hmem : listContainsStr vname (arms.map Prod.fst) = true)
      (hchk : checkCheckArms ctx curTenv cdef arms = .ok allRet) :
      (∃ added' outer' io', evalCheckArmWith callFn whileFn (added ++ outer) io vname payload arms =
          .ok (.next (added' ++ outer') io') ∧
          allRet = false ∧ outer'.length = outer.length ∧
          EnvWellTyped ctx.records ctx.choices (added' ++ outer') curTenv ∧
          EnvWellTyped ctx.records ctx.choices outer' baseTenv) ∨
      (∃ rv io', evalCheckArmWith callFn whileFn (added ++ outer) io vname payload arms = .ok (.ret rv io') ∧
          HasType ctx.records ctx.choices rv ctx.retType) ∨
      (∃ err, evalCheckArmWith callFn whileFn (added ++ outer) io vname payload arms = .error err ∧
          IsSFTDomainOrFuelError err) := by
    match arms with
    | [] => cases hmem
    | (armName, binders, body) :: rest =>
      unfold checkCheckArms at hchk
      cases hlvA : lookupVariant cdef.variants armName with
      | none => rw [hlvA] at hchk; cases hchk
      | some vdefA =>
        rw [hlvA] at hchk
        dsimp only at hchk
        cases hub : checkUniqueNames "When binder" binders [] with
        | error _ => rw [hub] at hchk; cases hchk
        | ok _ =>
          rw [hub] at hchk
          dsimp only at hchk
          cases hbvp : bindVariantPayload curTenv binders vdefA.payload with
          | error _ => rw [hbvp] at hchk; cases hchk
          | ok env1T =>
            rw [hbvp] at hchk
            dsimp only at hchk
            cases hbody : checkStmts ctx env1T body with
            | error _ => rw [hbody] at hchk; cases hchk
            | ok bRes =>
              rw [hbody] at hchk
              dsimp only at hchk
              cases hrest : checkCheckArms ctx curTenv cdef rest with
              | error _ => rw [hrest] at hchk; cases hchk
              | ok r2 =>
                rw [hrest] at hchk; cases hchk
                cases heq : strEq armName vname with
                | true =>
                  have hnameEq : armName = vname := strEq_eq heq
                  rw [hnameEq] at hlvA
                  rw [hlv] at hlvA; cases hlvA
                  obtain ⟨addBind, hebm, hbindTyped, hbindExt⟩ :=
                    bindVariantPayload_sound binders vdef.payload payload (added ++ outer) curTenv env1T hfull hbvp hpay
                  match checkStmts_sound ctx callFn whileFn hcall hwhile addBind (added ++ outer) env1T curTenv bRes.1 io body bRes.2 hbindTyped hfull hbindExt hbody with
                  | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                    exact Or.inr (Or.inr ⟨err, by unfold evalCheckArmWith; rw [heq, ite_true_eq, hebm]; dsimp only; rw [herr], hdom⟩)
                  | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
                    exact Or.inr (Or.inl ⟨rv, io2, by unfold evalCheckArmWith; rw [heq, ite_true_eq, hebm]; dsimp only; rw [hret], hrvt⟩)
                  | .inl ⟨addB, outB, io2, hnext, hr1False, hlenOutB, _, houtBTyped, _⟩ =>
                    have hfullAssoc : EnvWellTyped ctx.records ctx.choices ((addBind ++ added) ++ outer) env1T := by
                      rw [listAppendAssoc]; exact hbindTyped
                    match checkStmts_sound ctx callFn whileFn hcall hwhile (addBind ++ added) outer env1T baseTenv bRes.1 io body bRes.2 hfullAssoc houter (tEnvExtends_trans hbindExt hext) hbody with
                    | .inr (Or.inr ⟨err, herr, _⟩) =>
                      rw [listAppendAssoc, hnext] at herr; cases herr
                    | .inr (Or.inl ⟨_, _, hret, _⟩) =>
                      rw [listAppendAssoc, hnext] at hret; cases hret
                    | .inl ⟨add2, out2, io2', hnext2, _, hlenO2, _, hout2Typed, _⟩ =>
                      rw [listAppendAssoc] at hnext2
                      rw [hnext] at hnext2
                      injection hnext2 with hstEq
                      injection hstEq with heqEnv _
                      have htrim : envTrim (added ++ outer).length (addB ++ outB) = outB := by
                        rw [← hlenOutB]; exact envTrim_append addB outB
                      obtain ⟨addT, houtBEq⟩ := suffix_decomp heqEnv (by rw [hlenOutB, lenAppend, hlenO2])
                      refine Or.inl ⟨addT, out2, io2, ?_, by rw [hr1False]; rfl, hlenO2, ?_, hout2Typed⟩
                      · unfold evalCheckArmWith; rw [heq, ite_true_eq, hebm]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq]
                      · rw [← houtBEq]; exact houtBTyped
                | false =>
                  have hmemRest : listContainsStr vname (rest.map Prod.fst) = true := by
                    change (if strEq armName vname = true then true else listContainsStr vname (rest.map Prod.fst)) = true at hmem
                    rw [heq, ite_false_eq] at hmem
                    exact hmem
                  match checkCheckArms_sound ctx callFn whileFn hcall hwhile added outer curTenv baseTenv io cdef rest vname payload vdef r2 hfull houter hext hlv hpay hmemRest hrest with
                  | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                    exact Or.inr (Or.inr ⟨err, by unfold evalCheckArmWith; rw [heq, ite_false_eq, herr], hdom⟩)
                  | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
                    exact Or.inr (Or.inl ⟨rv, io2, by unfold evalCheckArmWith; rw [heq, ite_false_eq, hret], hrvt⟩)
                  | .inl ⟨add', out', io2, hnext, hr2False, hlenO, hfull', hout'⟩ =>
                    exact Or.inl ⟨add', out', io2, by unfold evalCheckArmWith; rw [heq, ite_false_eq, hnext],
                      by rw [hr2False]; cases bRes.2 <;> rfl, hlenO, hfull', hout'⟩
end

/-! ### 9. Parameter-Binding & Whole-Program Fuel Soundness -/

private theorem listContainsStr_cons_false {x y : String} {xs : List String}
    (h : listContainsStr x (y :: xs) = false) : strEq y x = false ∧ listContainsStr x xs = false := by
  unfold listContainsStr at h
  cases hc : strEq y x with
  | true => rw [hc] at h; cases h
  | false => rw [hc] at h; exact ⟨rfl, h⟩

private theorem lookupVarType_none_of_not_in {params : List (String × FType)} {name : String}
    (h : listContainsStr name (params.map Prod.fst) = false) :
    lookupVarType params name = none := by
  induction params with
  | nil => rfl
  | cons p rest ih =>
    unfold lookupVarType
    have hc : (if strEq p.1 name = true then true else listContainsStr name (rest.map Prod.fst)) = false := h
    cases heq : strEq p.1 name with
    | true => rw [heq] at hc; cases hc
    | false => rw [heq] at hc; exact ih hc

private theorem checkUniqueNames_tail_not_in {kind : String} {n : String} {rest seen : List String}
    (hu : checkUniqueNames kind (n :: rest) seen = .ok ()) :
    listContainsStr n rest = false ∧ checkUniqueNames kind rest (n :: seen) = .ok () := by
  unfold checkUniqueNames at hu
  cases hc : listContainsStr n seen with
  | true => rw [hc] at hu; cases hu
  | false =>
    rw [hc] at hu
    refine ⟨?_, hu⟩
    have hnotSeen : ∀ (xs s : List String), checkUniqueNames kind xs s = .ok () →
        listContainsStr n s = true → listContainsStr n xs = false := by
      intro xs
      induction xs with
      | nil => intro _ _ _; rfl
      | cons x xr ihx =>
        intro s hux hns
        unfold checkUniqueNames at hux
        cases hxs : listContainsStr x s with
        | true => rw [hxs] at hux; cases hux
        | false =>
          rw [hxs] at hux
          have hne : strEq x n = false := by
            cases heq : strEq x n with
            | false => rfl
            | true => cases strEq_eq heq; rw [hns] at hxs; cases hxs
          have hns2 : listContainsStr n (x :: s) = true := by
            unfold listContainsStr; rw [hne]; exact hns
          unfold listContainsStr
          rw [hne]
          exact ihx (x :: s) hux hns2
    exact hnotSeen rest (n :: seen) hu (by unfold listContainsStr; rw [strEq_refl_val]; rfl)

private theorem envBindMany_params_wellTyped {recs choices}
    (params : List (String × FType)) (args : List SFTVal) (seen : List String)
    (huniq : checkUniqueNames "parameter" (params.map Prod.fst) seen = .ok ())
    (hargs : ArgsHasType recs choices args params) :
    ∀ acc tenvAcc,
      EnvWellTyped recs choices acc tenvAcc →
      (∀ p, listContainsStr p (params.map Prod.fst) = true → lookupVarType tenvAcc p = none) →
      ∃ initEnv, envBindMany acc (params.map Prod.fst) args = .ok initEnv ∧
        EnvWellTyped recs choices initEnv (params ++ tenvAcc) := by
  induction params generalizing args seen with
  | nil =>
    cases args with
    | nil => intro acc tenvAcc henv _; exact ⟨acc, rfl, henv⟩
    | cons _ _ => exact False.elim hargs
  | cons p prest ih =>
    cases args with
    | nil => exact False.elim hargs
    | cons a arest =>
      intro acc tenvAcc henv hdisj
      obtain ⟨hnotInRest, huniqRest⟩ := checkUniqueNames_tail_not_in huniq
      have hpFreshAcc : lookupVarType tenvAcc p.1 = none :=
        hdisj p.1 (by change (if strEq p.1 p.1 = true then true else listContainsStr p.1 (prest.map Prod.fst)) = true; rw [strEq_refl_val]; rfl)
      have hdisjRest : ∀ q, listContainsStr q (prest.map Prod.fst) = true →
          lookupVarType ((p.1, p.2) :: tenvAcc) q = none := by
        intro q hq
        unfold lookupVarType
        cases hqp : strEq p.1 q with
        | true =>
          cases strEq_eq hqp
          rw [hnotInRest] at hq; cases hq
        | false =>
          exact hdisj q (by
            change (if strEq p.1 q = true then true else listContainsStr q (prest.map Prod.fst)) = true
            rw [hqp]; exact hq)
      obtain ⟨initEnv, hebm, hwt⟩ :=
        ih arest (p.1 :: seen) huniqRest hargs.2 ((p.1, a) :: acc) ((p.1, p.2) :: tenvAcc)
          (envWellTyped_cons henv hargs.1) hdisjRest
      refine ⟨initEnv, hebm, ?_⟩
      -- `prest ++ ((p.1, p.2) :: tenvAcc)` has exact same length & lookup behavior as `(p.1, p.2) :: (prest ++ tenvAcc)`
      have hlenEq : (prest ++ ((p.1, p.2) :: tenvAcc)).length = ((p.1, p.2) :: (prest ++ tenvAcc)).length := by
        change (prest ++ ((p.1, p.2) :: tenvAcc)).length = (prest ++ tenvAcc).length + 1
        rw [lenAppend, lenAppend]
        change prest.length + (tenvAcc.length + 1) = (prest.length + tenvAcc.length) + 1
        rw [Nat.add_assoc]
      have hluEq : ∀ x, lookupVarType (prest ++ ((p.1, p.2) :: tenvAcc)) x =
                        lookupVarType ((p.1, p.2) :: (prest ++ tenvAcc)) x := by
        intro x
        have hluApp : ∀ (u v : List (String × FType)),
            lookupVarType (u ++ v) x =
            match lookupVarType u x with | some t => some t | none => lookupVarType v x := by
          intro u v
          induction u with
          | nil => rfl
          | cons kv urst ihu =>
            change (if strEq kv.1 x = true then some kv.2 else lookupVarType (urst ++ v) x) =
                   match (if strEq kv.1 x = true then some kv.2 else lookupVarType urst x) with | some t => some t | none => lookupVarType v x
            cases hkx : strEq kv.1 x with
            | true => rfl
            | false => exact ihu
        rw [hluApp prest ((p.1, p.2) :: tenvAcc)]
        change (match lookupVarType prest x with | some t => some t | none => lookupVarType ((p.1, p.2) :: tenvAcc) x) =
               (if strEq p.1 x = true then some p.2 else lookupVarType (prest ++ tenvAcc) x)
        cases hpx : strEq p.1 x with
        | true =>
          cases strEq_eq hpx
          rw [lookupVarType_none_of_not_in hnotInRest]
          change (if strEq p.1 p.1 = true then some p.2 else lookupVarType tenvAcc p.1) = some p.2
          rw [strEq_refl_val]; rfl
        | false =>
          rw [hluApp prest tenvAcc]
          cases lookupVarType prest x with
          | some _ => rfl
          | none =>
            change (if strEq p.1 x = true then some p.2 else lookupVarType tenvAcc x) = lookupVarType tenvAcc x
            rw [hpx]; rfl
      refine ⟨hwt.1.trans hlenEq, ?_, ?_⟩
      · intro x t hxt
        change lookupVarType ((p.1, p.2) :: (prest ++ tenvAcc)) x = some t at hxt
        rw [← hluEq x] at hxt
        exact hwt.2.1 x t hxt
      · intro x v hxv
        obtain ⟨t, ht, hvt⟩ := hwt.2.2 x v hxv
        rw [hluEq x] at ht
        exact ⟨t, ht, hvt⟩

private theorem resolveTypedPairs_names {recs choices ps ps'}
    (hp : resolveTypedPairs recs choices ps = .ok ps') :
    ps'.map Prod.fst = ps.map Prod.fst := by
  induction ps generalizing ps' with
  | nil => cases hp; rfl
  | cons kv prest ihp =>
    unfold resolveTypedPairs at hp
    cases ht : resolveType recs choices kv.2 with
    | error _ => rw [ht] at hp; cases hp
    | ok t' =>
      rw [ht] at hp
      dsimp only at hp
      cases hpr : resolveTypedPairs recs choices prest with
      | error _ => rw [hpr] at hp; cases hp
      | ok rest'' =>
        rw [hpr] at hp; cases hp
        exact congrArg (List.cons kv.1) (ihp hpr)

private theorem resolveFnDefs_lookup_params_unique {recs choices fns fns'}
    (hres : resolveFnDefs recs choices fns = .ok fns') :
    ∀ fname fn, lookupFn fns' fname = some fn →
      checkUniqueNames "parameter" (fn.params.map Prod.fst) [] = .ok () := by
  induction fns generalizing fns' with
  | nil => intro fname fn hlu; cases hres; cases hlu
  | cons f rest ih =>
    intro fname fn hlu
    unfold resolveFnDefs at hres
    cases hf : resolveFnDef recs choices f with
    | error _ => rw [hf] at hres; cases hres
    | ok f' =>
      rw [hf] at hres
      cases hr : resolveFnDefs recs choices rest with
      | error _ => rw [hr] at hres; cases hres
      | ok rest' =>
        rw [hr] at hres; cases hres
        unfold lookupFn at hlu
        cases hc : strEq f'.name fname with
        | true =>
          rw [hc] at hlu; cases hlu
          unfold resolveFnDef at hf
          cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
          | error _ => rw [hu] at hf; cases hf
          | ok _ =>
            rw [hu] at hf
            dsimp only at hf
            cases hp : resolveTypedPairs recs choices f.params with
            | error _ => rw [hp] at hf; cases hf
            | ok ps' =>
              rw [hp] at hf
              dsimp only at hf
              cases hrt : resolveType recs choices f.retType with
              | error _ => rw [hrt] at hf; cases hf
              | ok rt' =>
                rw [hrt] at hf
                dsimp only at hf
                cases hbd : resolveStmts recs choices f.body with
                | error _ => rw [hbd] at hf; cases hf
                | ok body' =>
                  rw [hbd] at hf; cases hf
                  have hnames : ps'.map Prod.fst = f.params.map Prod.fst :=
                    resolveTypedPairs_names hp
                  change checkUniqueNames "parameter" (ps'.map Prod.fst) [] = .ok ()
                  rw [hnames]
                  exact hu
        | false =>
          rw [hc] at hlu
          exact ih hr fname fn hlu

private theorem lookupFnSig_to_lookupFn (fns : List FnDef) (fname : String) (sig : FnSig)
    (h : lookupFnSig (fns.map fun f => ⟨f.name, f.params, f.retType⟩) fname = some sig) :
    ∃ fn, lookupFn fns fname = some fn ∧ fn.params = sig.params ∧ fn.retType = sig.retType := by
  induction fns with
  | nil => cases h
  | cons f rest ih =>
    change (if strEq f.name fname = true then some ⟨f.name, f.params, f.retType⟩ else lookupFnSig (rest.map fun f => ⟨f.name, f.params, f.retType⟩) fname) = some sig at h
    change ∃ fn, (if strEq f.name fname = true then some f else lookupFn rest fname) = some fn ∧ fn.params = sig.params ∧ fn.retType = sig.retType
    cases hc : strEq f.name fname with
    | true =>
      rw [hc] at h; cases h
      exact ⟨f, rfl, rfl, rfl⟩
    | false =>
      rw [hc] at h
      exact ih h

private theorem checkFnDefs_lookup {recs choices sigs fns fname fn}
    (hchk : checkFnDefs recs choices sigs fns = .ok ())
    (hlu : lookupFn fns fname = some fn) :
    checkFnDef recs choices sigs fn = .ok () := by
  induction fns with
  | nil => cases hlu
  | cons f rest ih =>
    unfold checkFnDefs at hchk
    cases hf : checkFnDef recs choices sigs f with
    | error _ => rw [hf] at hchk; cases hchk
    | ok _ =>
      rw [hf] at hchk
      dsimp only at hchk
      unfold lookupFn at hlu
      cases hc : strEq f.name fname with
      | true => rw [hc] at hlu; cases hlu; exact hf
      | false => rw [hc] at hlu; exact ih hchk hlu

private theorem evalFuel_typed (p : Program)
    (huniq : ∀ fname fn, lookupFn p.functions fname = some fn →
      checkUniqueNames "parameter" (fn.params.map Prod.fst) [] = .ok ())
    (hchkFns : checkFnDefs p.records p.choices (programFnSigs p) p.functions = .ok ()) :
    ∀ fuel : Nat,
      CallTyped p.records p.choices (programFnSigs p) (evalCallFuel p.functions fuel) ∧
      ∀ retTy : FType,
        WhileTyped ⟨p.records, p.choices, programFnSigs p, retTy⟩ (evalWhileFuel p.functions fuel) := by
  intro fuel
  induction fuel with
  | zero =>
    refine ⟨?_, ?_⟩
    · intro fname sig args io _ _
      exact Or.inr ⟨"call fuel exhausted", rfl,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))))))))⟩
    · intro retTy cond body added outer curTenv baseTenv io retFlag outTenv _ _ _ _ _
      exact Or.inr (Or.inr ⟨"while loop fuel exhausted", rfl,
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))))))))))⟩)
  | succ k ih =>
    obtain ⟨ihCall, ihWhile⟩ := ih
    refine ⟨?_, ?_⟩
    · -- CallTyped at fuel = k + 1
      intro fname sig args io hls hargs
      obtain ⟨fn, hfn, hpEq, hrEq⟩ := lookupFnSig_to_lookupFn p.functions fname sig hls
      have hfnChk := checkFnDefs_lookup hchkFns hfn
      have hfnUniq := huniq fname fn hfn
      rw [← hpEq] at hargs
      unfold checkFnDef at hfnChk
      dsimp only at hfnChk
      cases hbs : checkStmts ⟨p.records, p.choices, programFnSigs p, fn.retType⟩ fn.params fn.body with
      | error _ => rw [hbs] at hfnChk; cases hfnChk
      | ok bRes =>
        rcases bRes with ⟨bTenv, bDidRet⟩
        rw [hbs] at hfnChk
        dsimp only at hfnChk
        cases hd : bDidRet with
        | false => rw [hd] at hfnChk; cases hfnChk
        | true =>
          rw [hd] at hfnChk
          have hinit := envBindMany_params_wellTyped fn.params args [] hfnUniq hargs [] []
            ⟨rfl, (fun _ _ h => by cases h), (fun _ _ h => by cases h)⟩
            (fun _ _ => rfl)
          obtain ⟨initEnv, hebm, hinitTyped⟩ := hinit
          have hparamsEq : fn.params ++ [] = fn.params := by
            clear hebm hinitTyped hbs hfnChk hfnUniq hargs
            induction fn.params with
            | nil => rfl
            | cons _ _ iha => exact congrArg (List.cons _) iha
          rw [hparamsEq] at hinitTyped
          match checkStmts_sound ⟨p.records, p.choices, programFnSigs p, fn.retType⟩
              (evalCallFuel p.functions k) (evalWhileFuel p.functions k)
              ihCall (ihWhile fn.retType) [] initEnv fn.params fn.params bTenv io fn.body bDidRet
              hinitTyped hinitTyped (tEnvExtends_refl fn.params) hbs with
          | .inl ⟨_, _, _, _, hrFalse, _, _, _, _⟩ =>
            rw [hd] at hrFalse; cases hrFalse
          | .inr (Or.inl ⟨rv, io1, hret, hrvt⟩) =>
            rw [hrEq] at hrvt
            exact Or.inl ⟨rv, io1, by change evalStmtsWith (evalCallFuel p.functions k) (evalWhileFuel p.functions k) initEnv io fn.body = _ at hret; unfold evalCallFuel; rw [hfn]; dsimp only; rw [hebm]; dsimp only; rw [hret], hrvt⟩
          | .inr (Or.inr ⟨err, herr, hdom⟩) =>
            exact Or.inr ⟨err, by change evalStmtsWith (evalCallFuel p.functions k) (evalWhileFuel p.functions k) initEnv io fn.body = _ at herr; unfold evalCallFuel; rw [hfn]; dsimp only; rw [hebm]; dsimp only; rw [herr], hdom⟩
    · -- WhileTyped at fuel = k + 1
      intro retTy cond body added outer curTenv baseTenv io retFlag outTenv hc hb hfull houter hext
      let ctx : CheckCtx := ⟨p.records, p.choices, programFnSigs p, retTy⟩
      match checkExpr_sound ctx (evalCallFuel p.functions k) ihCall (added ++ outer) curTenv io cond .tBool hfull hc with
      | .inr ⟨err, herr, hdom⟩ =>
        exact Or.inr (Or.inr ⟨err, by unfold evalWhileFuel; rw [herr], hdom⟩)
      | .inl ⟨cv, io1, hevc, hcvt⟩ =>
        obtain ⟨b, rfl⟩ := hasType_tBool hcvt
        match b with
        | false =>
          exact Or.inl ⟨added, outer, io1, by unfold evalWhileFuel; rw [hevc], rfl, hfull, houter⟩
        | true =>
          match checkStmts_sound ctx (evalCallFuel p.functions k) (evalWhileFuel p.functions k)
              ihCall (ihWhile retTy) [] (added ++ outer) curTenv curTenv outTenv io1 body retFlag
              hfull hfull (tEnvExtends_refl curTenv) hb with
          | .inr (Or.inr ⟨err, herr, hdom⟩) =>
            exact Or.inr (Or.inr ⟨err, by change evalStmtsWith (evalCallFuel p.functions k) (evalWhileFuel p.functions k) (added ++ outer) io1 body = _ at herr; unfold evalWhileFuel; rw [hevc]; dsimp only; rw [herr], hdom⟩)
          | .inr (Or.inl ⟨rv, io2, hret, hrvt⟩) =>
            exact Or.inr (Or.inl ⟨rv, io2, by change evalStmtsWith (evalCallFuel p.functions k) (evalWhileFuel p.functions k) (added ++ outer) io1 body = _ at hret; unfold evalWhileFuel; rw [hevc]; dsimp only; rw [hret], hrvt⟩)
          | .inl ⟨addB, outB, io2, hnext, _, hlenOutB, _, houtBTyped, _⟩ =>
            change evalStmtsWith (evalCallFuel p.functions k) (evalWhileFuel p.functions k) (added ++ outer) io1 body = .ok (.next (addB ++ outB) io2) at hnext
            match checkStmts_sound ctx (evalCallFuel p.functions k) (evalWhileFuel p.functions k)
                ihCall (ihWhile retTy) added outer curTenv baseTenv outTenv io1 body retFlag
                hfull houter hext hb with
            | .inr (Or.inr ⟨err, herr, _⟩) => rw [hnext] at herr; cases herr
            | .inr (Or.inl ⟨_, _, hret, _⟩) => rw [hnext] at hret; cases hret
            | .inl ⟨add2, out2, io2', hnext2, _, hlenO2, _, hout2Typed, _⟩ =>
              rw [hnext] at hnext2
              injection hnext2 with hstEq
              injection hstEq with heqEnv _
              have htrim : envTrim (added ++ outer).length (addB ++ outB) = outB := by
                rw [← hlenOutB]; exact envTrim_append addB outB
              obtain ⟨addT, houtBEq⟩ := suffix_decomp heqEnv (by rw [hlenOutB, lenAppend, hlenO2])
              have hfullNext : EnvWellTyped p.records p.choices (addT ++ out2) curTenv := by
                rw [← houtBEq]; exact houtBTyped
              match ihWhile retTy cond body addT out2 curTenv baseTenv io2 retFlag outTenv hc hb hfullNext hout2Typed hext with
              | .inr (Or.inr ⟨err, herr, hdom⟩) =>
                exact Or.inr (Or.inr ⟨err, by unfold evalWhileFuel; rw [hevc]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq, herr], hdom⟩)
              | .inr (Or.inl ⟨rv, io3, hret, hrvt⟩) =>
                exact Or.inr (Or.inl ⟨rv, io3, by unfold evalWhileFuel; rw [hevc]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq, hret], hrvt⟩)
              | .inl ⟨addF, outF, io3, hnextF, hlenOF, hfullF, houtF⟩ =>
                exact Or.inl ⟨addF, outF, io3, by unfold evalWhileFuel; rw [hevc]; dsimp only; rw [hnext]; dsimp only; rw [htrim, houtBEq, hnextF],
                  hlenOF.trans hlenO2, hfullF, houtF⟩

/-! ### 10. Main Universal Checker Type Soundness Theorems (Zero Axioms) -/

/-- **Universal Static Type, Scope, Exhaustiveness & Return-Path Soundness (Zero Axioms)**:
    For EVERY FoldProse program `p` accepted by `Checker.checkProgram p = .ok p'`, EVERY
    fuel bound `fuel : Nat`, and EVERY `IOState` `io`:
    `evalProgram p' fuel io` NEVER fails with any type error, unbound variable, unknown
    function, arity mismatch, missing record field, non-exhaustive `Check`, or missing
    `Give back` return. Every `.ok` result satisfies `HasType` at `main`'s declared return
    type, and every `.error` is strictly an explicit SFT domain guard or fuel exhaustion. -/
theorem checkProgram_sound (p p' : Program) (fuel : Nat) (io : IOState)
    (hchk : checkProgram p = .ok p') :
    ∃ mainSig, lookupFnSig (programFnSigs p') "main" = some mainSig ∧
      ((∃ out, evalProgram p' fuel io = .ok out ∧ HasType p'.records p'.choices out.value mainSig.retType) ∨
       (∃ err, evalProgram p' fuel io = .error err ∧ IsSFTDomainOrFuelError err)) := by
  unfold checkProgram at hchk
  cases hnorm : normalizeProgram p with
  | error _ => rw [hnorm] at hchk; cases hchk
  | ok pn =>
    rw [hnorm] at hchk
    dsimp only at hchk
    cases hmain : lookupFnSig (programFnSigs pn) "main" with
    | none => rw [hmain] at hchk; cases hchk
    | some mainSig =>
      rw [hmain] at hchk
      dsimp only at hchk
      cases hmp : mainSig.params with
      | cons _ _ => rw [hmp] at hchk; cases hchk
      | nil =>
        rw [hmp] at hchk
        dsimp only at hchk
        cases hfchk : checkFnDefs pn.records pn.choices (programFnSigs pn) pn.functions with
        | error _ => rw [hfchk] at hchk; cases hchk
        | ok _ =>
          rw [hfchk] at hchk; cases hchk
          -- Extract `resolveFnDefs` from `normalizeProgram` to get parameter uniqueness
          have huniq : ∀ fname fn, lookupFn p'.functions fname = some fn →
              checkUniqueNames "parameter" (fn.params.map Prod.fst) [] = .ok () := by
            unfold normalizeProgram at hnorm
            dsimp only at hnorm
            cases h1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] with
            | error _ => rw [h1] at hnorm; cases hnorm
            | ok _ =>
              rw [h1] at hnorm
              dsimp only at hnorm
              cases h2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] with
              | error _ => rw [h2] at hnorm; cases hnorm
              | ok _ =>
                rw [h2] at hnorm
                dsimp only at hnorm
                cases h3 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) with
                | error _ => rw [h3] at hnorm; cases hnorm
                | ok _ =>
                  rw [h3] at hnorm
                  dsimp only at hnorm
                  cases h4 : checkUniqueNames "function" (p.functions.map FnDef.name) [] with
                  | error _ => rw [h4] at hnorm; cases hnorm
                  | ok _ =>
                    rw [h4] at hnorm
                    dsimp only at hnorm
                    cases h5 : resolveRecordDefs p.records p.choices p.records with
                    | error _ => rw [h5] at hnorm; cases hnorm
                    | ok recs' =>
                      rw [h5] at hnorm
                      dsimp only at hnorm
                      cases h6 : resolveChoiceDefs recs' p.choices p.choices with
                      | error _ => rw [h6] at hnorm; cases hnorm
                      | ok choices' =>
                        rw [h6] at hnorm
                        dsimp only at hnorm
                        cases h7 : resolveFnDefs recs' choices' p.functions with
                        | error _ => rw [h7] at hnorm; cases hnorm
                        | ok fns' =>
                          rw [h7] at hnorm; cases hnorm
                          exact resolveFnDefs_lookup_params_unique h7
          have hcall := (evalFuel_typed p' huniq hfchk fuel).1
          have hargsNil : ArgsHasType p'.records p'.choices [] mainSig.params := by rw [hmp]; trivial
          refine ⟨mainSig, hmain, ?_⟩
          match hcall "main" mainSig [] io hmain hargsNil with
          | .inl ⟨v, ioFinal, hev, hvt⟩ =>
            exact Or.inl ⟨⟨v, ioFinal.outputRev.reverse, ioFinal.inputLines⟩,
              by unfold evalProgram; rw [hev], hvt⟩
          | .inr ⟨err, herr, hdom⟩ =>
            exact Or.inr ⟨err, by unfold evalProgram; rw [herr], hdom⟩

/-- **Combined End-to-End Type + Compiler + Single-String `.sftbc` Codec + VM Soundness (Zero Axioms)**:
    For EVERY checked FoldProse program `p` (`checkProgram p = .ok p'`) whose compiled bytecode is
    well-formed, serializing `compileProgram p'` to a single `.sftbc` string, decoding it back
    via `decodeProgram`, and executing on `SFT-VM` yields a well-typed `main` result or an
    explicit SFT domain/fuel error — NEVER any type, scope, exhaustiveness, return, or codec error. -/
theorem checked_compiled_vm_sound (p p' : Program) (fuel : Nat) (io : IOState)
    (hchk : checkProgram p = .ok p')
    (hwf : WellFormedVMProgram (compileProgram p')) :
    ∃ mainSig, lookupFnSig (programFnSigs p') "main" = some mainSig ∧
      ((∃ out,
          (match decodeProgram (encodeProgram (compileProgram p')) with
           | .error e => Except.error e
           | .ok vmp => runVM vmp fuel io) = .ok out ∧
          HasType p'.records p'.choices out.value mainSig.retType) ∨
       (∃ err,
          (match decodeProgram (encodeProgram (compileProgram p')) with
           | .error e => Except.error e
           | .ok vmp => runVM vmp fuel io) = .error err ∧
          IsSFTDomainOrFuelError err)) := by
  obtain ⟨mainSig, hmain, hres⟩ := checkProgram_sound p p' fuel io hchk
  have hrun := compile_encodeProgram_decodeProgram_run_sound p' fuel io hwf
  refine ⟨mainSig, hmain, ?_⟩
  match hres with
  | .inl ⟨out, hev, hty⟩ =>
    exact Or.inl ⟨out, hrun.trans hev, hty⟩
  | .inr ⟨err, herr, hdom⟩ =>
    exact Or.inr ⟨err, hrun.trans herr, hdom⟩

end SFT.Applications.FoldProse.CheckerSoundness
