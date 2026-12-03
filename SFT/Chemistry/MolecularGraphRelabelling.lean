import SFT.Chemistry.MolecularGraphMinimum
namespace SFT.Chemistry.MolecularGraphRelabelling
open MolecularGraphCarrier MolecularGraphEnumeration
-- Renaming is a proof witness for the source's position independence, not
-- a new scientific input or an additional accepted-source condition.
private theorem naturalReflexive (n : Nat) : Nat.beq n n=true := by
 induction n with
 | zero=>rfl
 | succ n ih=>exact ih
private theorem renamedEquality (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (a b : Nat) :
 (rename a==rename b)=(a==b) := by
 cases old : (a==b) <;> cases renamed : (rename a==rename b)
 · rfl
 · have same := injective a b (Nat.eq_of_beq_eq_true renamed)
   cases same
   change Nat.beq a a=false at old
   rw [naturalReflexive] at old
   cases old
 · have same := Nat.eq_of_beq_eq_true old
   cases same
   change Nat.beq (rename a) (rename a)=false at renamed
   rw [naturalReflexive] at renamed
   cases renamed
 · rfl

theorem indexedSearchRenaming (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (order : List Nat) (old start : Nat) :
 (((order.map rename).zipIdx start).find? (fun row=>row.1==rename old)).map (fun row=>row.2+1) =
 ((order.zipIdx start).find? (fun row=>row.1==old)).map (fun row=>row.2+1) := by
 induction order generalizing start with
 | nil=>rfl
 | cons x xs ih=>
  rw [List.map_cons,List.zipIdx_cons,List.zipIdx_cons,List.find?,List.find?,renamedEquality rename injective x old]
  dsimp only [Prod.fst]
  cases test : (x==old) with
  | false=>exact ih (start+1)
  | true=>rfl

theorem newPositionRenaming (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (order : List Nat) (old : Nat) :
 newPosition (rename old) (order.map rename)=newPosition old order :=
 congrArg (fun value : Option Nat=>value.getD 0) (indexedSearchRenaming rename injective order old 0)

structure BondRenamed (rename : Nat → Nat) (before after : Bond) : Prop where
 left : after.left.value=rename before.left.value
 right : after.right.value=rename before.right.value
 order : after.order.value=before.order.value
 orientation : after.orientation=before.orientation
inductive BondsRenamed (rename : Nat → Nat) : List Bond → List Bond → Prop where
 | nil : BondsRenamed rename [] []
 | cons {before after : Bond} {rest remaining : List Bond} :
   BondRenamed rename before after → BondsRenamed rename rest remaining →
   BondsRenamed rename (before::rest) (after::remaining)

def wordBond (order : List Nat) (bond : Bond) : BondWordRow :=
 let left := newPosition bond.left.value order
 let right := newPosition bond.right.value order
 (min left right,max left right,bond.order.value,bond.orientation)
theorem bondWordRenaming (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (order : List Nat) (before after : Bond)
 (held : BondRenamed rename before after) : wordBond (order.map rename) after=wordBond order before := by
 unfold wordBond
 rw [held.left,held.right,held.order,held.orientation,
  newPositionRenaming rename injective order before.left.value,
  newPositionRenaming rename injective order before.right.value]

theorem bondListRenaming (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (order : List Nat) (before after : List Bond)
 (held : BondsRenamed rename before after) :
 after.map (wordBond (order.map rename))=before.map (wordBond order) := by
 induction held with
 | nil=>rfl
 | cons paired rest ih=>
  rw [List.map_cons,List.map_cons,bondWordRenaming rename injective order _ _ paired,ih]

theorem atomWordRenaming (graph transformed : Graph) (rename : Nat → Nat) (order : List Nat)
 (held : ∀ old, ((atIndex transformed.atoms (rename old-1)).map atomLabel).getD [] =
   ((atIndex graph.atoms (old-1)).map atomLabel).getD []) :
 (order.map rename).map (fun position=>((atIndex transformed.atoms (position-1)).map atomLabel).getD []) =
 order.map (fun position=>((atIndex graph.atoms (position-1)).map atomLabel).getD []) := by
 induction order with
 | nil=>rfl
 | cons old rest ih=>
  rw [List.map_cons,List.map_cons,List.map_cons,held old,ih]

theorem exactWordRenaming (graph transformed : Graph) (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (order : List Nat)
 (atomsHeld : ∀ old, ((atIndex transformed.atoms (rename old-1)).map atomLabel).getD [] =
   ((atIndex graph.atoms (old-1)).map atomLabel).getD [])
 (bondsHeld : BondsRenamed rename graph.bonds transformed.bonds) :
 wordForOrder transformed (order.map rename)=wordForOrder graph order := by
 have atoms := atomWordRenaming graph transformed rename order atomsHeld
 have bonds := bondListRenaming rename injective order graph.bonds transformed.bonds bondsHeld
 unfold wordForOrder
 change Code.mk ((order.map rename).map _) (sortBonds (transformed.bonds.map (wordBond (order.map rename)))) =
  Code.mk (order.map _) (sortBonds (graph.bonds.map (wordBond order)))
 rw [atoms,bonds]
private theorem mapCompose (f : α → β) (g : β → γ) (xs : List α) :
 (xs.map f).map g=xs.map (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (g (f x))) ih
private theorem mapAppend (f : α → β) (xs ys : List α) :
 (xs++ys).map f=xs.map f++ys.map f := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (f x)) ih
private theorem mapFlat (f : α → List β) (g : β → γ) (xs : List α) :
 (xs.flatMap f).map g=xs.flatMap (fun x=>(f x).map g) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  change ((f x)++xs.flatMap f).map g=(f x).map g++xs.flatMap (fun x=>(f x).map g)
  rw [mapAppend,ih]
private theorem flatMapMapped (f : α → β) (g : β → List γ) (xs : List α) :
 (xs.map f).flatMap g=xs.flatMap (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.append (g (f x))) ih
private theorem mappedEqual (f g : α → β) (xs : List α) (same : ∀ x,f x=g x) : xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>rw [List.map_cons,List.map_cons,same x,ih]
private theorem flatMappedEqual (f g : α → List β) (xs : List α) (same : ∀ x,f x=g x) : xs.flatMap f=xs.flatMap g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>change f x++xs.flatMap f=g x++xs.flatMap g; rw [same x,ih]

theorem selectionsRenaming (rename : Nat → Nat) (items : List Nat) :
 selections (items.map rename)=(selections items).map (fun pair=>(rename pair.1,pair.2.map rename)) := by
 induction items with
 | nil=>rfl
 | cons x xs ih=>
  change (rename x,xs.map rename)::(selections (xs.map rename)).map (fun p=>(p.1,rename x::p.2)) =
   (rename x,xs.map rename)::((selections xs).map (fun p=>(p.1,x::p.2))).map (fun p=>(rename p.1,p.2.map rename))
  rw [ih,mapCompose,mapCompose]
  rfl

theorem permutationDepthRenaming (rename : Nat → Nat) (n : Nat) (items : List Nat) :
 permutationsAt n (items.map rename)=(permutationsAt n items).map (List.map rename) := by
 induction n generalizing items with
 | zero=>rfl
 | succ n ih=>
  rw [permutationsAt,permutationsAt,selectionsRenaming,flatMapMapped,mapFlat]
  apply flatMappedEqual
  intro pair
  cases pair with
  | mk held rest=>
   change (permutationsAt n (rest.map rename)).map (List.cons (rename held)) =
    ((permutationsAt n rest).map (List.cons held)).map (List.map rename)
   rw [ih,mapCompose,mapCompose]
   rfl

theorem permutationCensusRenaming (rename : Nat → Nat) (items : List Nat) :
 permutations (items.map rename)=(permutations items).map (List.map rename) := by
 unfold permutations
 rw [SFT.Foundation.CommonRefinement.mapLength]
 exact permutationDepthRenaming rename items.length items

theorem cellProductRenaming (rename : Nat → Nat) (cells : List (List Nat)) :
 cellOrders (cells.map (List.map rename))=(cellOrders cells).map (List.map rename) := by
 induction cells with
 | nil=>rfl
 | cons cell cells ih=>
  change ((permutations (cell.map rename)).flatMap fun order=>
    (cellOrders (cells.map (List.map rename))).map (fun suffix=>order++suffix)) =
   ((permutations cell).flatMap fun order=>(cellOrders cells).map (fun suffix=>order++suffix)).map (List.map rename)
  rw [permutationCensusRenaming,flatMapMapped,mapFlat]
  apply flatMappedEqual
  intro order
  rw [ih,mapCompose,mapCompose]
  apply mappedEqual
  intro suffix
  exact (mapAppend rename order suffix).symm

theorem candidateListsRenaming (graph transformed : Graph) (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (cells : List (List Nat))
 (atomsHeld : ∀ old, ((atIndex transformed.atoms (rename old-1)).map atomLabel).getD [] =
   ((atIndex graph.atoms (old-1)).map atomLabel).getD [])
 (bondsHeld : BondsRenamed rename graph.bonds transformed.bonds) :
 candidates transformed (cells.map (List.map rename))=candidates graph cells := by
 unfold candidates
 rw [cellProductRenaming,mapCompose]
 exact mappedEqual _ _ _ (fun order=>exactWordRenaming graph transformed rename injective order atomsHeld bondsHeld)

theorem permutationCountRenaming (rename : Nat → Nat) (cells : List (List Nat)) :
 permutationCount (cells.map (List.map rename))=permutationCount cells := by
 have counts : ∀ initial,
  (cells.map (List.map rename)).foldl (fun n cell=>n*factorial cell.length) initial =
  cells.foldl (fun n cell=>n*factorial cell.length) initial := by
  intro initial
  induction cells generalizing initial with
  | nil=>rfl
  | cons cell cells ih=>
   change (cells.map (List.map rename)).foldl (fun n cell=>n*factorial cell.length)
    (initial*factorial (cell.map rename).length) =
    cells.foldl (fun n cell=>n*factorial cell.length) (initial*factorial cell.length)
   rw [SFT.Foundation.CommonRefinement.mapLength]
   exact ih _
 exact counts 1

theorem exactEnumerationRenaming (graph transformed : Graph) (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (cells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (atomsHeld : ∀ old, ((atIndex transformed.atoms (rename old-1)).map atomLabel).getD [] =
   ((atIndex graph.atoms (old-1)).map atomLabel).getD [])
 (bondsHeld : BondsRenamed rename graph.bonds transformed.bonds) :
 enumerateCode transformed (cells.map (List.map rename)) limit=enumerateCode graph cells limit := by
 unfold enumerateCode
 rw [permutationCountRenaming,candidateListsRenaming graph transformed rename injective cells atomsHeld bondsHeld]

theorem refinedCellEnumerationRenaming (graph transformed : Graph) (rename : Nat → Nat)
 (injective : ∀ a b,rename a=rename b → a=b) (cells transformedCells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (atomsHeld : ∀ old, ((atIndex transformed.atoms (rename old-1)).map atomLabel).getD [] =
   ((atIndex graph.atoms (old-1)).map atomLabel).getD [])
 (bondsHeld : BondsRenamed rename graph.bonds transformed.bonds)
 (cellsHeld : MolecularGraphExhaustion.PermutedCells (cells.map (List.map rename)) transformedCells) :
 enumerateCode transformed transformedCells limit=enumerateCode graph cells limit :=
 (MolecularGraphMinimum.originalEnumerationInputOrderIndependent transformed _ _ limit cellsHeld).symm.trans
  (exactEnumerationRenaming graph transformed rename injective cells limit atomsHeld bondsHeld)

end SFT.Chemistry.MolecularGraphRelabelling
