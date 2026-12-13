import SFT.Chemistry.CoordinationIsomerismWitnesses
namespace SFT.Chemistry.LigandStateSplitting
open SFT.Host SFT.Physics.CapabilityValues CoordinationIsomerism
set_option genInjectivity false in
structure Support where
 identity : HeldLabel
 kind : HeldLabel
 firstAxis : PositiveCount
 secondAxis : PositiveCount

theorem Support.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Support.mk x0 x1 x2 x3 = Support.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Support.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Support.mk x0 x1 x2 x3 = Support.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Support.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def sameSupport (a b : Support) : Bool :=
 Text.equal a.identity.family b.identity.family && Text.equal a.identity.label b.identity.label &&
 Text.equal a.kind.family b.kind.family && Text.equal a.kind.label b.kind.label &&
 a.firstAxis.value==b.firstAxis.value && a.secondAxis.value==b.secondAxis.value
def distinctSupports : List Support → Bool
 | [] => true
 | first::rest => !(rest.any (sameSupport first)) && distinctSupports rest
def support (identity kind : HeldLabel) (first second : PositiveCount) : Except String Support := do
 if !Text.equal identity.family "rank-two-state-support" then
  throw "rank-two support requires a retained identity"
 if !Text.equal kind.family "rank-two-support-kind" ||
  !(Text.equal kind.label "held-axis-contrast" || Text.equal kind.label "boundary-axis-pair") then
  throw "rank-two support requires a generated kind"
 if first.value >= second.value || second.value > 3 then
  throw "rank-two support axes must be one generated pair in rank three"
 return ⟨identity,kind,first,second⟩
def generated : Except String (List Support) := do
 let make := fun (kind stem : String) (pair : Nat × Nat) => do
  support (← heldLabel "rank-two-state-support" (Text.intercalate "-" [stem,toString pair.1,toString pair.2]))
   (← heldLabel "rank-two-support-kind" kind) (← count pair.1) (← count pair.2)
 let contrasts ← [(1,2),(2,3)].mapM (make "held-axis-contrast" "held-contrast")
 let pairs ← [(1,2),(1,3),(2,3)].mapM (make "boundary-axis-pair" "boundary-pair")
 let result := contrasts++pairs
 let identities := result.map Support.identity
 let unique := identities.foldl (fun seen h => if seen.any (fun k => Text.equal h.family k.family && Text.equal h.label k.label) then seen else seen++[h]) []
 if result.length != 5 || unique.length != 5 then
  throw "generator three and boundary rank two must produce five supports"
 return result
set_option genInjectivity false in
structure Geometry where
 centre : HeldLabel
 words : List (List Cell)

theorem Geometry.mk.inj {x0 x1 y0 y1} (h : Geometry.mk x0 x1 = Geometry.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Geometry.mk.inj_iff {x0 x1 y0 y1} : Geometry.mk x0 x1 = Geometry.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Geometry.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def sameWord := CoordinationIsomerismWitnesses.sameList CoordinationIsomerismWitnesses.sameCell
def distinctWords : List (List Cell) → Bool
 | [] => true
 | first::rest => !(rest.any (sameWord first)) && distinctWords rest
def geometry (centre : HeldLabel) (words : List (List Cell)) : Except String Geometry := do
 if !Text.equal centre.family "coordination-central-occurrence" then
  throw "ligand interaction requires one retained centre"
 if words.isEmpty then throw "ligand interaction geometry requires positive attached support"
 if !distinctWords words then throw "every attached ligand occurrence requires a distinct orientation word"
 let _ ← words.mapM fun word => do
  if word.length != 3 || word.all emptyCell then throw "each ligand requires a nonempty three-axis word"
  if !(word.all validCell) then throw "orientation admits only the two forced Fold fibres"
  pure ()
 return ⟨centre,words⟩
set_option genInjectivity false in
inductive Rank where
 | absent
 | positive (value : PositiveCount)

theorem _root_.SFT.Chemistry.LigandStateSplitting.Rank.positive.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.LigandStateSplitting.Rank.positive value = SFT.Chemistry.LigandStateSplitting.Rank.positive value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.LigandStateSplitting.Rank.positive.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.LigandStateSplitting.Rank.positive value = SFT.Chemistry.LigandStateSplitting.Rank.positive value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.LigandStateSplitting.Rank.positive.inj
  · rintro rfl
    rfl
def rankNumber : Rank → Nat
 | .absent => 0
 | .positive n => n.value
def presentAt (word : List Cell) (n : Nat) : Bool :=
 match MolecularGraphEnumeration.atIndex word n with
 | some cell => !emptyCell cell
 | none => false
def interactionRank (s : Support) (g : Geometry) : Rank :=
 let matchingWords := g.words.filter fun word =>
  let first := presentAt word (s.firstAxis.value-1)
  let second := presentAt word (s.secondAxis.value-1)
  if Text.equal s.kind.label "held-axis-contrast" then first != second else first && second
 if h : 0 < matchingWords.length then .positive ⟨matchingWords.length,h⟩ else .absent
set_option genInjectivity false in
structure Level where
 rank : Rank
 members : List Support

theorem Level.mk.inj {x0 x1 y0 y1} (h : Level.mk x0 x1 = Level.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Level.mk.inj_iff {x0 x1 y0 y1} : Level.mk x0 x1 = Level.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Level.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def level (rank : Rank) (members : List Support) : Except String Level := do
 if members.isEmpty || !distinctSupports members then
  throw "a split level requires positive distinct member support"
 return ⟨rank,members⟩
def addSupport (s : Support) (rank : Rank) : List Level → List Level
 | [] => [⟨rank,[s]⟩]
 | level::rest => if rankNumber rank==rankNumber level.rank then
   ⟨rank,level.members++[s]⟩::rest else level::addSupport s rank rest
def insertLevel (value : Level) : List Level → List Level
 | [] => [value]
 | first::rest => if rankNumber value.rank <= rankNumber first.rank then value::first::rest
   else first::insertLevel value rest
def sortedLevels : List Level → List Level
 | [] => []
 | first::rest => insertLevel first (sortedLevels rest)
set_option genInjectivity false in
structure Part where
 numerator : PositiveCount
 denominator : PositiveCount
 throughOne : numerator.value ≤ denominator.value

theorem _root_.SFT.Chemistry.LigandStateSplitting.Part.mk.inj : ∀ {numerator denominator : SFT.Physics.CapabilityValues.PositiveCount}
  {throughOne :
    SFT.Physics.CapabilityValues.PositiveCount.value numerator ≤
      SFT.Physics.CapabilityValues.PositiveCount.value denominator}
  {numerator_1 denominator_1 : SFT.Physics.CapabilityValues.PositiveCount}
  {throughOne_1 :
    SFT.Physics.CapabilityValues.PositiveCount.value numerator_1 ≤
      SFT.Physics.CapabilityValues.PositiveCount.value denominator_1},
  SFT.Chemistry.LigandStateSplitting.Part.mk numerator denominator throughOne =
      SFT.Chemistry.LigandStateSplitting.Part.mk numerator_1 denominator_1 throughOne_1 →
    numerator = numerator_1 ∧ denominator = denominator_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.LigandStateSplitting.Part.mk.inj_iff : ∀ (numerator denominator : SFT.Physics.CapabilityValues.PositiveCount)
  (throughOne :
    SFT.Physics.CapabilityValues.PositiveCount.value numerator ≤
      SFT.Physics.CapabilityValues.PositiveCount.value denominator)
  (numerator_1 denominator_1 : SFT.Physics.CapabilityValues.PositiveCount)
  (throughOne_1 :
    SFT.Physics.CapabilityValues.PositiveCount.value numerator_1 ≤
      SFT.Physics.CapabilityValues.PositiveCount.value denominator_1),
  SFT.Chemistry.LigandStateSplitting.Part.mk numerator denominator throughOne =
      SFT.Chemistry.LigandStateSplitting.Part.mk numerator_1 denominator_1 throughOne_1 ↔
    numerator = numerator_1 ∧ denominator = denominator_1 := by
  intros
  constructor
  · exact SFT.Chemistry.LigandStateSplitting.Part.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl
def part (n d : Nat) : Except String Part := do
 if h : 0<n ∧ 0<d ∧ n≤d then
  let factor := Nat.gcd n d
  let numerator ← count (n/factor)
  let denominator ← count (d/factor)
  if h' : numerator.value≤denominator.value then return ⟨numerator,denominator,h'⟩
  else throw "an SFT part must lie in the exact positive domain through the One"
 else throw "an SFT part must lie in the exact positive domain through the One"
set_option genInjectivity false in
inductive Distance where
 | absent
 | part (value : Part)

theorem _root_.SFT.Chemistry.LigandStateSplitting.Distance.part.inj : ∀ {value value_1 : SFT.Chemistry.LigandStateSplitting.Part},
  SFT.Chemistry.LigandStateSplitting.Distance.part value = SFT.Chemistry.LigandStateSplitting.Distance.part value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.LigandStateSplitting.Distance.part.inj_iff : ∀ (value value_1 : SFT.Chemistry.LigandStateSplitting.Part),
  SFT.Chemistry.LigandStateSplitting.Distance.part value = SFT.Chemistry.LigandStateSplitting.Distance.part value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.LigandStateSplitting.Distance.part.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure Splitting where
 centre : HeldLabel
 unperturbed : PositiveCount
 levels : List Level
 separations : List Part
 lower : Distance
 upper : Distance
 completeMemberPreservation : Bool

theorem Splitting.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Splitting.mk x0 x1 x2 x3 x4 x5 x6 = Splitting.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Splitting.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Splitting.mk x0 x1 x2 x3 x4 x5 x6 = Splitting.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Splitting.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def splitting (centre : HeldLabel) (unperturbed : PositiveCount) (levels : List Level)
 (separations : List Part) (lower upper : Distance) (preserved : Bool) : Except String Splitting := do
 if levels.isEmpty then throw "splitting requires at least one retained level"
 if (levels.map (fun l => l.members.length)).foldl Nat.add 0 != unperturbed.value then
  throw "splitting must preserve every unperturbed component"
 if separations.length+1 != levels.length then
  throw "every adjacent split pair requires one exact separation"
 let binary := levels.length==2
 if binary then
  match lower,upper with
  | .part low,.part high =>
   let lowWidth := (levels.headD ⟨.absent,[]⟩).members.length
   let highWidth := ((levels.drop 1).headD ⟨.absent,[]⟩).members.length
   if lowWidth*low.numerator.value*high.denominator.value != highWidth*high.numerator.value*low.denominator.value then
    throw "two-level splitting must preserve the unsplit balance exactly"
  | .absent,.absent | .absent,.part _ | .part _,.absent =>
   throw "a two-level split requires both positive balance distances"
 else
  match lower,upper with
  | .absent,.absent => pure ()
  | .part _,.absent | .absent,.part _ | .part _,.part _ =>
   throw "non-binary splitting retains no invented pair-balance distance"
 return ⟨centre,unperturbed,levels,separations,lower,upper,preserved⟩
def adjacent (width : Nat) : List Level → Except String (List Part)
 | [] | [_] => pure []
 | first::second::rest => do
  let gap ← part (rankNumber second.rank-rankNumber first.rank) width
  return gap::(← adjacent width (second::rest))
def forced (g : Geometry) : Except String Splitting := do
 let supports ← generated
 let grouped := sortedLevels (supports.foldl (fun groups s => addSupport s (interactionRank s g) groups) [])
 let levels ← grouped.mapM (fun row => level row.rank row.members)
 let separations ← adjacent g.words.length levels
 let (lower,upper) ← (match levels with
  | [] => pure (.absent,.absent)
  | a::tail => match tail with
   | [] => pure (.absent,.absent)
   | b::rest => match rest with
    | _::_ => pure (.absent,.absent)
    | [] => do
     let total := a.members.length+b.members.length
     pure (Distance.part (← part b.members.length total),Distance.part (← part a.members.length total)))
 let members := levels.flatMap Level.members
 splitting g.centre (← count supports.length) levels separations lower upper (
  members.length==supports.length && supports.all (fun s => members.any (sameSupport s)) &&
   members.all (fun s => supports.any (sameSupport s)))
def removed (centre : HeldLabel) : Except String Splitting := do
 let supports ← generated
 splitting centre ⟨5,by decide⟩ [← level .absent supports] [] .absent .absent true
def fibre (name : String) : Except String Cell := do
 return .held (← heldLabel "fold-orientation-fibre" name)
def six : Except String Geometry := do
 let one ← fibre "fibre-one"
 let two ← fibre "fibre-two"
 let empty := Cell.empty "empty-One"
 geometry (← heldLabel "coordination-central-occurrence" "six-direct-axis-centre")
  [[one,empty,empty],[two,empty,empty],[empty,one,empty],[empty,two,empty],[empty,empty,one],[empty,empty,two]]
def four : Except String Geometry := do
 let one ← fibre "fibre-one"
 let two ← fibre "fibre-two"
 geometry (← heldLabel "coordination-central-occurrence" "four-complete-axis-centre")
  [[one,one,one],[one,two,two],[two,one,two],[two,two,one]]
def widths (r : Except String Splitting) : List Nat :=
 match r with | .error _ => [] | .ok s => s.levels.map (fun level => level.members.length)
def sixResult : Except String Splitting := do forced (← six)
def fourResult : Except String Splitting := do forced (← four)
theorem sixMultiplicities : widths sixResult = [3,2] := by decide
theorem fourMultiplicities : widths fourResult = [2,3] := by decide
end SFT.Chemistry.LigandStateSplitting
