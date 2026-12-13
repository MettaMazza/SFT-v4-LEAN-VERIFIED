import SFT.MathematicsTranslation.ProductLaws
import SFT.Host.Utf8Append
open SFT.Host.Text (chars)
local infixl:65 " ++ₛ " => SFT.Host.Utf8Append.append
namespace SFT.MathematicsTranslation.FiniteProductIdentities
def token (c : Choice) := chars c.name ++ chars "__"
def code (cs : Coordinates) := cs.flatMap fun x => chars x.2 ++ chars "__"
def separated (a b : Choice) : Bool := Id.run do
 let n := min (token a).length (token b).length
 return (token a).take n != (token b).take n
def compatible (d : Dimension) : Bool :=
 d.choices.casesOn false (fun a rest => rest.casesOn false (fun b more =>
   more.casesOn (separated a b) (fun _ _ => false)))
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

private theorem takePrefix {α : Type} (n : Nat) (xs ys : List α) (h : n ≤ xs.length) :
 (xs ++ ys).take n = xs.take n := by
 induction n generalizing xs with
 | zero => rfl
 | succ n ih =>
   cases xs with
   | nil => exact False.elim (Nat.not_succ_le_zero _ h)
   | cons x xs => exact congrArg (x :: ·) (ih xs (Nat.le_of_succ_le_succ h))
private theorem appNil {α : Type} (xs : List α) : xs ++ [] = xs := by
 induction xs with
 | nil => rfl
 | cons x xs ih => exact congrArg (x :: ·) ih
private theorem assoc {α : Type} (xs ys zs : List α) : (xs ++ ys) ++ zs = xs ++ (ys ++ zs) := by
 induction xs with
 | nil => rfl
 | cons x xs ih => exact congrArg (x :: ·) ih
private theorem mapApp (f : α → β) (xs ys : List α) :
    (xs ++ ys).map f = xs.map f ++ ys.map f := by
 induction xs with
 | nil => rfl
 | cons x xs ih => exact congrArg (_ :: ·) ih
private theorem composeMap (f : α → β) (g : β → γ) (xs : List α) :
    (xs.map f).map g = xs.map (fun x => g (f x)) := by
 induction xs with
 | nil => rfl
 | cons _ xs ih => exact congrArg (_ :: ·) ih
private theorem cancel (xs a b : List α) (h : xs ++ a = xs ++ b) : a = b := by
 induction xs with
 | nil => exact h
 | cons _ xs ih => exact ih (congrArg List.tail h)
private theorem prefixUnique (xs : List (List Char)) (p : List Char) (h : xs.Nodup) :
 (xs.map (p ++ ·)).Nodup := by
 induction h with
 | nil => exact .nil
 | @cons a xs ha _ ih =>
   refine .cons ?_ ih
   intro y hy he
   obtain ⟨x,hx,rfl⟩ := (mapMember _ _ _).mp hy
   exact ha x hx (cancel p a x he)
private theorem joinUnique {α : Type} (xs ys : List α) (hx : xs.Nodup) (hy : ys.Nodup)
 (sep : ∀ a ∈ xs, ∀ b ∈ ys, a ≠ b) : (xs ++ ys).Nodup := by
 induction hx with
 | nil => exact hy
 | @cons a xs ha _ ih =>
   refine .cons ?_ (ih (fun x hx y hy => sep x (.tail _ hx) y hy))
   intro y h
   cases splitAppend xs ys h with
   | inl he => exact ha y he
   | inr he => exact sep a (.head _) y he
private theorem minBounds (a b : Nat) : min a b ≤ a ∧ min a b ≤ b := by
 change (if a ≤ b then a else b) ≤ a ∧ (if a ≤ b then a else b) ≤ b
 if h : a ≤ b then
   rw [ite_eq_left h]; exact ⟨Nat.le_refl _,h⟩
 else
   rw [ite_eq_right h]; exact ⟨Nat.le_of_lt (Nat.lt_of_not_ge h),Nat.le_refl _⟩
private theorem charsBeqRefl (xs : List Char) : (xs == xs) = true := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
   change ((x == x) && (xs == xs)) = true
   rw [ih, (show (x == x) = true from of_decide_eq_self_eq_true x)]
   rfl
private theorem apart (a b : Choice) (x y : List Char) (h : separated a b = true) :
    token a ++ x ≠ token b ++ y := by
  intro e
  let n := min (token a).length (token b).length
  have eq := congrArg (List.take n) e
  rw [takePrefix _ _ _ ((minBounds _ _).1),takePrefix _ _ _ ((minBounds _ _).2)] at eq
  change (! (_ == _)) = true at h
  rw [eq,charsBeqRefl] at h
  contradiction
private theorem block (d : Dimension) (c : Choice) (rest : List Coordinates) :
 ((rest.map fun xs => (d.key,c.name)::xs).map code) = (rest.map code).map (token c ++ ·) := by
  induction rest with
  | nil => rfl
  | cons _ _ ih => exact congrArg (_ :: ·) ih
private theorem uniqueCodes (ds : List Dimension) (ok : ds.all compatible = true) :
    ((product ds).map code).Nodup := by
  induction ds with
  | nil => exact .cons (fun x hx => nomatch hx) .nil
  | cons d ds ih =>
    have hh : compatible d = true ∧ ds.all compatible = true := by
      change (compatible d && ds.all compatible) = true at ok
      cases a : compatible d <;> cases b : ds.all compatible <;> rw [a,b] at ok <;> first | exact ⟨rfl,rfl⟩ | contradiction
    obtain ⟨hd,ht⟩ := hh
    cases hc : d.choices with
    | nil => unfold compatible at hd; rw [hc] at hd; contradiction
    | cons a cs =>
      cases cs with
      | nil => unfold compatible at hd; rw [hc] at hd; contradiction
      | cons b cs =>
        cases cs with
        | cons _ _ => unfold compatible at hd; rw [hc] at hd; contradiction
        | nil =>
          unfold compatible at hd
          rw [hc] at hd
          have h : separated a b = true := hd
          unfold product
          rw [hc]
          let group (c : Choice) := (product ds).map (fun xs => (d.key,c.name)::xs)
          change ((group a ++ (group b ++ [] )).map code).Nodup
          rw [appNil, mapApp]
          rw [show (group a).map code = _ from block d a _,show (group b).map code = _ from block d b _]
          apply joinUnique _ _ (prefixUnique _ _ (ih ht)) (prefixUnique _ _ (ih ht))
          intro x hx y hy
          obtain ⟨u,_,rfl⟩ := (mapMember _ _ _).mp hx
          obtain ⟨v,_,rfl⟩ := (mapMember _ _ _).mp hy
          exact apart a b u v h
private theorem padded {cs : Coordinates} (ne : cs ≠ []) :
    code cs = chars (identityOf cs ++ₛ "__") := by
  induction cs with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil =>
      rw [identityOf_single,SFT.Host.Utf8Append.charsAppend]
      change (chars x.2 ++ chars "__") ++ [] = _
      exact appNil _
    | cons y ys =>
      have hh := ih (fun e => nomatch e)
      change (chars x.2 ++ chars "__") ++ code (y :: ys) = _
      rw [hh, identityOf_cons_cons]
      change (chars x.2 ++ chars "__") ++ chars (identityOf (y :: ys) ++ₛ "__") =
        chars (((x.2 ++ₛ "__") ++ₛ identityOf (y :: ys)) ++ₛ "__")
      repeat rw [SFT.Host.Utf8Append.charsAppend]
      repeat rw [assoc]
private theorem mapEqualOn (xs : List α) (f g : α → β) (h : ∀ x ∈ xs, f x = g x) :
 xs.map f = xs.map g := by
 induction xs with
 | nil => rfl
 | cons a xs ih =>
   exact (congrArg (fun y => y :: xs.map f) (h a (.head _))).trans
      (congrArg (g a :: ·) (ih (fun x hx => h x (.tail _ hx))))
private theorem reflectDistinct {α β : Type} (xs : List α) (f : α → β) (h : (xs.map f).Nodup) : xs.Nodup := by
 induction xs with
 | nil => exact .nil
 | cons a xs ih =>
   cases h with
   | cons first next =>
     refine .cons ?_ (ih next)
     intro x hx eq
     exact first (f x) ((mapMember f xs _).mpr ⟨x,hx,rfl⟩) (congrArg f eq)
private theorem idsDistinct (ds : List Dimension) (ok : ds.all compatible = true) :
    ((product ds).map identityOf).Nodup := by
  cases ds with
  | nil => exact .cons (fun x hx => nomatch hx) .nil
  | cons d ds =>
    have hx : ∀ cs ∈ product (d::ds), cs ≠ [] := by
      intro cs hc
      obtain ⟨_,_,_,_,rfl⟩ := (product_cons_mem d ds cs).mp hc
      intro e
      cases e
    let extend := fun s => chars (s ++ₛ "__")
    apply reflectDistinct _ extend
    rw [composeMap]
    have he := mapEqualOn (product (d::ds)) (fun cs => extend (identityOf cs)) code (fun cs hc => (padded (hx cs hc)).symm)
    rw [he]
    exact uniqueCodes _ ok
private theorem noEqual {α : Type} [BEq α] [LawfulBEq α] (x : α) (xs : List α) (h : x ∉ xs) :
 xs.any (x == ·) = false := by
 induction xs with
 | nil => rfl
 | cons y ys ih =>
   have ne : (x == y) = false := by
     cases he : x == y with
     | false => rfl
     | true => exact False.elim (h ((eq_of_beq he).symm ▸ List.Mem.head _))
   change ((x == y) || ys.any (x == ·)) = false
   rw [ne]
   exact ih (fun hy => h (.tail _ hy))
private theorem revAuxLength (xs ys : List α) :
 (List.reverseAux xs ys).length = xs.length + ys.length := by
 induction xs generalizing ys with
 | nil => exact (Nat.zero_add _).symm
 | cons _ xs ih =>
   change (List.reverseAux xs (_ :: ys)).length = _
   rw [ih, List.length_cons, List.length_cons, Nat.succ_add, Nat.add_succ]
private theorem dedupLength {α : Type} [BEq α] [LawfulBEq α] (xs acc : List α) (h : xs.Nodup)
    (disjoint : ∀ x ∈ xs, x ∉ acc) :
    (List.eraseDupsBy.loop (· == ·) xs acc).length = xs.length + acc.length := by
  induction h generalizing acc with
  | nil => exact (revAuxLength acc []).trans (Nat.zero_add _).symm
  | @cons x xs first next ih =>
    have ha := noEqual x acc (disjoint x (.head _))
    have hd : ∀ y ∈ xs, y ∉ x::acc := by
      intro y hy hmem
      cases hmem with
      | head => exact first x hy rfl
      | tail _ hm => exact disjoint y (.tail _ hy) hm
    rw [List.eraseDupsBy.loop,ha]
    exact (ih (x::acc) hd).trans ((Nat.succ_add _ _).symm)
private theorem mapLength (f : α → β) (xs : List α) : (xs.map f).length = xs.length := by
 induction xs with
 | nil => rfl
 | cons _ xs ih => exact congrArg Nat.succ ih
theorem collision (ds : List Dimension) (ok : ds.all compatible = true) :
    collisionFree ((product ds).map candidateOf) = true := by
  unfold collisionFree
  rw [composeMap,mapLength]
  change (((product ds).map identityOf).eraseDups.length == (product ds).length) = true
  have h := dedupLength _ [] (idsDistinct ds ok) (fun _ _ h => nomatch h)
  have eqSelf (n : Nat) : Nat.beq n n = true := by
    induction n with
    | zero => rfl
    | succ _ ih => exact ih
  exact (h.trans (mapLength identityOf (product ds))) ▸ eqSelf _
end SFT.MathematicsTranslation.FiniteProductIdentities
