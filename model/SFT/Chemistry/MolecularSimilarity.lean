import SFT.Chemistry.MolecularGraphIsomorphism
namespace SFT.Chemistry.MolecularSimilarity
open SFT.Host MolecularGraphCarrier MolecularGraphEnumeration
set_option genInjectivity false in
inductive Kind where
 | atom (label : List String)
 | bond (left right : List String) (order : Nat)

theorem _root_.SFT.Chemistry.MolecularSimilarity.Kind.atom.inj : ∀ {label label_1 : List String},
  SFT.Chemistry.MolecularSimilarity.Kind.atom label = SFT.Chemistry.MolecularSimilarity.Kind.atom label_1 →
    label = label_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.MolecularSimilarity.Kind.atom.inj_iff : ∀ (label label_1 : List String),
  SFT.Chemistry.MolecularSimilarity.Kind.atom label = SFT.Chemistry.MolecularSimilarity.Kind.atom label_1 ↔
    label = label_1 := by
  intros
  constructor
  · exact SFT.Chemistry.MolecularSimilarity.Kind.atom.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.MolecularSimilarity.Kind.bond.inj : ∀ {left right : List String} {order : Nat} {left_1 right_1 : List String} {order_1 : Nat},
  SFT.Chemistry.MolecularSimilarity.Kind.bond left right order =
      SFT.Chemistry.MolecularSimilarity.Kind.bond left_1 right_1 order_1 →
    left = left_1 ∧ right = right_1 ∧ order = order_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.MolecularSimilarity.Kind.bond.inj_iff : ∀ (left right : List String) (order : Nat) (left_1 right_1 : List String) (order_1 : Nat),
  SFT.Chemistry.MolecularSimilarity.Kind.bond left right order =
      SFT.Chemistry.MolecularSimilarity.Kind.bond left_1 right_1 order_1 ↔
    left = left_1 ∧ right = right_1 ∧ order = order_1 := by
  intros
  constructor
  · exact SFT.Chemistry.MolecularSimilarity.Kind.bond.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl
def labelsEqual : List String → List String → Bool
 | [],[]=>true
 | a::xs,b::ys=>Text.equal a b && labelsEqual xs ys
 | [],_::_ | _::_,[]=>false
def kindEqual : Kind → Kind → Bool
 | .atom a,.atom b=>labelsEqual a b
 | .bond a b n,.bond c d m=>labelsEqual a c && labelsEqual b d && n==m
 | .atom _,.bond _ _ _ | .bond _ _ _,.atom _=>false
def contains (item : Kind) (items : List Kind) : Bool := items.any (kindEqual item)
def unique : List Kind → List Kind
 | []=>[]
 | first::rest=>if contains first rest then unique rest else first::unique rest
def atomKinds (g : Graph) : List Kind := unique (g.atoms.map fun a=>.atom (atomLabel a))
def bondKinds (g : Graph) : Except String (List Kind) := do
 let rows ← g.bonds.mapM fun b=>do
  let left ← match atIndex g.atoms (b.left.value-1) with
   | none=>throw "tuple index out of range"
   | some a=>pure a
  let right ← match atIndex g.atoms (b.right.value-1) with
   | none=>throw "tuple index out of range"
   | some a=>pure a
  pure (Kind.bond (atomLabel left) (atomLabel right) b.order.value)
 pure (unique rows)
def intersection (left right : List Kind) : List Kind := left.filter (fun k=>contains k right)
def difference (left right : List Kind) : List Kind := left.filter (fun k=>!contains k right)
def exactOrEmpty : Nat → Support
 | 0=>structuralAbsence
 | n+1=>.count ⟨n+1,Nat.zero_lt_succ n⟩
set_option genInjectivity false in
structure Vector where
 sharedAtomKinds : Support
 sharedBondKinds : Support
 leftOnlyKinds : Support
 rightOnlyKinds : Support
 exactIdentity : Bool

theorem Vector.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Vector.mk x0 x1 x2 x3 x4 = Vector.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Vector.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Vector.mk x0 x1 x2 x3 x4 = Vector.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Vector.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def assemble (la lb ra rb : List Kind) (identity : Bool) : Vector :=
 ⟨exactOrEmpty (intersection la ra).length,exactOrEmpty (intersection lb rb).length,
 exactOrEmpty (difference (unique (la++lb)) (unique (ra++rb))).length,
 exactOrEmpty (difference (unique (ra++rb)) (unique (la++lb))).length,identity⟩
def exactSimilarityVector (left right : Graph) : Except String Vector := do
 let lb ← bondKinds left
 let rb ← bondKinds right
 let identity ← MolecularGraphRuntime.graphIsomorphic left right
 pure (assemble (atomKinds left) lb (atomKinds right) rb identity)
private theorem andParts (a b : Bool) (h : (a && b)=true) : a=true ∧ b=true := by
 cases a <;> cases b <;> cases h <;> exact ⟨rfl,rfl⟩
theorem labelsEqualSound (xs ys : List String) (h : labelsEqual xs ys=true) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons y ys=>cases h
 | cons x xs ih=>cases ys with
   | nil=>cases h
   | cons y ys=>
    have p:=andParts _ _ h
    have first:=MolecularGraphWordOrder.textEqualSound _ _ p.1
    have rest:=ih ys p.2
    cases first; cases rest; rfl
theorem labelsEqualReflexive (xs : List String) : labelsEqual xs xs=true := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>change (Text.equal x x && labelsEqual xs xs)=true
                 rw [MolecularGraphWordOrder.textEqualReflexive,ih]; rfl
theorem kindEqualSound (x y : Kind) (h : kindEqual x y=true) : x=y := by
 cases x with
 | atom a=>cases y with
   | atom b=>exact congrArg Kind.atom (labelsEqualSound a b h)
   | bond c d n=>cases h
 | bond a b n=>cases y with
   | atom c=>cases h
   | bond c d m=>
    have p:=andParts _ _ h
    have q:=andParts _ _ p.1
    have left:=labelsEqualSound _ _ q.1
    have right:=labelsEqualSound _ _ q.2
    have order:=Nat.eq_of_beq_eq_true p.2
    cases left; cases right; cases order; rfl
theorem kindEqualReflexive (x : Kind) : kindEqual x x=true := by
 cases x with
 | atom a=>exact labelsEqualReflexive a
 | bond a b n=>
  change (labelsEqual a a && labelsEqual b b && (n==n))=true
  rw [labelsEqualReflexive,labelsEqualReflexive]
  exact decide_eq_true rfl
theorem containsExact (x : Kind) (xs : List Kind) : contains x xs=true ↔ x∈xs := by
 induction xs with
 | nil=>constructor <;> intro h <;> cases h
 | cons y ys ih=>
  change (kindEqual x y || contains x ys)=true ↔ x∈y::ys
  constructor
  · intro h
    cases first:kindEqual x y with
    | true=>have same:=kindEqualSound x y first; cases same; exact .head _
    | false=>rw [first] at h; exact .tail _ (ih.mp h)
  · intro h
    cases h with
    | head=>rw [kindEqualReflexive]; rfl
    | tail _ h=>rw [ih.mpr h]; cases kindEqual x y <;> rfl
theorem uniqueExact (xs : List Kind) (x : Kind) : x∈unique xs ↔ x∈xs := by
 induction xs with
 | nil=>constructor <;> intro h <;> cases h
 | cons a xs ih=>
  unfold unique
  cases h:contains a xs
  · constructor
    · intro held; cases held with
      | head=>exact .head _
      | tail _ held=>exact .tail _ (ih.mp held)
    · intro held; cases held with
      | head=>exact .head _
      | tail _ held=>exact .tail _ (ih.mpr held)
  · constructor
    · intro held; exact .tail _ (ih.mp held)
    · intro held; cases held with
      | head=>exact ih.mpr ((containsExact _ xs).mp h)
      | tail _ held=>exact ih.mpr held
private theorem filterExact (p : Kind → Bool) (xs : List Kind) (x : Kind) :
 x∈xs.filter p ↔ x∈xs ∧ p x=true := by
 induction xs with
 | nil=>constructor
        · intro h; cases h
        · intro h; cases h.1
 | cons a xs ih=>
  rw [List.filter]
  cases h:p a
  · constructor
    · intro held; have q:=ih.mp held; exact ⟨.tail _ q.1,q.2⟩
    · intro q; cases q.1 with
      | head=>rw [h] at q; cases q.2
      | tail _ held=>exact ih.mpr ⟨held,q.2⟩
  · constructor
    · intro held; cases held with
      | head=>exact ⟨.head _,h⟩
      | tail _ held=>have q:=ih.mp held; exact ⟨.tail _ q.1,q.2⟩
    · intro q; cases q.1 with
      | head=>exact .head _
      | tail _ held=>exact .tail _ (ih.mpr ⟨held,q.2⟩)
theorem intersectionExact (left right : List Kind) (x : Kind) :
 x∈intersection left right ↔ x∈left ∧ x∈right := by
 constructor
 · intro h; have q:=(filterExact _ _ _).mp h; exact ⟨q.1,(containsExact _ _).mp q.2⟩
 · intro h; exact (filterExact _ _ _).mpr ⟨h.1,(containsExact _ _).mpr h.2⟩
theorem differenceExact (left right : List Kind) (x : Kind) :
 x∈difference left right ↔ x∈left ∧ ¬x∈right := by
 constructor
 · intro h
   have q:=(filterExact _ _ _).mp h
   refine ⟨q.1,?_⟩
   intro member
   have yes:=(containsExact _ _).mpr member
   rw [yes] at q; cases q.2
 · intro h
   apply (filterExact _ _ _).mpr
   refine ⟨h.1,?_⟩
   cases c:contains x right with
   | false=>rfl
   | true=>exact False.elim (h.2 ((containsExact _ _).mp c))
theorem emptyIsStructural : exactOrEmpty 0=structuralAbsence := rfl
theorem positiveIsExact (n : Nat) : exactOrEmpty (n+1)=.count ⟨n+1,Nat.zero_lt_succ n⟩ := rfl
end SFT.Chemistry.MolecularSimilarity
