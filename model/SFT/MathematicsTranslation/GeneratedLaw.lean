import SFT.Host.KernelRepr
import Std
import SFT.Host.Utf8Append
import SFT.Host.ListIteration
import SFT.Host.CollectionOperations

open scoped SFT.Host.KernelRepr SFT.Host.ListIteration
set_option backward.match.sparseCases false

namespace SFT.MathematicsTranslation

set_option genInjectivity false in
structure Choice where
  name : String
  admitted : Bool
  reason : String
deriving Repr, BEq

theorem Choice.mk.inj {x0 x1 x2 y0 y1 y2} (h : Choice.mk x0 x1 x2 = Choice.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Choice.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Choice.mk x0 x1 x2 = Choice.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Choice.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Dimension where
  key : String
  question : String
  choices : List Choice
deriving Repr, BEq

theorem Dimension.mk.inj {x0 x1 x2 y0 y1 y2} (h : Dimension.mk x0 x1 x2 = Dimension.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Dimension.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Dimension.mk x0 x1 x2 = Dimension.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Dimension.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Witness where
  name : String
  statement : String
  passed : Bool
deriving Repr, BEq

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure LawSpec where
  claimId : String
  title : String
  statement : String
  dependencies : List String
  generationRule : String
  grammarBoundary : String
  dimensions : List Dimension
  exactResult : String
  laws : List String
  inductionBase : String
  inductionStep : String
  boundaryExclusions : List String
  witnesses : List Witness
  why : String
  derivation : String
  check : String
  limitations : String
  correspondenceTerms : List String
deriving Repr, BEq

theorem LawSpec.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} (h : LawSpec.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = LawSpec.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem LawSpec.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} : LawSpec.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = LawSpec.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  constructor
  · exact LawSpec.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩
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
    cases h11
    cases h12
    cases h13
    cases h14
    cases h15
    cases h16
    cases h17
    rfl


def binaryDimension (key question rejectedName rejectedReason admittedName admittedReason : String) : Dimension :=
  ⟨key, question, [⟨rejectedName,false,rejectedReason⟩,⟨admittedName,true,admittedReason⟩]⟩

private def joinStrings (separator : String) : List String → String
  | [] => ""
  | first :: rest => rest.foldl (fun acc s =>
      SFT.Host.Utf8Append.append (SFT.Host.Utf8Append.append acc separator) s) first

def Dimension.admittedChoice (d : Dimension) : Except String Choice :=
  match d.choices.filter Choice.admitted with
  | [c] => .ok c
  | _ => .error (joinStrings "" ["dimension ", d.key, " must have exactly one admitted choice"])

def LawSpec.validate (s : LawSpec) : Except String Unit := do
  unless SFT.Host.CollectionOperations.startsWith s.claimId "SFT-MATH-" do throw "mathematics claim identity is invalid"
  if s.dependencies.isEmpty || s.dimensions.isEmpty || s.witnesses.isEmpty then
    throw "mathematics law lacks dependencies, dimensions or witnesses"
  let keys := s.dimensions.map Dimension.key
  unless keys.eraseDups.length == keys.length do throw "mathematics law contains duplicate dimensions"
  for d in s.dimensions do
    if d.choices.length < 2 then throw (joinStrings "" ["dimension ", d.key, " has no generated alternative"])
    let _ ← d.admittedChoice
  let failed := s.witnesses.filter fun w => !w.passed
  unless failed.isEmpty do
    throw (SFT.Host.Utf8Append.append "mathematics operational witness failed: " (joinStrings ", " (failed.map Witness.name)))

abbrev Coordinates := List (String × String)

def product : List Dimension → List Coordinates
  | [] => [[]]
  | d :: ds =>
    let rest := product ds
    d.choices.flatMap fun c => rest.map fun cs => (d.key,c.name) :: cs

def identityOf (cs : Coordinates) := joinStrings "__" (cs.map Prod.snd)

theorem identityOf_single (x : String × String) : identityOf [x] = x.2 := rfl

section
local infixl:65 " ++ₛ " => SFT.Host.Utf8Append.append
private theorem listAssoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  induction a with
  | nil => rfl
  | cons x _ ih => exact congrArg (x :: ·) ih

private theorem assocBytes (a b c : String) : (a ++ₛ b) ++ₛ c = a ++ₛ (b ++ₛ c) := by
  have extBytes (x y : String) (h : x.toByteArray = y.toByteArray) : x = y := by
    cases x
    cases y
    cases h
    rfl
  apply extBytes
  apply congrArg (fun xs : List UInt8 => ByteArray.mk (Array.mk xs))
  exact listAssoc a.toByteArray.data.toList b.toByteArray.data.toList c.toByteArray.data.toList

theorem identityOf_cons_cons (x y : String × String) (ys : Coordinates) :
    identityOf (x :: y :: ys) = (x.2 ++ₛ "__") ++ₛ identityOf (y :: ys) := by
  let step := fun (acc s : String) => (acc ++ₛ "__") ++ₛ s
  have prefixFold (a b : String) (tail : List String) :
      tail.foldl step (a ++ₛ b) = a ++ₛ tail.foldl step b := by
    induction tail generalizing b with
    | nil => rfl
    | cons z zs ih =>
      change zs.foldl step (((a ++ₛ b) ++ₛ "__") ++ₛ z) = a ++ₛ zs.foldl step ((b ++ₛ "__") ++ₛ z)
      rw [assocBytes a b "__", assocBytes a (b ++ₛ "__") z]
      exact ih _
  exact prefixFold (x.2 ++ₛ "__") y.2 (ys.map Prod.snd)


end

set_option genInjectivity false in
structure Candidate where
  candidateId : String
  coordinates : Coordinates
  exactForm : String
deriving Repr, BEq

theorem Candidate.mk.inj {x0 x1 x2 y0 y1 y2} (h : Candidate.mk x0 x1 x2 = Candidate.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Candidate.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Candidate.mk x0 x1 x2 = Candidate.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Candidate.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def candidateOf (cs : Coordinates) : Candidate :=
  ⟨identityOf cs, cs, joinStrings "; " (cs.map fun p => joinStrings "" [p.1, "=", p.2])⟩

def candidateRecords (s : LawSpec) : Except String (List Candidate) := do
  s.validate
  return (product s.dimensions).map candidateOf

def admittedCoordinates (ds : List Dimension) : Except String Coordinates :=
  ds.mapM fun d => do return (d.key,(← d.admittedChoice).name)

def survivorId (s : LawSpec) : Except String String := do
  return identityOf (← admittedCoordinates s.dimensions)

def decisionReason (s : LawSpec) (r : Candidate) : Except String String := do
  for d in s.dimensions do
    let some (_,selected) := r.coordinates.reverse.find? (fun p => p.1 == d.key)
      | throw (SFT.Host.Utf8Append.append "missing coordinate " d.key)
    if selected != (← d.admittedChoice).name then
      let some c := d.choices.find? (fun c => c.name == selected)
        | throw (SFT.Host.Utf8Append.append "unknown choice " selected)
      return c.reason
  return s.exactResult

private theorem splitAppend {α : Type} {x : α} (as bs : List α)
    (h : x ∈ as ++ bs) : x ∈ as ∨ x ∈ bs := by
  induction as with
  | nil => exact Or.inr h
  | cons a as ih =>
    cases h with
    | head => exact Or.inl (.head _)
    | tail _ h =>
      cases ih h with
      | inl ha => exact Or.inl (.tail _ ha)
      | inr hb => exact Or.inr hb

private theorem mapMember {α β : Type} (f : α → β) (as : List α) (y : β) :
    y ∈ as.map f ↔ ∃ x ∈ as, f x = y := by
  induction as with
  | nil => exact ⟨(fun h => nomatch h), (fun ⟨_,h,_⟩ => nomatch h)⟩
  | cons a as ih =>
    constructor
    · intro h
      cases h with
      | head => exact ⟨a,.head _,rfl⟩
      | tail _ h =>
        obtain ⟨x,hx,e⟩ := ih.mp h
        exact ⟨x,.tail _ hx,e⟩
    · intro ⟨x,hx,e⟩
      cases hx with
      | head => exact e ▸ List.Mem.head _
      | tail _ h => exact .tail _ (ih.mpr ⟨x,h,e⟩)

private theorem flatMember {α β : Type} (f : α → List β) (as : List α) (y : β) :
    y ∈ as.flatMap f ↔ ∃ x ∈ as, y ∈ f x := by
  induction as with
  | nil => exact ⟨(fun h => nomatch h), (fun ⟨_,h,_⟩ => nomatch h)⟩
  | cons a as ih =>
    constructor
    · intro h
      cases splitAppend (f a) (as.flatMap f) h with
      | inl ha => exact ⟨a,.head _,ha⟩
      | inr ht =>
        obtain ⟨x,hx,hy⟩ := ih.mp ht
        exact ⟨x,.tail _ hx,hy⟩
    · intro ⟨x,hx,hy⟩
      cases hx with
      | head => exact List.mem_append_left _ hy
      | tail _ h => exact List.mem_append_right _ (ih.mpr ⟨x,h,hy⟩)

-- Exhaustion concerns coordinates. Joined identifiers require their own collision test.
theorem product_cons_mem (d : Dimension) (ds : List Dimension) (xs : Coordinates) :
    xs ∈ product (d :: ds) ↔
      ∃ c ∈ d.choices, ∃ ys ∈ product ds, (d.key,c.name) :: ys = xs := by
  constructor
  · intro h
    obtain ⟨c,hc,hy⟩ := (flatMember _ _ _).mp h
    exact ⟨c,hc,(mapMember _ _ _).mp hy⟩
  · intro ⟨c,hc,hy⟩
    exact (flatMember _ _ _).mpr ⟨c,hc,(mapMember _ _ _).mpr hy⟩

def collisionFree (rs : List Candidate) : Bool :=
  (rs.map Candidate.candidateId).eraseDups.length == rs.length

def artifactPass (rs : List Candidate) (id : String) : Bool :=
  (rs.filter fun r => r.candidateId == id).length == 1 && collisionFree rs

def boundaryPass (s : LawSpec) : Bool :=
  !s.boundaryExclusions.isEmpty && s.witnesses.all Witness.passed

end SFT.MathematicsTranslation
