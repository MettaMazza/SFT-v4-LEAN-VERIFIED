import Init.Data.Rat.Basic
import SFT.Host.RationalArithmetic
import SFT.Host.Utf8Append
import SFT.Host.KernelRepr
open scoped SFT.Host.KernelRepr
open scoped SFT.Host.RationalArithmetic

namespace SFT.MathematicsTranslation.CausalAttentionParts

inductive Orientation where
  | held | returned
  deriving BEq, Repr

private def integerText : Int → String
  | .ofNat n => n.repr
  | .negSucc n => SFT.Host.Utf8Append.append "-" n.succ.repr

private def magnitudeFormat (r : Rat) : Std.Format :=
  let number := integerText r.num
  if r.den = 1 then .text number
  else
    let numerator := SFT.Host.Utf8Append.append "(" number
    let body := SFT.Host.Utf8Append.append numerator " : Rat)/"
    .text (SFT.Host.Utf8Append.append body r.den.repr)

section
local instance : Repr Rat := ⟨fun r _ => magnitudeFormat r⟩

set_option genInjectivity false in
inductive Part where
  | absent
  | present (direction : Orientation) (magnitude : Rat)
  deriving Repr

theorem _root_.SFT.MathematicsTranslation.CausalAttentionParts.Part.present.inj : ∀ {direction : SFT.MathematicsTranslation.CausalAttentionParts.Orientation} {magnitude : Rat}
  {direction_1 : SFT.MathematicsTranslation.CausalAttentionParts.Orientation} {magnitude_1 : Rat},
  SFT.MathematicsTranslation.CausalAttentionParts.Part.present direction magnitude =
      SFT.MathematicsTranslation.CausalAttentionParts.Part.present direction_1 magnitude_1 →
    direction = direction_1 ∧ magnitude = magnitude_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.CausalAttentionParts.Part.present.inj_iff : ∀ (direction : SFT.MathematicsTranslation.CausalAttentionParts.Orientation) (magnitude : Rat)
  (direction_1 : SFT.MathematicsTranslation.CausalAttentionParts.Orientation) (magnitude_1 : Rat),
  SFT.MathematicsTranslation.CausalAttentionParts.Part.present direction magnitude =
      SFT.MathematicsTranslation.CausalAttentionParts.Part.present direction_1 magnitude_1 ↔
    direction = direction_1 ∧ magnitude = magnitude_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.CausalAttentionParts.Part.present.inj
  · rintro ⟨rfl, rfl⟩
    rfl
end

instance : BEq Part where
  beq l r :=
    match l with
    | .absent => match r with
      | .absent => true
      | .present _ _ => false
    | .present a x => match r with
      | .absent => false
      | .present b y => a == b && x == y

def oriented (dir : Orientation) (m : Rat) : Option Part :=
  if m > 0 then some (.present dir m) else none

def opposite : Part → Part
  | .absent => .absent
  | .present .held m => .present .returned m
  | .present .returned m => .present .held m

def join : Part → Part → Part
  | .absent, r => r
  | l, .absent => l
  | .present a x, .present b y =>
    if a == b then .present a (x+y)
    else if x == y then .absent
    else if x > y then .present a (x-y) else .present b (y-x)

def scale (v : Part) (m : Rat) : Option Part :=
  if m ≤ 0 then none else
    match v with
    | .absent => some .absent
    | .present a x => oriented a (x*m)

def product : Part → Part → Part
  | .absent, _ => .absent
  | .present a x, r => match r with
    | .absent => .absent
    | .present b y => .present (if a == b then .held else .returned) (x*y)

def less (l r : Part) : Bool :=
  match l with
  | .absent => match r with
    | .absent => false
    | .present b _ => b == .held
  | .present a x => match r with
    | .absent => a == .returned
    | .present b y => match a with
      | .returned => match b with
        | .returned => decide (x > y)
        | .held => true
      | .held => match b with
        | .returned => false
        | .held => decide (x < y)

def partition (scores : List Part) : Option (List Rat) := do
  let first ← scores.head?
  let least := scores.tail.foldl (fun a b => if less b a then b else a) first
  let masses ← scores.mapM fun s =>
    match join s (opposite least) with
    | .absent => some (1 : Rat)
    | .present .held m => some (1+m)
    | .present .returned _ => none
  let whole := masses.foldl (·+·) 0
  let weights := masses.map (· / whole)
  guard (weights.foldl (·+·) 0 == 1)
  return weights

def weightedJoin (values : List Part) (weights : List Rat) : Option Part := do
  guard (!values.isEmpty && values.length == weights.length)
  (values.zip weights).foldlM (fun total (v,w) => do return join total (← scale v w)) .absent

def normalize (values : List Part) : Option (List Part) := do
  guard (!values.isEmpty)
  let share : Rat := 1 / values.length
  let mean ← values.foldlM (fun total v => do return join total (← scale v share)) Part.absent
  let departures := values.map fun v => join v (opposite mean)
  let magnitudes := departures.filterMap fun v =>
    match v with | .absent => none | .present _ m => some m
  if magnitudes.isEmpty then return values.map fun _ => Part.absent
  let multiplier : Rat := values.length / magnitudes.foldl (·+·) 0
  departures.mapM fun v => if v == .absent then some .absent else scale v multiplier

def gate : Part → Option Part
  | .absent => some .absent
  | .present dir m => do
    let whole := 2+m
    let held := (1+m)/whole
    let returned := 1/whole
    guard (held+returned == 1)
    scale (.present dir m) (if dir == .held then held else returned)

set_option genInjectivity false in
structure Row where
  target : Nat
  sourcePositions : List Nat
  scores : List Part
  weights : List Rat
  output : Part

theorem Row.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Row.mk x0 x1 x2 x3 x4 = Row.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Row.mk x0 x1 x2 x3 x4 = Row.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def causalAttention (tokens : List Part) : Option (List Row) := do
  guard (!tokens.isEmpty)
  tokens.zipIdx.mapM fun (query,target) => do
    let positions := List.range (target+1)
    let keys := tokens.take (target+1)
    let scores := keys.map (product query)
    let weights ← partition scores
    let out ← weightedJoin keys weights
    return ⟨target,positions,scores,weights,out⟩

def witnesses : Option (List Bool) := do
  let base ← causalAttention [.present .held 1]
  let initial := [Part.present .held 1, .present .returned (1/2)]
  let appended := initial ++ [.present .held (3/2)]
  let pre ← causalAttention initial
  let post ← causalAttention appended
  let other ← causalAttention (appended.map opposite)
  let heads := (post.zip other).map fun (l,r) => [l.output,r.output]
  let last ← heads.getLast?
  let normalized ← normalize last
  let gated ← normalized.mapM gate
  let residual := (last.zip gated).map fun (l,r) => join l r
  let first ← base.head?
  return [first.sourcePositions == [0] && first.weights == [1],
    pre.map Row.output == (post.take pre.length).map Row.output,
    post.all (fun r => r.sourcePositions == List.range (r.target+1)),
    post.all (fun r => r.weights.foldl (·+·) 0 == 1),
    heads.length == appended.length && heads.all (fun r => r.length == 2),
    normalized.length == gated.length && gated.length == residual.length && residual.length == 2,
    gate .absent == some .absent]

end SFT.MathematicsTranslation.CausalAttentionParts
