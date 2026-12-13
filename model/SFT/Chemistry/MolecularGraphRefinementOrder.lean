import SFT.Chemistry.MolecularGraphRefinement
import SFT.Chemistry.MolecularGraphWordOrder
import Init.Data.List.Perm
namespace SFT.Chemistry.MolecularGraphRefinementOrder
open SFT.Host MolecularGraphRefinement MolecularGraphWordOrder
-- The actual signature comparison used in the source's refinement loop.
def stringFirst (rest : α → α → Bool) (a b : String × α) : Bool :=
 if Text.equal a.1 b.1 then rest a.2 b.2 else Text.le a.1 b.1
private theorem stringFirstAgreement (rest : α → α → Bool) (a b : String × α) :
 stringFirst rest a b=pairLex Text.le rest a b := by
 cases same : Text.equal a.1 b.1 with
 | true=>
  have eqHead := textEqualSound _ _ same
  unfold stringFirst pairLex
  rw [same,eqHead,stringOrder.reflexive]
  rfl
 | false=>
  have notBoth : (Text.le a.1 b.1 && Text.le b.1 a.1)=false := by
   cases h : Text.le a.1 b.1 <;> cases j : Text.le b.1 a.1
   · rfl
   · rfl
   · rfl
   · have eqHead := stringOrder.antisymmetric _ _ h j
     rw [eqHead,textEqualReflexive] at same
     cases same
  rw [stringFirst,same,pairLex,notBoth]
private theorem transferOrder (left right : α → α → Bool)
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
theorem neighbourhoodOrder (le : α → α → Bool) (laws : OrderFacts le) :
 OrderFacts (neighbourhoodLE le) := by
 change OrderFacts (natFirst (stringFirst le))
 exact natFirstOrder _ (transferOrder _ _ (stringFirstAgreement le) (pairOrder Text.le le stringOrder laws))
theorem rowsAgreement (le : α → α → Bool) (xs ys : List α) : rowsLE le xs ys=lex le xs ys := by
 induction xs generalizing ys with
 | nil=>rfl
 | cons x xs ih=>cases ys with
   | nil=>rfl
   | cons y ys=>
    rw [rowsLE,lex]
    split
    · exact ih ys
    · rfl
theorem rowsOrder (le : α → α → Bool) (laws : OrderFacts le) : OrderFacts (rowsLE le) :=
 transferOrder _ _ (rowsAgreement le) (listOrder le laws)
theorem signatureOrder (le : α → α → Bool) (laws : OrderFacts le) : OrderFacts (signatureLE le) := by
 have pair := pairOrder MolecularGraphEnumeration.stringListLE (rowsLE (neighbourhoodLE le))
  stringListOrder (rowsOrder _ (neighbourhoodOrder le laws))
 constructor
 · intro a; exact pair.reflexive (a.label,a.neighbours)
 · intro a b; exact pair.total (a.label,a.neighbours) (b.label,b.neighbours)
 · intro a b c h j; exact pair.transitive (a.label,a.neighbours) (b.label,b.neighbours) (c.label,c.neighbours) h j
 · intro a b h j
   have same := pair.antisymmetric (a.label,a.neighbours) (b.label,b.neighbours) h j
   have labels := congrArg Prod.fst same
   have neighbours := congrArg Prod.snd same
   cases a; cases b; cases labels; cases neighbours; rfl
theorem initialSignatureOrder : OrderFacts (signatureLE MolecularGraphEnumeration.stringListLE) :=
 signatureOrder _ stringListOrder
theorem successorSignatureOrder : OrderFacts (signatureLE (fun a b : Nat=>a≤b)) :=
 signatureOrder _ natOrder

private theorem emptyInsertCommutes (le : α → α → Bool) (laws : OrderFacts le) (a b : α) :
 insertRow le a (insertRow le b [])=insertRow le b (insertRow le a []) := by
 change (if le a b then [a,b] else [b,a])=(if le b a then [b,a] else [a,b])
 cases h : le a b <;> cases j : le b a
 · cases laws.total a b with
   | inl bad=>rw [h] at bad; cases bad
   | inr bad=>rw [j] at bad; cases bad
 · rfl
 · rfl
 · have same := laws.antisymmetric a b h j
   cases same
   rfl

private theorem insertBefore (le : α → α → Bool) (a b : α) (xs : List α) (h : le a b=true) :
 insertRow le a (b::xs)=a::b::xs := by
 change (if le a b=true then a::b::xs else b::insertRow le a xs)=_
 rw [if_pos h]
private theorem insertAfter (le : α → α → Bool) (a b : α) (xs : List α) (h : le a b=false) :
 insertRow le a (b::xs)=b::insertRow le a xs := by
 change (if le a b=true then a::b::xs else b::insertRow le a xs)=_
 have no : ¬ le a b=true := by intro bad; rw [h] at bad; cases bad
 rw [if_neg no]
theorem insertionsCommute (le : α → α → Bool) (laws : OrderFacts le) (a b : α) (xs : List α) :
 insertRow le a (insertRow le b xs)=insertRow le b (insertRow le a xs) := by
 induction xs with
 | nil=>exact emptyInsertCommutes le laws a b
 | cons x xs ih=>
  cases ax : le a x <;> cases bx : le b x
  · rw [insertAfter le b x xs bx,insertAfter le a x _ ax,
     insertAfter le a x xs ax,insertAfter le b x _ bx]
    exact congrArg (List.cons x) ih
  · have ab : le a b=false := by
     cases h : le a b with
     | false=>rfl
     | true=>have bad := laws.transitive a b x h bx; rw [ax] at bad; cases bad
    calc
     insertRow le a (insertRow le b (x::xs)) = insertRow le a (b::x::xs) := congrArg (insertRow le a) (insertBefore le b x xs bx)
     _ = b::x::insertRow le a xs := by rw [insertAfter le a b _ ab,insertAfter le a x xs ax]
     _ = insertRow le b (insertRow le a (x::xs)) := by rw [insertAfter le a x xs ax,insertBefore le b x _ bx]
  · have ba : le b a=false := by
     cases h : le b a with
     | false=>rfl
     | true=>have bad := laws.transitive b a x h ax; rw [bx] at bad; cases bad
    calc
     insertRow le a (insertRow le b (x::xs)) = a::x::insertRow le b xs := by rw [insertAfter le b x xs bx,insertBefore le a x _ ax]
     _ = insertRow le b (a::x::xs) := by rw [insertAfter le b a _ ba,insertAfter le b x xs bx]
     _ = insertRow le b (insertRow le a (x::xs)) := congrArg (insertRow le b) (insertBefore le a x xs ax).symm
  · rw [insertBefore le b x xs bx,insertBefore le a x xs ax]
    cases ab : le a b <;> cases ba : le b a
    · cases laws.total a b with
      | inl bad=>rw [ab] at bad; cases bad
      | inr bad=>rw [ba] at bad; cases bad
    · rw [insertAfter le a b _ ab,insertBefore le b a _ ba,insertBefore le a x xs ax]
    · rw [insertBefore le a b _ ab,insertAfter le b a _ ba,insertBefore le b x xs bx]
    · have same := laws.antisymmetric a b ab ba
      cases same
      rfl

theorem sortedRowsPermutation (le : α → α → Bool) (laws : OrderFacts le) (xs ys : List α)
 (same : List.Perm xs ys) : sortedRows le xs=sortedRows le ys := by
 induction same with
 | nil=>rfl
 | cons x same ih=>exact congrArg (insertRow le x) ih
 | swap a b rest=>exact insertionsCommute le laws b a (sortedRows le rest)
 | trans p q ih jq=>exact ih.trans jq

theorem anyPermutation (p : α → Bool) (xs ys : List α) (h : List.Perm xs ys) :
 xs.any p=ys.any p := by
 induction h with
 | nil=>rfl
 | cons x h ih=>change (p x || _ )=(p x || _); rw [ih]
 | swap a b rest=>
  change (p b || (p a || rest.any p))=(p a || (p b || rest.any p))
  cases p a <;> cases p b <;> rfl
 | trans h j ih ij=>exact ih.trans ij
private theorem equalComparison (le : α → α → Bool) (laws : OrderFacts le) (a b : α)
 (h : (le a b && le b a)=true) : a=b := by
 cases ab : le a b <;> cases ba : le b a
 · rw [ab,ba] at h; cases h
 · rw [ab,ba] at h; cases h
 · rw [ab,ba] at h; cases h
 · exact laws.antisymmetric a b ab ba
private theorem distinctConsAbsent (le : α → α → Bool) (a : α) (xs : List α)
 (h : xs.any (fun b=>le a b && le b a)=false) :
 distinctRows le (a::xs)=a::distinctRows le xs := by
 change (if xs.any (fun b=>le a b && le b a)=true then distinctRows le xs else a::distinctRows le xs)=_
 rw [h]
 exact ite_eq_right (by intro bad; cases bad)
private theorem distinctConsPresent (le : α → α → Bool) (a : α) (xs : List α)
 (h : xs.any (fun b=>le a b && le b a)=true) :
 distinctRows le (a::xs)=distinctRows le xs := by
 change (if xs.any (fun b=>le a b && le b a)=true then distinctRows le xs else a::distinctRows le xs)=_
 rw [h]
 exact ite_eq_left rfl
theorem distinctRowsPermutation (le : α → α → Bool) (laws : OrderFacts le)
 (xs ys : List α) (h : List.Perm xs ys) :
 List.Perm (distinctRows le xs) (distinctRows le ys) := by
 induction h with
 | nil=>exact List.Perm.nil
 | @cons x xs ys h ih=>
  have same := anyPermutation (fun b=>le x b && le b x) _ _ h
  cases found : xs.any (fun b=>le x b && le b x)
  · rw [distinctConsAbsent le x _ found,distinctConsAbsent le x _ (same.symm.trans found)]
    exact List.Perm.cons x ih
  · rw [distinctConsPresent le x _ found,distinctConsPresent le x _ (same.symm.trans found)]
    exact ih
 | swap a b rest=>
  cases same : (le a b && le b a) with
  | true=>
   have eq := equalComparison le laws a b same
   cases eq
   exact List.Perm.refl _
  | false=>
   have reverse : (le b a && le a b)=false := by
    cases ab : le a b <;> cases ba : le b a
    · rfl
    · rfl
    · rfl
    · rw [ab,ba] at same; cases same
   cases ax : rest.any (fun x=>le a x && le x a) <;>
    cases bx : rest.any (fun x=>le b x && le x b)
   · have aTail : (b::rest).any (fun x=>le a x && le x a)=false := by
      change ((le a b && le b a) || rest.any _)=false
      rw [same,ax]; rfl
     have bTail : (a::rest).any (fun x=>le b x && le x b)=false := by
      change ((le b a && le a b) || rest.any _)=false
      rw [reverse,bx]; rfl
     rw [distinctConsAbsent le b _ bTail,distinctConsAbsent le a _ ax,
      distinctConsAbsent le a _ aTail,distinctConsAbsent le b _ bx]
     exact List.Perm.swap a b _
   · have aTail : (b::rest).any (fun x=>le a x && le x a)=false := by
      change ((le a b && le b a) || rest.any _)=false
      rw [same,ax]; rfl
     have bTail : (a::rest).any (fun x=>le b x && le x b)=true := by
      change ((le b a && le a b) || rest.any _)=true
      rw [reverse,bx]; rfl
     rw [distinctConsPresent le b _ bTail,distinctConsAbsent le a _ ax,
      distinctConsAbsent le a _ aTail,distinctConsPresent le b _ bx]
   · have aTail : (b::rest).any (fun x=>le a x && le x a)=true := by
      change ((le a b && le b a) || rest.any _)=true
      rw [same,ax]; rfl
     have bTail : (a::rest).any (fun x=>le b x && le x b)=false := by
      change ((le b a && le a b) || rest.any _)=false
      rw [reverse,bx]; rfl
     rw [distinctConsAbsent le b _ bTail,distinctConsPresent le a _ ax,
      distinctConsPresent le a _ aTail,distinctConsAbsent le b _ bx]
   · have aTail : (b::rest).any (fun x=>le a x && le x a)=true := by
      change ((le a b && le b a) || rest.any _)=true
      rw [same,ax]; rfl
     have bTail : (a::rest).any (fun x=>le b x && le x b)=true := by
      change ((le b a && le a b) || rest.any _)=true
      rw [reverse,bx]; rfl
     rw [distinctConsPresent le b _ bTail,distinctConsPresent le a _ ax,
      distinctConsPresent le a _ aTail,distinctConsPresent le b _ bx]
 | trans h j ih ij=>exact ih.trans ij

theorem orderedDistinctPermutation (le : α → α → Bool) (laws : OrderFacts le)
 (xs ys : List α) (h : List.Perm xs ys) :
 sortedRows le (distinctRows le xs)=sortedRows le (distinctRows le ys) :=
 sortedRowsPermutation le laws _ _ (distinctRowsPermutation le laws xs ys h)

-- This is the exact lookup expression in rankSignatures, including its
-- original positive offset and default; no replacement ranking is introduced.
def sourceRank (le : α → α → Bool) (values : List (Signature α)) (value : Signature α) : Nat :=
 let compare := signatureLE le
 let ordered := sortedRows compare (distinctRows compare values)
 ((ordered.zipIdx).find? (fun row=>compare value row.1 && compare row.1 value)).map (fun row=>row.2+1) |>.getD 0

theorem sourceRankPermutation (le : α → α → Bool) (laws : OrderFacts le)
 (xs ys : List (Signature α)) (h : List.Perm xs ys) (value : Signature α) :
 sourceRank le xs value=sourceRank le ys value := by
 have same := orderedDistinctPermutation (signatureLE le) (signatureOrder le laws) xs ys h
 dsimp only [sourceRank]
 rw [same]

theorem rankSignaturesIsSourceMap (le : α → α → Bool) (values : List (Signature α)) :
 rankSignatures le values=values.map (sourceRank le values) := rfl

private theorem mapPermutation (f : α → β) (xs ys : List α) (h : List.Perm xs ys) :
 List.Perm (xs.map f) (ys.map f) := by
 induction h with
 | nil=>exact List.Perm.nil
 | cons x h ih=>exact List.Perm.cons (f x) ih
 | swap a b rest=>exact List.Perm.swap (f a) (f b) (rest.map f)
 | trans h j ih ij=>exact ih.trans ij
private theorem mapsAgree (f g : α → β) (h : ∀x,f x=g x) (xs : List α) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>change f x :: xs.map f=g x :: xs.map g; rw [h x,ih]

theorem rankSignaturesPermutation (le : α → α → Bool) (laws : OrderFacts le)
 (xs ys : List (Signature α)) (h : List.Perm xs ys) :
 List.Perm (rankSignatures le xs) (rankSignatures le ys) := by
 rw [rankSignaturesIsSourceMap,rankSignaturesIsSourceMap]
 have same := mapsAgree (sourceRank le xs) (sourceRank le ys)
  (sourceRankPermutation le laws xs ys h) xs
 rw [same]
 exact mapPermutation _ xs ys h

-- More than multiset equality: each signature keeps its own exact positive
-- rank when the input signature presentation is permuted.
theorem rankedSignaturesPermutation (le : α → α → Bool) (laws : OrderFacts le)
 (xs ys : List (Signature α)) (h : List.Perm xs ys) :
 List.Perm (xs.map (fun value=>(value,sourceRank le xs value)))
  (ys.map (fun value=>(value,sourceRank le ys value))) := by
 have same := mapsAgree (fun value=>(value,sourceRank le xs value))
  (fun value=>(value,sourceRank le ys value)) (fun value=>
   congrArg (Prod.mk value) (sourceRankPermutation le laws xs ys h value)) xs
 rw [same]
 exact mapPermutation _ xs ys h

theorem initialRanksPermutation (xs ys : List (Signature (List String))) (h : List.Perm xs ys) :
 List.Perm (rankSignatures MolecularGraphEnumeration.stringListLE xs)
  (rankSignatures MolecularGraphEnumeration.stringListLE ys) :=
 rankSignaturesPermutation _ stringListOrder xs ys h

theorem successorRanksPermutation (xs ys : List (Signature Nat)) (h : List.Perm xs ys) :
 List.Perm (rankSignatures (fun a b : Nat=>a≤b) xs)
  (rankSignatures (fun a b : Nat=>a≤b) ys) :=
 rankSignaturesPermutation _ natOrder xs ys h
end SFT.Chemistry.MolecularGraphRefinementOrder
