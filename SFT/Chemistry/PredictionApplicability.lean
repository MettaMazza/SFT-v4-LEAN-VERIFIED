import SFT.Chemistry.DatabaseProvenance
namespace SFT.Chemistry.PredictionApplicability
open SFT.Host
def contains := DatabaseProvenance.hasSource
def unique : List String → List String
 | []=>[]
 | a::rest=>if contains a rest then unique rest else a::unique rest
def difference (required present : List String) : List String :=
 (unique required).filter fun name=>!contains name present
def insert (name : String) : List String → List String
 | []=>[name]
 | first::rest=>if Text.le name first then name::first::rest else first::insert name rest
def sorted : List String → List String
 | []=>[]
 | first::rest=>insert first (sorted rest)
inductive Missing where
 | emptyOne
 | distinctions (names : List String)
structure Result where
 labelKind : String
 labelValue : String
 missing : Missing
def applicabilityBoundary (required present : List String) : Result :=
 let missing:=sorted (difference required present)
 if missing.isEmpty then ⟨"chemical-applicability","accepted-complete-support",.emptyOne⟩
 else ⟨"chemical-applicability","halt-missing-distinction",.distinctions missing⟩
theorem containsExact (name : String) (names : List String) : contains name names=true ↔ name∈names := DatabaseProvenance.hasSourceExact _ _
theorem uniqueExact (name : String) (names : List String) : name∈unique names ↔ name∈names := by
 induction names with
 | nil=>constructor <;> intro h <;> cases h
 | cons a rest ih=>
  cases held:contains a rest with
  | true=>
   rw [unique,held]
   constructor
   · intro h; exact .tail _ (ih.mp h)
   · intro h; cases h with
     | head=>exact ih.mpr ((containsExact _ _).mp held)
     | tail _ h=>exact ih.mpr h
  | false=>
   rw [unique,held]
   constructor
   · intro h; cases h with
     | head=>exact .head _
     | tail _ h=>exact .tail _ (ih.mp h)
   · intro h; cases h with
     | head=>exact .head _
     | tail _ h=>exact .tail _ (ih.mpr h)
theorem differenceExact (name : String) (required present : List String) :
 name∈difference required present ↔ name∈required ∧ name∉present := by
 have filterExact : ∀ xs : List String, name∈xs.filter (fun key=>!contains key present) ↔ name∈xs ∧ name∉present := by
  intro xs; induction xs with
  | nil=>constructor <;> intro h; cases h; cases h.1
  | cons a rest ih=>
   rw [List.filter]
   cases held:contains a present with
   | true=>
    constructor
    · intro h; have p:=ih.mp h; exact ⟨.tail _ p.1,p.2⟩
    · intro h; cases h.1 with
      | head=>exact False.elim (h.2 ((containsExact _ _).mp held))
      | tail _ member=>exact ih.mpr ⟨member,h.2⟩
   | false=>
    constructor
    · intro h; cases h with
      | head=>
       refine ⟨.head _,?_⟩; intro member
       have yes:=(containsExact _ _).mpr member
       rw [yes] at held; cases held
      | tail _ member=>have p:=ih.mp member; exact ⟨.tail _ p.1,p.2⟩
    · intro h; cases h.1 with
      | head=>exact .head _
      | tail _ member=>exact .tail _ (ih.mpr ⟨member,h.2⟩)
 constructor
 · intro h; have p:=(filterExact (unique required)).mp h; exact ⟨(uniqueExact _ _).mp p.1,p.2⟩
 · intro h; exact (filterExact (unique required)).mpr ⟨(uniqueExact _ _).mpr h.1,h.2⟩
theorem insertPermutation (name : String) (names : List String) : (insert name names).Perm (name::names) := by
 induction names with
 | nil=>exact .refl _
 | cons a rest ih=>
  unfold insert
  cases held:Text.le name a with
  | true=>exact .refl _
  | false=>exact List.Perm.trans (List.Perm.cons a ih) (List.Perm.swap _ _ _)
theorem sortedPermutation (names : List String) : (sorted names).Perm names := by
 induction names with
 | nil=>exact .refl _
 | cons a rest ih=>exact List.Perm.trans (insertPermutation a (sorted rest)) (List.Perm.cons a ih)
private theorem permMember {a : String} {xs ys : List String} (p : List.Perm xs ys)
 (h : a ∈ xs) : a ∈ ys := by
 induction p with
 | nil=>exact h
 | cons x p ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
 | swap x y rest=>cases h with
   | head=>exact List.Mem.tail _ (List.Mem.head _)
   | tail _ h=>cases h with
     | head=>exact List.Mem.head _
     | tail _ h=>exact List.Mem.tail _ (List.Mem.tail _ h)
 | trans p q ih jq=>exact jq (ih h)
theorem missingExact (name : String) (required present : List String) :
 name∈sorted (difference required present) ↔ name∈required ∧ name∉present :=
 by
 constructor
 · intro h; exact (differenceExact _ _ _).mp (permMember (sortedPermutation _) h)
 · intro h; exact permMember (sortedPermutation _).symm ((differenceExact _ _ _).mpr h)
theorem emptyRequiredAccepted (present : List String) : applicabilityBoundary [] present=⟨"chemical-applicability","accepted-complete-support",.emptyOne⟩ := rfl
end SFT.Chemistry.PredictionApplicability
