import SFT.Foundation.ExactPartCarrier
import SFT.Foundation.ExactOperations
import SFT.Foundation.FoldFibres
import SFT.Foundation.HalfOneDerivation
import SFT.Mathematics.FoldScalar
import SFT.Mathematics.RiemannMirror
import SFT.Host.Text
import SFT.Host.Utf8Append

/-!
# FoldProse Layer 1: Strictly SFT-Native Value Ontology

Zero-axiom constructive Lean 4.35.0 foundation:
- Strictly positive `Count` (`0 < val`): semantic zero is structurally unrepresentable.
- Exact `Part` (`SFT.Foundation.ExactPartCarrier.Part`, reduced `(0, 1]`): native `foldPart`,
  `preimages`, `complement`, guarded `takePart`.
- Exact `Ratio` (`SFT.Foundation.ExactOperations.PositiveFraction`): arbitrary-precision
  reduced positive fractions with zero floats and zero overflow.
- Oriented `Scalar` (`SFT.Mathematics.FoldScalar.Scalar`): `emptyOne` or oriented positive
  fraction (zero negative magnitudes, zero semantic zero).
- Finite `List`, named `Record` (product), named `Choice` (sum), `Bool`, `Text`.
-/

namespace SFT.Applications.FoldProse.Values

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Foundation.FoldDynamics
open SFT.Foundation.FoldFibres
open SFT.Foundation.HalfOneDerivation
open SFT.Foundation.FractionReduction
open SFT.Foundation.ExactCast
open SFT.Mathematics.FoldScalar

/-! ### 1. Strictly Positive Count (`1, 2, 3, ...`) -/

set_option genInjectivity false in
structure Count where
  val : Nat
  pos : 0 < val

theorem Count.mk.inj {v1 v2 : Nat} {p1 : 0 < v1} {p2 : 0 < v2}
    (h : Count.mk v1 p1 = Count.mk v2 p2) : v1 = v2 := by
  cases h
  rfl

theorem Count.mk.inj_iff {v1 v2 : Nat} {p1 : 0 < v1} {p2 : 0 < v2} :
    Count.mk v1 p1 = Count.mk v2 p2 ↔ v1 = v2 := by
  constructor
  · exact Count.mk.inj
  · intro h
    cases h
    rfl

def countOne : Count := ⟨1, Nat.zero_lt_one⟩

def mkCount? (n : Nat) : Option Count :=
  if h : 0 < n then some ⟨n, h⟩ else none

theorem mkCount_zero_rejected : mkCount? 0 = none := rfl

theorem mkCount_pos_accepted (n : Nat) (h : 0 < n) : mkCount? n = some ⟨n, h⟩ := by
  unfold mkCount?
  rw [dite_eq_left h]

def countAdd (a b : Count) : Count :=
  ⟨a.val + b.val, Nat.add_pos_left a.pos b.val⟩

def countMul (a b : Count) : Count :=
  ⟨a.val * b.val, Nat.mul_pos a.pos b.pos⟩

/-- Guarded Count subtraction: strictly requires `b < a` so result is strictly positive. -/
def countSubGuarded (a b : Count) : Except String Count :=
  if h : b.val < a.val then
    .ok ⟨a.val - b.val, subtractPositive a.val b.val h⟩
  else
    .error "guarded Count subtraction requires the first count to be strictly larger"

theorem countSubGuarded_self_rejected (a : Count) :
    countSubGuarded a a = .error "guarded Count subtraction requires the first count to be strictly larger" := by
  unfold countSubGuarded
  rw [dite_eq_right (Nat.lt_irrefl a.val)]

theorem countSubGuarded_strict_ok (a b : Count) (h : b.val < a.val) :
    countSubGuarded a b = .ok ⟨a.val - b.val, subtractPositive a.val b.val h⟩ := by
  unfold countSubGuarded
  rw [dite_eq_left h]

/-- Guarded Euclidean quotient: strictly requires `b ≤ a` so quotient is `≥ 1`. -/
def countQuoGuarded (a b : Count) : Except String Count :=
  if _h : b.val ≤ a.val then
    let q := a.val / b.val
    if hq : 0 < q then .ok ⟨q, hq⟩
    else .error "quotient is not positive"
  else
    .error "guarded quotient requires dividend at least divisor"

/-- Exact held remainder in `1 .. b.val` (casting zero remainder to full `b.val`, per OrbitOrderIdentity). -/
def countHeldRem (a b : Count) : Count :=
  let r := a.val % b.val
  if hr : 0 < r then ⟨r, hr⟩ else b

theorem countHeldRem_le (a b : Count) : (countHeldRem a b).val ≤ b.val := by
  unfold countHeldRem
  by_cases hr : 0 < a.val % b.val
  · rw [dite_eq_left hr]
    exact Nat.le_of_lt (Nat.mod_lt a.val b.pos)
  · rw [dite_eq_right hr]
    exact Nat.le_refl b.val

def countIsMultiple (a b : Count) : Bool :=
  decide (a.val % b.val = 0)

def countBeq (a b : Count) : Bool := decide (a.val = b.val)

theorem countBeq_iff (a b : Count) : countBeq a b = true ↔ a = b := by
  unfold countBeq
  constructor
  · intro h
    cases a
    cases b
    have hv := of_decide_eq_true h
    exact Count.mk.inj_iff.mpr hv
  · intro h
    cases h
    exact decide_eq_true rfl

/-! ### 2. Exact Positive Ratio (`PositiveFraction`) Arithmetic -/

def ratioFromCounts (n d : Count) : PositiveFraction :=
  normalizePositive n.val d.val n.pos d.pos

def ratioAdd (a b : PositiveFraction) : PositiveFraction :=
  normalizePositive (a.numerator * b.denominator + b.numerator * a.denominator)
    (a.denominator * b.denominator)
    (Nat.add_pos_left (Nat.mul_pos a.positive (Nat.pos_of_ne_zero b.denominatorNonzero)) _)
    (Nat.mul_pos (Nat.pos_of_ne_zero a.denominatorNonzero) (Nat.pos_of_ne_zero b.denominatorNonzero))

def ratioMul (a b : PositiveFraction) : PositiveFraction :=
  normalizePositive (a.numerator * b.numerator) (a.denominator * b.denominator)
    (Nat.mul_pos a.positive b.positive)
    (Nat.mul_pos (Nat.pos_of_ne_zero a.denominatorNonzero) (Nat.pos_of_ne_zero b.denominatorNonzero))

def ratioReciprocal (a : PositiveFraction) : PositiveFraction :=
  normalizePositive a.denominator a.numerator (Nat.pos_of_ne_zero a.denominatorNonzero) a.positive

def ratioDiv (a b : PositiveFraction) : PositiveFraction :=
  ratioMul a (ratioReciprocal b)

def ratioBeq (a b : PositiveFraction) : Bool :=
  decide (a.numerator = b.numerator ∧ a.denominator = b.denominator)

def ratioLt (a b : PositiveFraction) : Bool :=
  decide (a.numerator * b.denominator < b.numerator * a.denominator)

def ratioLe (a b : PositiveFraction) : Bool :=
  decide (a.numerator * b.denominator ≤ b.numerator * a.denominator)

def partFromCounts (n d : Count) : Except String Part :=
  if h : n.val ≤ d.val then
    .ok (normalizePart n.val d.val n.pos h)
  else
    .error "an SFT part cannot exceed the One"

def partToRatio (p : Part) : PositiveFraction :=
  ⟨p.numerator, p.denominator, p.denominatorNonzero, p.reduced, p.positive⟩

def partBeq (a b : Part) : Bool :=
  decide (a.numerator = b.numerator ∧ a.denominator = b.denominator)

theorem partBeq_iff (a b : Part) : partBeq a b = true ↔ a = b := by
  unfold partBeq
  constructor
  · intro h
    have hp := of_decide_eq_true h
    exact partEquality a b hp.1 hp.2
  · intro h
    cases h
    exact decide_eq_true ⟨rfl, rfl⟩

def partLt (a b : Part) : Bool :=
  decide (a.numerator * b.denominator < b.numerator * a.denominator)

def partLe (a b : Part) : Bool :=
  decide (a.numerator * b.denominator ≤ b.numerator * a.denominator)

def partIsProper (p : Part) : Bool :=
  decide (p.numerator < p.denominator)

def partNumCount (p : Part) : Count := ⟨p.numerator, p.positive⟩
def partDenCount (p : Part) : Count := ⟨p.denominator, denominatorPositive p⟩
def ratioNumCount (r : PositiveFraction) : Count := ⟨r.numerator, r.positive⟩
def ratioDenCount (r : PositiveFraction) : Count := ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩

def orientBeq : Orientation → Orientation → Bool
  | .forward, .forward => true
  | .counter, .counter => true
  | .forward, .counter => false
  | .counter, .forward => false

def scalarBeq : Scalar → Scalar → Bool
  | .emptyOne, .emptyOne => true
  | .positive o1 m1, .positive o2 m2 => orientBeq o1 o2 && ratioBeq m1 m2
  | .emptyOne, .positive _ _ => false
  | .positive _ _, .emptyOne => false

def scalarIsEmptyOne : Scalar → Bool
  | .emptyOne => true
  | .positive _ _ => false

/-- Fundamental SFT Fibre theorems re-exported cleanly for FoldProse. -/
theorem partFoldPreimagesExact (p y : Part) :
    foldPart p = y ↔ p = (preimages y).1 ∨ p = (preimages y).2 :=
  exactTwoPreimages p y

theorem scalarCancelSelf (s : Scalar) : SFT.Mathematics.FoldScalar.subtract s s = .emptyOne := by
  cases s with
  | emptyOne => rfl
  | positive o m =>
    cases o with
    | forward =>
      unfold SFT.Mathematics.FoldScalar.subtract SFT.Mathematics.FoldScalar.add
      unfold SFT.Mathematics.FoldScalar.reverse SFT.Mathematics.FoldScalar.opposite
      unfold SFT.Mathematics.FoldScalar.opposed SFT.Mathematics.FoldScalar.leftCross SFT.Mathematics.FoldScalar.rightCross
      dsimp only
      rw [dite_eq_right (Nat.lt_irrefl _), dite_eq_right (Nat.lt_irrefl _)]
    | counter =>
      unfold SFT.Mathematics.FoldScalar.subtract SFT.Mathematics.FoldScalar.add
      unfold SFT.Mathematics.FoldScalar.reverse SFT.Mathematics.FoldScalar.opposite
      unfold SFT.Mathematics.FoldScalar.opposed SFT.Mathematics.FoldScalar.leftCross SFT.Mathematics.FoldScalar.rightCross
      dsimp only
      rw [dite_eq_right (Nat.lt_irrefl _), dite_eq_right (Nat.lt_irrefl _)]

/-! ### 3. Pure Constructive Decimal Rendering & String Helpers -/

def natToDecimalAux : Nat → Nat → List Char → List Char
  | 0, _, acc => acc
  | fuel + 1, n, acc =>
    let d := Char.ofNat (48 + n % 10)
    let q := n / 10
    if q == 0 then d :: acc
    else natToDecimalAux fuel q (d :: acc)

def natToText (n : Nat) : String :=
  if n == 0 then "0"
  else String.ofList (natToDecimalAux (n + 1) n [])

def byteArrayEqLoop (a b : ByteArray) (len : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | fuel + 1, i =>
    if h1 : i < a.size then
      if h2 : i < b.size then
        if (a.get i h1).toNat == (b.get i h2).toNat then
          byteArrayEqLoop a b len fuel (i + 1)
        else false
      else false
    else true

theorem byteArrayEqLoop_refl (a : ByteArray) (len fuel i : Nat) :
    byteArrayEqLoop a a len fuel i = true := by
  induction fuel generalizing i with
  | zero => rfl
  | succ fuel ih =>
    unfold byteArrayEqLoop
    by_cases h1 : i < a.size
    · rw [dite_eq_left h1, dite_eq_left h1]
      have heq : ((a.get i h1).toNat == (a.get i h1).toNat) = true := decide_eq_true rfl
      rw [heq]
      exact ih (i + 1)
    · rw [dite_eq_right h1]

def strApp (a b : String) : String := SFT.Host.Utf8Append.append a b

def strEq (a b : String) : Bool :=
  let ba := a.toByteArray
  let bb := b.toByteArray
  if ba.size == bb.size then byteArrayEqLoop ba bb ba.size ba.size 0
  else false

theorem strEq_refl_val (s : String) : strEq s s = true := by
  unfold strEq
  dsimp only
  have hsz : (s.toByteArray.size == s.toByteArray.size) = true := decide_eq_true rfl
  rw [hsz]
  exact byteArrayEqLoop_refl s.toByteArray s.toByteArray.size s.toByteArray.size 0

def joinPairs : List String → List String
  | [] => []
  | a :: rest =>
    match rest with
    | [] => [a]
    | b :: tail => strApp a b :: joinPairs tail

def textJoinListAux : Nat → List String → String
  | 0, xs =>
    match xs with
    | [] => ""
    | x :: _ => x
  | fuel + 1, xs =>
    match xs with
    | [] => ""
    | x :: rest =>
      match rest with
      | [] => x
      | _ :: _ => textJoinListAux fuel (joinPairs xs)

def textJoinList (xs : List String) : String :=
  textJoinListAux (xs.length + 1) xs

def joinTexts (sep : String) : List String → String
  | [] => ""
  | x :: xs =>
    match xs with
    | [] => x
    | _ :: _ => strApp x (strApp sep (joinTexts sep xs))

/-! ### 4. Unified SFT Runtime Value (`SFTVal`) -/

set_option genInjectivity false in
inductive SFTVal where
  | vCount : Count → SFTVal
  | vPart : Part → SFTVal
  | vRatio : PositiveFraction → SFTVal
  | vScalar : Scalar → SFTVal
  | vBool : Bool → SFTVal
  | vText : String → SFTVal
  | vList : List SFTVal → SFTVal
  | vRecord : String → List (String × SFTVal) → SFTVal
  | vChoice : String → String → List SFTVal → SFTVal

theorem SFTVal.vCount.inj {a b : Count} (h : SFTVal.vCount a = SFTVal.vCount b) : a = b := by
  cases h; rfl

theorem SFTVal.vPart.inj {a b : Part} (h : SFTVal.vPart a = SFTVal.vPart b) : a = b := by
  cases h; rfl

theorem SFTVal.vRatio.inj {a b : PositiveFraction} (h : SFTVal.vRatio a = SFTVal.vRatio b) : a = b := by
  cases h; rfl

theorem SFTVal.vScalar.inj {a b : Scalar} (h : SFTVal.vScalar a = SFTVal.vScalar b) : a = b := by
  cases h; rfl

theorem SFTVal.vBool.inj {a b : Bool} (h : SFTVal.vBool a = SFTVal.vBool b) : a = b := by
  cases h; rfl

theorem SFTVal.vText.inj {a b : String} (h : SFTVal.vText a = SFTVal.vText b) : a = b := by
  cases h; rfl

theorem SFTVal.vList.inj {a b : List SFTVal} (h : SFTVal.vList a = SFTVal.vList b) : a = b := by
  cases h; rfl

theorem SFTVal.vRecord.inj {n1 n2 : String} {f1 f2 : List (String × SFTVal)}
    (h : SFTVal.vRecord n1 f1 = SFTVal.vRecord n2 f2) : n1 = n2 ∧ f1 = f2 := by
  cases h; exact ⟨rfl, rfl⟩

theorem SFTVal.vChoice.inj {c1 c2 v1 v2 : String} {a1 a2 : List SFTVal}
    (h : SFTVal.vChoice c1 v1 a1 = SFTVal.vChoice c2 v2 a2) : c1 = c2 ∧ v1 = v2 ∧ a1 = a2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

mutual
  def valBeq : SFTVal → SFTVal → Bool
    | .vCount a, .vCount b => countBeq a b
    | .vPart a, .vPart b => partBeq a b
    | .vRatio a, .vRatio b => ratioBeq a b
    | .vScalar a, .vScalar b => scalarBeq a b
    | .vBool a, .vBool b => a == b
    | .vText a, .vText b => strEq a b
    | .vList xs, .vList ys => valListBeq xs ys
    | .vRecord n1 f1, .vRecord n2 f2 => strEq n1 n2 && valFieldsBeq f1 f2
    | .vChoice c1 v1 a1, .vChoice c2 v2 a2 => strEq c1 c2 && strEq v1 v2 && valListBeq a1 a2
    | .vCount _, .vPart _ => false
    | .vCount _, .vRatio _ => false
    | .vCount _, .vScalar _ => false
    | .vCount _, .vBool _ => false
    | .vCount _, .vText _ => false
    | .vCount _, .vList _ => false
    | .vCount _, .vRecord _ _ => false
    | .vCount _, .vChoice _ _ _ => false
    | .vPart _, .vCount _ => false
    | .vPart _, .vRatio _ => false
    | .vPart _, .vScalar _ => false
    | .vPart _, .vBool _ => false
    | .vPart _, .vText _ => false
    | .vPart _, .vList _ => false
    | .vPart _, .vRecord _ _ => false
    | .vPart _, .vChoice _ _ _ => false
    | .vRatio _, .vCount _ => false
    | .vRatio _, .vPart _ => false
    | .vRatio _, .vScalar _ => false
    | .vRatio _, .vBool _ => false
    | .vRatio _, .vText _ => false
    | .vRatio _, .vList _ => false
    | .vRatio _, .vRecord _ _ => false
    | .vRatio _, .vChoice _ _ _ => false
    | .vScalar _, .vCount _ => false
    | .vScalar _, .vPart _ => false
    | .vScalar _, .vRatio _ => false
    | .vScalar _, .vBool _ => false
    | .vScalar _, .vText _ => false
    | .vScalar _, .vList _ => false
    | .vScalar _, .vRecord _ _ => false
    | .vScalar _, .vChoice _ _ _ => false
    | .vBool _, .vCount _ => false
    | .vBool _, .vPart _ => false
    | .vBool _, .vRatio _ => false
    | .vBool _, .vScalar _ => false
    | .vBool _, .vText _ => false
    | .vBool _, .vList _ => false
    | .vBool _, .vRecord _ _ => false
    | .vBool _, .vChoice _ _ _ => false
    | .vText _, .vCount _ => false
    | .vText _, .vPart _ => false
    | .vText _, .vRatio _ => false
    | .vText _, .vScalar _ => false
    | .vText _, .vBool _ => false
    | .vText _, .vList _ => false
    | .vText _, .vRecord _ _ => false
    | .vText _, .vChoice _ _ _ => false
    | .vList _, .vCount _ => false
    | .vList _, .vPart _ => false
    | .vList _, .vRatio _ => false
    | .vList _, .vScalar _ => false
    | .vList _, .vBool _ => false
    | .vList _, .vText _ => false
    | .vList _, .vRecord _ _ => false
    | .vList _, .vChoice _ _ _ => false
    | .vRecord _ _, .vCount _ => false
    | .vRecord _ _, .vPart _ => false
    | .vRecord _ _, .vRatio _ => false
    | .vRecord _ _, .vScalar _ => false
    | .vRecord _ _, .vBool _ => false
    | .vRecord _ _, .vText _ => false
    | .vRecord _ _, .vList _ => false
    | .vRecord _ _, .vChoice _ _ _ => false
    | .vChoice _ _ _, .vCount _ => false
    | .vChoice _ _ _, .vPart _ => false
    | .vChoice _ _ _, .vRatio _ => false
    | .vChoice _ _ _, .vScalar _ => false
    | .vChoice _ _ _, .vBool _ => false
    | .vChoice _ _ _, .vText _ => false
    | .vChoice _ _ _, .vList _ => false
    | .vChoice _ _ _, .vRecord _ _ => false

  def valListBeq : List SFTVal → List SFTVal → Bool
    | [], [] => true
    | x :: xs, y :: ys => valBeq x y && valListBeq xs ys
    | [], _ :: _ => false
    | _ :: _, [] => false

  def valFieldsBeq : List (String × SFTVal) → List (String × SFTVal) → Bool
    | [], [] => true
    | (k1, v1) :: xs, (k2, v2) :: ys => strEq k1 k2 && valBeq v1 v2 && valFieldsBeq xs ys
    | [], _ :: _ => false
    | _ :: _, [] => false
end

mutual
  def showVal : SFTVal → String
    | .vCount c => natToText c.val
    | .vPart p => strApp (natToText p.numerator) (strApp "/" (natToText p.denominator))
    | .vRatio r => strApp (natToText r.numerator) (strApp "/" (natToText r.denominator))
    | .vScalar .emptyOne => "empty_one"
    | .vScalar (.positive .forward m) =>
        strApp "forward(" (strApp (natToText m.numerator) (strApp "/" (strApp (natToText m.denominator) ")")))
    | .vScalar (.positive .counter m) =>
        strApp "counter(" (strApp (natToText m.numerator) (strApp "/" (strApp (natToText m.denominator) ")")))
    | .vBool true => "true"
    | .vBool false => "false"
    | .vText s => s
    | .vList xs => strApp "[" (strApp (joinTexts ", " (showValList xs)) "]")
    | .vRecord name fields => strApp name (strApp "{" (strApp (joinTexts ", " (showValFields fields)) "}"))
    | .vChoice _ vname args =>
        match args with
        | [] => vname
        | _ :: _ => strApp vname (strApp "(" (strApp (joinTexts ", " (showValList args)) ")"))

  def showValList : List SFTVal → List String
    | [] => []
    | x :: xs => showVal x :: showValList xs

  def showValFields : List (String × SFTVal) → List String
    | [] => []
    | (k, v) :: xs => strApp k (strApp "=" (showVal v)) :: showValFields xs
end

/-! ### 5. 1-Based List & Text Access (Zero Semantic Zero Indexing) -/

def listGetOneBased {α : Type} : List α → Nat → Option α
  | [], _ => none
  | x :: _, 1 => some x
  | _ :: xs, n + 2 => listGetOneBased xs (n + 1)
  | _ :: _, 0 => none

def listHasOneBased {α : Type} (xs : List α) (pos : Count) : Bool :=
  decide (pos.val ≤ xs.length)

def listSetOneBased {α : Type} : List α → Nat → α → Option (List α)
  | [], _, _ => none
  | _ :: xs, 1, v => some (v :: xs)
  | x :: xs, n + 2, v =>
    match listSetOneBased xs (n + 1) v with
    | none => none
    | some rest => some (x :: rest)
  | _ :: _, 0, _ => none

def listPush {α : Type} (xs : List α) (v : α) : List α := xs ++ [v]

def listPrepend {α : Type} (xs : List α) (v : α) : List α := v :: xs

def listHead {α : Type} : List α → Except String α
  | [] => .error "list_head requires a non-empty list"
  | x :: _ => .ok x

def listTail {α : Type} : List α → Except String (List α)
  | [] => .error "list_tail requires a non-empty list"
  | _ :: xs => .ok xs

def listReverse {α : Type} (xs : List α) : List α := xs.reverse

def extractBytesAux (ba : ByteArray) : Nat → Nat → List UInt8 → List UInt8
  | 0, _, acc => acc.reverse
  | rem + 1, idx, acc =>
    if h : idx < ba.size then
      extractBytesAux ba rem (idx + 1) (ba.get idx h :: acc)
    else acc.reverse

def textHasOneBased (s : String) (pos : Count) : Bool :=
  decide (pos.val ≤ s.toByteArray.size)

def textCharCodeOneBased (s : String) (pos : Count) : Except String Count :=
  let ba := s.toByteArray
  let idx := pos.val - 1
  if h : idx < ba.size then
    match mkCount? (ba.get idx h).toNat with
    | none => .error "NUL byte rejected by SFT positivity constraint"
    | some c => .ok c
  else
    .error "character position out of bounds"

def textSliceOneBased (s : String) (start len : Count) : Except String String :=
  let ba := s.toByteArray
  let idx0 := start.val - 1
  if idx0 + len.val ≤ ba.size then
    let bs := extractBytesAux ba len.val idx0 []
    .ok (String.ofList (SFT.Host.Text.decode len.val bs))
  else
    .error "text slice out of bounds"

def charFromCountGuarded (c : Count) : Except String String :=
  if _h : c.val.isValidChar then
    .ok (String.ofList [Char.ofNat c.val])
  else
    .error "char_from_code requires a valid positive Unicode scalar value"

theorem charFromCountGuarded_surrogate_rejected :
    charFromCountGuarded ⟨55296, by decide⟩ =
    .error "char_from_code requires a valid positive Unicode scalar value" := rfl

theorem charFromCountGuarded_beyond_max_rejected :
    charFromCountGuarded ⟨1114112, by decide⟩ =
    .error "char_from_code requires a valid positive Unicode scalar value" := rfl

theorem charFromCountGuarded_never_nul (c : Count) (s : String)
    (hok : charFromCountGuarded c = .ok s) :
    s = String.ofList [Char.ofNat c.val] ∧ 0 < (Char.ofNat c.val).toNat ∧ (Char.ofNat c.val).toNat = c.val := by
  unfold charFromCountGuarded at hok
  by_cases hv : c.val.isValidChar
  · rw [dite_eq_left hv] at hok
    have hs : String.ofList [Char.ofNat c.val] = s := Except.ok.inj hok
    have hval : (Char.ofNat c.val).toNat = c.val := by
      unfold Char.ofNat Char.toNat
      rw [dite_eq_left hv]
      rfl
    have hpos : 0 < (Char.ofNat c.val).toNat := by
      rw [hval]
      exact c.pos
    exact ⟨hs.symm, hpos, hval⟩
  · rw [dite_eq_right hv] at hok
    cases hok

def lookupField : List (String × SFTVal) → String → Option SFTVal
  | [], _ => none
  | (k, v) :: rest, name => if strEq k name then some v else lookupField rest name

end SFT.Applications.FoldProse.Values
