import SFT.Chemistry.MolecularGraphEnumeration
namespace SFT.Chemistry.MolecularGraphWordOrder
open SFT.Host MolecularGraphEnumeration
-- Constructive order facts used only to justify the source's least-word step.
structure OrderFacts {α : Type} (le : α → α → Bool) : Prop where
 reflexive : ∀ a, le a a=true
 total : ∀ a b, le a b=true ∨ le b a=true
 transitive : ∀ a b c, le a b=true → le b c=true → le a c=true
 antisymmetric : ∀ a b, le a b=true → le b a=true → a=b

def lex (le : α → α → Bool) : List α → List α → Bool
 | [],_=>true
 | _::_,[]=>false
 | a::as,b::bs=>if le a b && le b a then lex le as bs else le a b

theorem consLex (le : α → α → Bool) (a b : α) (as bs : List α) :
 lex le (a::as) (b::bs)=true ↔
 le a b=true ∧ (le b a=true → lex le as bs=true) := by
 cases h : le a b <;> cases j : le b a
 · rw [lex,h,j]
   constructor
   · intro h; cases h
   · intro h; cases h.1
 · rw [lex,h,j]
   constructor
   · intro h; cases h
   · intro h; cases h.1
 · rw [lex,h,j]
   constructor
   · intro _; exact ⟨rfl,fun h=>Bool.noConfusion h⟩
   · intro _; rfl
 · rw [lex,h,j]
   constructor
   · intro h; exact ⟨rfl,fun _=>h⟩
   · intro h; exact h.2 rfl

theorem lexReflexive (le : α → α → Bool) (laws : OrderFacts le) (xs : List α) : lex le xs xs=true := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact (consLex le x x xs xs).mpr ⟨laws.reflexive x,fun _=>ih⟩

theorem lexTotal (le : α → α → Bool) (laws : OrderFacts le) (xs ys : List α) :
 lex le xs ys=true ∨ lex le ys xs=true := by
 induction xs generalizing ys with
 | nil=>exact Or.inl rfl
 | cons x xs ih=>cases ys with
   | nil=>exact Or.inr rfl
   | cons y ys=>
    cases h : le x y with
    | false=>
     have reverse : le y x=true := by
      cases laws.total x y with
      | inl f=>rw [h] at f; cases f
      | inr t=>exact t
     exact Or.inr ((consLex le y x ys xs).mpr ⟨reverse,fun f=>by rw [h] at f; cases f⟩)
    | true=>cases j : le y x with
      | false=>exact Or.inl ((consLex le x y xs ys).mpr ⟨h,fun f=>by rw [j] at f; cases f⟩)
      | true=>cases ih ys with
        | inl t=>exact Or.inl ((consLex le x y xs ys).mpr ⟨h,fun _=>t⟩)
        | inr t=>exact Or.inr ((consLex le y x ys xs).mpr ⟨j,fun _=>t⟩)

theorem lexAntisymmetric (le : α → α → Bool) (laws : OrderFacts le) (xs ys : List α)
 (xy : lex le xs ys=true) (yx : lex le ys xs=true) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons y ys=>cases yx
 | cons x xs ih=>cases ys with
   | nil=>cases xy
   | cons y ys=>
    have a := (consLex le x y xs ys).mp xy
    have b := (consLex le y x ys xs).mp yx
    have same := laws.antisymmetric x y a.1 b.1
    cases same
    exact congrArg (List.cons x) (ih ys (a.2 b.1) (b.2 a.1))

theorem lexTransitive (le : α → α → Bool) (laws : OrderFacts le) (xs ys zs : List α)
 (xy : lex le xs ys=true) (yz : lex le ys zs=true) : lex le xs zs=true := by
 induction xs generalizing ys zs with
 | nil=>rfl
 | cons x xs ih=>cases ys with
   | nil=>cases xy
   | cons y ys=>cases zs with
     | nil=>cases yz
     | cons z zs=>
      have a := (consLex le x y xs ys).mp xy
      have b := (consLex le y z ys zs).mp yz
      refine (consLex le x z xs zs).mpr ⟨laws.transitive x y z a.1 b.1,?_⟩
      intro zx
      have yx := laws.transitive y z x b.1 zx
      have zy := laws.transitive z x y zx a.1
      exact ih ys zs (a.2 yx) (b.2 zy)

theorem listOrder (le : α → α → Bool) (laws : OrderFacts le) : OrderFacts (lex le) :=
 ⟨lexReflexive le laws,lexTotal le laws,lexTransitive le laws,lexAntisymmetric le laws⟩
private theorem truthExt (a b : Bool) (forward : a=true → b=true) (reverse : b=true → a=true) : a=b := by
 cases a <;> cases b
 · rfl
 · have h := reverse rfl; cases h
 · have h := forward rfl; cases h
 · rfl
private theorem bothTrue (a b : Bool) (h : (a && b)=true) : a=true ∧ b=true := by
 cases a <;> cases b <;> cases h
 exact ⟨rfl,rfl⟩
def natLE (a b : Nat) : Bool := decide (a≤b)
theorem natOrder : OrderFacts natLE := by
 constructor
 · intro a; exact decide_eq_true (Nat.le_refl a)
 · intro a b
   cases Nat.le_total a b with
   | inl h=>exact Or.inl (decide_eq_true h)
   | inr h=>exact Or.inr (decide_eq_true h)
 · intro a b c h j
   exact decide_eq_true (Nat.le_trans (of_decide_eq_true h) (of_decide_eq_true j))
 · intro a b h j
   exact Nat.le_antisymm (of_decide_eq_true h) (of_decide_eq_true j)
def byteLE (a b : UInt8) : Bool := natLE a.toNat b.toNat
theorem byteOrder : OrderFacts byteLE :=
 ⟨fun a=>natOrder.reflexive a.toNat,fun a b=>natOrder.total a.toNat b.toNat,
  fun a b c=>natOrder.transitive a.toNat b.toNat c.toNat,
  fun a b h j=>UInt8.toNat_inj.mp (natOrder.antisymmetric a.toNat b.toNat h j)⟩

private theorem natEqualRefl (n : Nat) : Nat.beq n n=true := by
 induction n with
 | zero=>rfl
 | succ n ih=>exact ih

theorem byteLexAgreement (xs ys : List UInt8) : Text.lexLE xs ys=lex byteLE xs ys := by
 induction xs generalizing ys with
 | nil=>rfl
 | cons a as ih=>cases ys with
   | nil=>rfl
   | cons b bs=>
    cases equal : (a.toNat == b.toNat) with
    | true=>
     have same := UInt8.toNat_inj.mp (Nat.eq_of_beq_eq_true equal)
     cases same
     rw [Text.lexLE,equal,lex,byteOrder.reflexive]
     exact ih bs
    | false=>
     have different : a.toNat ≠ b.toNat := by
      intro same; rw [same] at equal; change Nat.beq b.toNat b.toNat=false at equal; rw [natEqualRefl] at equal; cases equal
     have split : (byteLE a b && byteLE b a)=false := by
      cases h : byteLE a b <;> cases j : byteLE b a
      · rfl
      · rfl
      · rfl
      · exact False.elim (different (natOrder.antisymmetric _ _ h j))
     rw [Text.lexLE,equal,lex,split]
     apply truthExt
     · intro lt; exact decide_eq_true (Nat.le_of_lt (of_decide_eq_true lt))
     · intro le; exact decide_eq_true (Nat.lt_of_le_of_ne (of_decide_eq_true le) different)

private theorem stringBytesInjective (a b : String)
 (same : a.toUTF8.data.toList=b.toUTF8.data.toList) : a=b := by
 cases a with
 | ofByteArray a validA=>cases b with
   | ofByteArray b validB=>cases a with
     | mk a=>cases b with
       | mk b=>cases a with
         | mk a=>cases b with
           | mk b=>cases same; rfl

theorem stringOrder : OrderFacts Text.le := by
 constructor
 · intro a; exact (byteLexAgreement _ _).trans ((listOrder byteLE byteOrder).reflexive _)
 · intro a b
   cases (listOrder byteLE byteOrder).total a.toUTF8.data.toList b.toUTF8.data.toList with
   | inl h=>exact Or.inl ((byteLexAgreement _ _).trans h)
   | inr h=>exact Or.inr ((byteLexAgreement _ _).trans h)
 · intro a b c h j
   exact (byteLexAgreement _ _).trans ((listOrder byteLE byteOrder).transitive _ _ _
    ((byteLexAgreement _ _).symm.trans h) ((byteLexAgreement _ _).symm.trans j))
 · intro a b h j
   exact stringBytesInjective a b ((listOrder byteLE byteOrder).antisymmetric _ _
    ((byteLexAgreement _ _).symm.trans h) ((byteLexAgreement _ _).symm.trans j))

private theorem natListsEqual (xs ys : List Nat) (same : (xs==ys)=true) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons y ys=>cases same
 | cons x xs ih=>cases ys with
   | nil=>cases same
   | cons y ys=>
    change ((x==y) && (xs==ys))=true at same
    have both := bothTrue _ _ same
    have head := Nat.eq_of_beq_eq_true both.1
    cases head
    exact congrArg (List.cons x) (ih ys both.2)
private theorem natListsReflexive (xs : List Nat) : (xs==xs)=true := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  change (Nat.beq x x && (xs==xs))=true
  rw [natEqualRefl,ih]
  rfl
private theorem mappedByteInjective (xs ys : List UInt8)
 (same : xs.map UInt8.toNat=ys.map UInt8.toNat) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons y ys=>cases same
 | cons x xs ih=>cases ys with
   | nil=>cases same
   | cons y ys=>
    have head := congrArg List.head? same
    have tail := congrArg List.tail same
    have eqNat : x.toNat=y.toNat := Option.some.inj head
    have sameHead := UInt8.toNat_inj.mp eqNat
    cases sameHead
    exact congrArg (List.cons x) (ih ys tail)
theorem textEqualSound (a b : String) (same : Text.equal a b=true) : a=b :=
 stringBytesInjective a b (mappedByteInjective _ _ (natListsEqual _ _ same))
theorem textEqualReflexive (a : String) : Text.equal a a=true := natListsReflexive _

theorem stringListAgreement (xs ys : List String) : stringListLE xs ys=lex Text.le xs ys := by
 induction xs generalizing ys with
 | nil=>rfl
 | cons a as ih=>cases ys with
   | nil=>rfl
   | cons b bs=>cases equal : Text.equal a b with
     | true=>
      have same := textEqualSound a b equal
      cases same
      rw [stringListLE,equal,lex,stringOrder.reflexive]
      exact ih bs
     | false=>
      have split : (Text.le a b && Text.le b a)=false := by
       cases h : Text.le a b <;> cases j : Text.le b a
       · rfl
       · rfl
       · rfl
       · have same := stringOrder.antisymmetric a b h j
         cases same
         rw [textEqualReflexive] at equal
         cases equal
      rw [stringListLE,equal,lex,split]
      rfl

private theorem orderViaEquality (left right : α → α → Bool)
 (same : ∀ a b,left a b=right a b) (laws : OrderFacts right) : OrderFacts left := by
 constructor
 · intro a; exact (same a a).trans (laws.reflexive a)
 · intro a b; cases laws.total a b with
   | inl h=>exact Or.inl ((same a b).trans h)
   | inr h=>exact Or.inr ((same b a).trans h)
 · intro a b c h j
   exact (same a c).trans (laws.transitive a b c ((same a b).symm.trans h) ((same b c).symm.trans j))
 · intro a b h j
   exact laws.antisymmetric a b ((same a b).symm.trans h) ((same b a).symm.trans j)
theorem stringListOrder : OrderFacts stringListLE :=
 orderViaEquality _ _ stringListAgreement (listOrder Text.le stringOrder)
theorem atomWordAgreement (xs ys : List (List String)) : atomWordLE xs ys=lex stringListLE xs ys := by
 induction xs generalizing ys with
 | nil=>rfl
 | cons x xs ih=>cases ys with
   | nil=>rfl
   | cons y ys=>
    rw [atomWordLE,lex]
    split
    · exact ih ys
    · rfl
theorem atomWordOrder : OrderFacts atomWordLE :=
 orderViaEquality _ _ atomWordAgreement (listOrder stringListLE stringListOrder)

def pairLex (first : α → α → Bool) (second : β → β → Bool) (a b : α × β) : Bool :=
 if first a.1 b.1 && first b.1 a.1 then second a.2 b.2 else first a.1 b.1
private theorem pairTruth (first : α → α → Bool) (second : β → β → Bool) (a b : α × β) :
 pairLex first second a b=true ↔ first a.1 b.1=true ∧ (first b.1 a.1=true → second a.2 b.2=true) := by
 cases h : first a.1 b.1 <;> cases j : first b.1 a.1
 · rw [pairLex,h,j]; constructor
   · intro f; cases f
   · intro f; cases f.1
 · rw [pairLex,h,j]; constructor
   · intro f; cases f
   · intro f; cases f.1
 · rw [pairLex,h,j]; constructor
   · intro _; exact ⟨rfl,fun f=>Bool.noConfusion f⟩
   · intro _; rfl
 · rw [pairLex,h,j]; constructor
   · intro f; exact ⟨rfl,fun _=>f⟩
   · intro f; exact f.2 rfl
theorem pairOrder (first : α → α → Bool) (second : β → β → Bool)
 (aLaw : OrderFacts first) (bLaw : OrderFacts second) : OrderFacts (pairLex first second) := by
 constructor
 · intro a; exact (pairTruth first second a a).mpr ⟨aLaw.reflexive _,fun _=>bLaw.reflexive _⟩
 · intro a b
   cases h : first a.1 b.1 with
   | false=>
    have reverse : first b.1 a.1=true := by
     cases aLaw.total a.1 b.1 with
     | inl f=>rw [h] at f; cases f
     | inr t=>exact t
    exact Or.inr ((pairTruth first second b a).mpr ⟨reverse,fun f=>by rw [h] at f; cases f⟩)
   | true=>cases j : first b.1 a.1 with
     | false=>exact Or.inl ((pairTruth first second a b).mpr ⟨h,fun f=>by rw [j] at f; cases f⟩)
     | true=>cases bLaw.total a.2 b.2 with
       | inl t=>exact Or.inl ((pairTruth first second a b).mpr ⟨h,fun _=>t⟩)
       | inr t=>exact Or.inr ((pairTruth first second b a).mpr ⟨j,fun _=>t⟩)
 · intro a b c h j
   have ab := (pairTruth first second a b).mp h
   have bc := (pairTruth first second b c).mp j
   refine (pairTruth first second a c).mpr ⟨aLaw.transitive _ _ _ ab.1 bc.1,?_⟩
   intro ca
   exact bLaw.transitive _ _ _ (ab.2 (aLaw.transitive _ _ _ bc.1 ca))
    (bc.2 (aLaw.transitive _ _ _ ca ab.1))
 · intro a b h j
   have ab := (pairTruth first second a b).mp h
   have ba := (pairTruth first second b a).mp j
   have head := aLaw.antisymmetric _ _ ab.1 ba.1
   have tail := bLaw.antisymmetric _ _ (ab.2 ba.1) (ba.2 ab.1)
   cases a; cases b; cases head; cases tail; rfl

def natFirst (rest : α → α → Bool) (a b : Nat × α) : Bool :=
 if a.1==b.1 then rest a.2 b.2 else natLE a.1 b.1
theorem natFirstAgreement (rest : α → α → Bool) (a b : Nat × α) :
 natFirst rest a b=pairLex natLE rest a b := by
 cases same : (a.1==b.1) with
 | true=>
  have eqHead := Nat.eq_of_beq_eq_true same
  unfold natFirst pairLex
  rw [same,eqHead,natOrder.reflexive]
  rfl
 | false=>
  have notBoth : (natLE a.1 b.1 && natLE b.1 a.1)=false := by
   cases h : natLE a.1 b.1 <;> cases j : natLE b.1 a.1
   · rfl
   · rfl
   · rfl
   · have eqHead := natOrder.antisymmetric _ _ h j
     rw [eqHead] at same
     change Nat.beq b.1 b.1=false at same
     rw [natEqualRefl] at same
     cases same
  rw [natFirst,same,pairLex,notBoth]
theorem natFirstOrder (rest : α → α → Bool) (laws : OrderFacts rest) : OrderFacts (natFirst rest) :=
 orderViaEquality _ _ (natFirstAgreement rest) (pairOrder natLE rest natOrder laws)
theorem bondRowOrder : OrderFacts bondRowLE := by
 change OrderFacts (natFirst (natFirst (natFirst Text.le)))
 exact natFirstOrder _ (natFirstOrder _ (natFirstOrder _ stringOrder))
theorem bondWordAgreement (xs ys : List BondWordRow) : bondWordLE xs ys=lex bondRowLE xs ys := by
 induction xs generalizing ys with
 | nil=>rfl
 | cons x xs ih=>cases ys with
   | nil=>rfl
   | cons y ys=>
    rw [bondWordLE,lex]
    split
    · exact ih ys
    · rfl
theorem bondWordOrder : OrderFacts bondWordLE :=
 orderViaEquality _ _ bondWordAgreement (listOrder bondRowLE bondRowOrder)
theorem codeOrder : OrderFacts codeLE := by
 have laws := pairOrder atomWordLE bondWordLE atomWordOrder bondWordOrder
 constructor
 · intro a; exact laws.reflexive (a.atomWord,a.bondWord)
 · intro a b; exact laws.total (a.atomWord,a.bondWord) (b.atomWord,b.bondWord)
 · intro a b c h j; exact laws.transitive (a.atomWord,a.bondWord) (b.atomWord,b.bondWord) (c.atomWord,c.bondWord) h j
 · intro a b h j
   have same := laws.antisymmetric (a.atomWord,a.bondWord) (b.atomWord,b.bondWord) h j
   have atoms := congrArg Prod.fst same
   have bonds := congrArg Prod.snd same
   cases a; cases b; cases atoms; cases bonds; rfl

end SFT.Chemistry.MolecularGraphWordOrder
