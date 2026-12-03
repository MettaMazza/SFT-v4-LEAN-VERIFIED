import SFT.Chemistry.MolecularGraphRelabelling
import SFT.Chemistry.MolecularGraphRefinementOrder
namespace SFT.Chemistry.MolecularGraphNeighbourTransport
open MolecularGraphCarrier MolecularGraphRelabelling MolecularGraphRefinement MolecularGraphRefinementOrder MolecularGraphWordOrder
-- The original filterMap row, before its source neighbour sort.
def endpointRow (left right order : Nat) (orientation : String) (position : Int) : Option Neighbour :=
 if @decide (Int.ofNat left=position) (Int.decEq _ _) then some (right,order,orientation)
 else if @decide (Int.ofNat right=position) (Int.decEq _ _) then some (left,order,orientation)
 else none

def sourceBondRow (bond : Bond) (position : Int) : Option Neighbour :=
 endpointRow (endpoints bond).1 (endpoints bond).2 bond.order.value bond.orientation position

theorem endpointRowSymmetric (a b order : Nat) (orientation : String) (position : Int) :
 endpointRow a b order orientation position=endpointRow b a order orientation position := by
 cases h : decide (Int.ofNat a=position) <;> cases j : decide (Int.ofNat b=position)
 · unfold endpointRow; rw [h,j,if_neg (by decide),if_neg (by decide),if_neg (by decide),if_neg (by decide)]
 · unfold endpointRow; rw [h,j,if_neg (by decide),if_pos rfl,if_pos rfl]
 · unfold endpointRow; rw [h,j,if_pos rfl,if_neg (by decide),if_pos rfl]
 · have same : a=b := Int.ofNat.inj ((of_decide_eq_true h).trans (of_decide_eq_true j).symm)
   cases same
   rfl

theorem sourceBondRowUnordered (bond : Bond) (position : Int) :
 sourceBondRow bond position=endpointRow bond.left.value bond.right.value bond.order.value bond.orientation position := by
 unfold sourceBondRow endpoints
 split
 · rfl
 · exact endpointRowSymmetric _ _ _ _ _

private theorem renamedTest (rename : Nat → Nat) (injective : ∀a b,rename a=rename b→a=b) (a p : Nat) :
 decide (Int.ofNat (rename a)=Int.ofNat (rename p))=decide (Int.ofNat a=Int.ofNat p) := by
 cases h : decide (Int.ofNat (rename a)=Int.ofNat (rename p)) <;>
  cases j : decide (Int.ofNat a=Int.ofNat p)
 · rfl
 · have same := Int.ofNat.inj (of_decide_eq_true j)
   have good : decide (Int.ofNat (rename a)=Int.ofNat (rename p))=true := by
    cases same
    exact decide_eq_true rfl
   rw [h] at good; cases good
 · have same := injective a p (Int.ofNat.inj (of_decide_eq_true h))
   have good : decide (Int.ofNat a=Int.ofNat p)=true := by
    cases same
    exact decide_eq_true rfl
   rw [j] at good; cases good
 · rfl

def renameNeighbour (rename : Nat → Nat) (row : Neighbour) : Neighbour :=
 (rename row.1,row.2.1,row.2.2)

theorem endpointRowRenaming (rename : Nat → Nat) (injective : ∀a b,rename a=rename b→a=b)
 (a b order p : Nat) (orientation : String) :
 endpointRow (rename a) (rename b) order orientation (Int.ofNat (rename p))=
 (endpointRow a b order orientation (Int.ofNat p)).map (renameNeighbour rename) := by
 unfold endpointRow
 rw [renamedTest rename injective a p,renamedTest rename injective b p]
 cases decide (Int.ofNat a=Int.ofNat p) <;> cases decide (Int.ofNat b=Int.ofNat p) <;> rfl

theorem sourceBondRowRenaming (rename : Nat → Nat) (injective : ∀a b,rename a=rename b→a=b)
 (before after : Bond) (held : BondRenamed rename before after) (p : Nat) :
 sourceBondRow after (Int.ofNat (rename p))=
 (sourceBondRow before (Int.ofNat p)).map (renameNeighbour rename) := by
 rw [sourceBondRowUnordered,sourceBondRowUnordered,held.left,held.right,held.order,held.orientation]
 exact endpointRowRenaming rename injective _ _ _ p _

theorem sourceBondRowsRenaming (rename : Nat → Nat) (injective : ∀a b,rename a=rename b→a=b)
 (before after : List Bond) (held : BondsRenamed rename before after) (p : Nat) :
 after.filterMap (fun b=>sourceBondRow b (Int.ofNat (rename p)))=
 (before.filterMap (fun b=>sourceBondRow b (Int.ofNat p))).map (renameNeighbour rename) := by
 induction held with
 | nil=>rfl
 | cons paired rest ih=>
  rw [List.filterMap_cons,List.filterMap_cons,sourceBondRowRenaming rename injective _ _ paired p]
  cases h : sourceBondRow _ (Int.ofNat p) with
  | none=>exact ih
  | some row=>exact congrArg (List.cons (renameNeighbour rename row)) ih

private theorem insertionPermutation (row : Neighbour) (rows : List Neighbour) :
 List.Perm (insertNeighbour row rows) (row::rows) := by
 induction rows with
 | nil=>exact List.Perm.refl _
 | cons first rest ih=>
  unfold insertNeighbour
  split
  · exact List.Perm.refl _
  · exact (List.Perm.cons first ih).trans (List.Perm.swap row first rest)

theorem neighbourSortPermutation (rows : List Neighbour) : List.Perm (sortNeighbours rows) rows := by
 induction rows with
 | nil=>exact List.Perm.nil
 | cons row rest ih=>exact (insertionPermutation row (sortNeighbours rest)).trans (List.Perm.cons row ih)

private theorem mappedPermutation (f : α → β) (xs ys : List α) (h : List.Perm xs ys) :
 List.Perm (xs.map f) (ys.map f) := by
 induction h with
 | nil=>exact List.Perm.nil
 | cons x h ih=>exact List.Perm.cons (f x) ih
 | swap a b rest=>exact List.Perm.swap (f a) (f b) (rest.map f)
 | trans h j ih ij=>exact ih.trans ij

theorem neighboursRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (p : Nat) :
 List.Perm (neighbours after (Int.ofNat (rename p)))
  ((neighbours before (Int.ofNat p)).map (renameNeighbour rename)) := by
 have rows := sourceBondRowsRenaming rename injective before.bonds after.bonds held p
 change List.Perm (sortNeighbours (after.bonds.filterMap (fun b=>sourceBondRow b (Int.ofNat (rename p)))))
  ((sortNeighbours (before.bonds.filterMap (fun b=>sourceBondRow b (Int.ofNat p)))).map (renameNeighbour rename))
 apply List.Perm.trans (neighbourSortPermutation _)
 rw [rows]
 exact (mappedPermutation (renameNeighbour rename) _ _ (neighbourSortPermutation _)).symm

private theorem mapCompose (f : α → β) (g : β → γ) (xs : List α) :
 (xs.map f).map g=xs.map (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (g (f x))) ih
private theorem mappedEqual (f g : α → β) (xs : List α) (same : ∀x,f x=g x) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>rw [List.map_cons,List.map_cons,same x,ih]

def colourNeighbour (colour : Nat → α) (row : Neighbour) : Nat × String × α :=
 (row.2.1,row.2.2,colour row.1)

theorem colouredNeighboursRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds)
 (oldColour newColour : Nat → α) (colourHeld : ∀p,newColour (rename p)=oldColour p) (p : Nat) :
 List.Perm ((neighbours after (Int.ofNat (rename p))).map (colourNeighbour newColour))
  ((neighbours before (Int.ofNat p)).map (colourNeighbour oldColour)) := by
 have rows := mappedPermutation (colourNeighbour newColour) _ _ (neighboursRenaming before after rename injective held p)
 rw [mapCompose] at rows
 have same := mappedEqual (fun row=>colourNeighbour newColour (renameNeighbour rename row))
  (colourNeighbour oldColour) (neighbours before (Int.ofNat p)) (fun row=>by
   unfold colourNeighbour renameNeighbour
   rw [colourHeld])
 rw [same] at rows
 exact rows

def sourceSignature (graph : Graph) (colour : Nat → α) (le : α → α → Bool) (p : Nat) : Signature α :=
 ⟨labelAt graph p,sortedRows (neighbourhoodLE le)
  ((neighbours graph (Int.ofNat p)).map (colourNeighbour colour))⟩

theorem signaturesAreSourceMap (graph : Graph) (colour : Nat → α) (le : α → α → Bool) :
 signatures graph colour le=(positions graph).map (sourceSignature graph colour le) := rfl

theorem sourceSignatureRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (oldColour newColour : Nat → α) (colourHeld : ∀p,newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) (p : Nat) :
 sourceSignature after newColour le (rename p)=sourceSignature before oldColour le p := by
 have same := sortedRowsPermutation (neighbourhoodLE le) (neighbourhoodOrder le laws) _ _
  (colouredNeighboursRenaming before after rename injective bondsHeld oldColour newColour colourHeld p)
 unfold sourceSignature
 rw [atomsHeld,same]

theorem signaturesRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α) (colourHeld : ∀p,newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) :
 List.Perm (signatures after newColour le) (signatures before oldColour le) := by
 rw [signaturesAreSourceMap,signaturesAreSourceMap]
 have rows := mappedPermutation (sourceSignature after newColour le) _ _ positionsHeld
 rw [mapCompose] at rows
 have same := mappedEqual (fun p=>sourceSignature after newColour le (rename p))
  (sourceSignature before oldColour le) (positions before)
  (sourceSignatureRenaming before after rename injective bondsHeld atomsHeld oldColour newColour colourHeld le laws)
 rw [same] at rows
 exact rows

theorem successorRankAtRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α) (colourHeld : ∀p,newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) (p : Nat) :
 sourceRank le (signatures after newColour le) (sourceSignature after newColour le (rename p))=
 sourceRank le (signatures before oldColour le) (sourceSignature before oldColour le p) := by
 rw [sourceSignatureRenaming before after rename injective bondsHeld atomsHeld oldColour newColour colourHeld le laws p]
 exact sourceRankPermutation le laws _ _
  (signaturesRenaming before after rename injective bondsHeld atomsHeld positionsHeld oldColour newColour colourHeld le laws) _

private theorem atIndexMapped (f : α → β) (xs : List α) (i : Nat) :
 MolecularGraphEnumeration.atIndex (xs.map f) i=(MolecularGraphEnumeration.atIndex xs i).map f := by
 induction xs generalizing i with
 | nil=>rfl
 | cons x xs ih=>cases i with
   | zero=>rfl
   | succ i=>exact ih i
private theorem rangeIndex (n i : Nat) (bound : i<n) :
 MolecularGraphEnumeration.atIndex (List.range n) i=some i := by
 induction n generalizing i with
 | zero=>exact False.elim (Nat.not_lt_zero i bound)
 | succ n ih=>
  rw [SFT.Host.SHA256Chunks.rangeShift]
  cases i with
  | zero=>rfl
  | succ i=>
   change MolecularGraphEnumeration.atIndex ((List.range n).map Nat.succ) i=some (i+1)
   rw [atIndexMapped,ih i (Nat.lt_of_succ_lt_succ bound)]
   rfl

theorem positionsIndex (graph : Graph) (i : Nat) (bound : i<graph.atoms.length) :
 MolecularGraphEnumeration.atIndex (positions graph) i=some (i+1) := by
 unfold positions
 rw [atIndexMapped,rangeIndex _ _ bound]
 rfl

theorem successorSourceIndex (graph : Graph) (colour : Nat → α) (le : α → α → Bool)
 (i : Nat) (bound : i<graph.atoms.length) :
 MolecularGraphEnumeration.atIndex (rankSignatures le (signatures graph colour le)) i=
 some (sourceRank le (signatures graph colour le) (sourceSignature graph colour le (i+1))) := by
 rw [rankSignaturesIsSourceMap,atIndexMapped]
 have value : MolecularGraphEnumeration.atIndex (signatures graph colour le) i=
  some (sourceSignature graph colour le (i+1)) := by
  rw [signaturesAreSourceMap,atIndexMapped,positionsIndex graph i bound]
  rfl
 rw [value]
 rfl

theorem successorIndexRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α) (colourHeld : ∀p,newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le)
 (i j : Nat) (beforeBound : i<before.atoms.length) (afterBound : j<after.atoms.length)
 (indexHeld : rename (i+1)=j+1) :
 MolecularGraphEnumeration.atIndex (rankSignatures le (signatures after newColour le)) j=
 MolecularGraphEnumeration.atIndex (rankSignatures le (signatures before oldColour le)) i := by
 rw [successorSourceIndex after newColour le j afterBound,successorSourceIndex before oldColour le i beforeBound]
 have same := successorRankAtRenaming before after rename injective bondsHeld atomsHeld positionsHeld
  oldColour newColour colourHeld le laws (i+1)
 rw [indexHeld] at same
 exact congrArg some same

theorem initialSuccessorIndexRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (i j : Nat) (beforeBound : i<before.atoms.length) (afterBound : j<after.atoms.length)
 (indexHeld : rename (i+1)=j+1) :
 MolecularGraphEnumeration.atIndex (initialSuccessor after) j=
 MolecularGraphEnumeration.atIndex (initialSuccessor before) i :=
 successorIndexRenaming before after rename injective bondsHeld atomsHeld positionsHeld
  (labelAt before) (labelAt after) atomsHeld MolecularGraphEnumeration.stringListLE stringListOrder
  i j beforeBound afterBound indexHeld

theorem laterSuccessorIndexRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColours newColours : List Nat)
 (colourHeld : ∀p,(MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
 (i j : Nat) (beforeBound : i<before.atoms.length) (afterBound : j<after.atoms.length)
 (indexHeld : rename (i+1)=j+1) :
 MolecularGraphEnumeration.atIndex (successor after newColours) j=
 MolecularGraphEnumeration.atIndex (successor before oldColours) i :=
 successorIndexRenaming before after rename injective bondsHeld atomsHeld positionsHeld
  (fun p=>(MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
  (fun p=>(MolecularGraphEnumeration.atIndex newColours (p-1)).getD 0)
  colourHeld (fun a b : Nat=>a≤b) natOrder i j beforeBound afterBound indexHeld

private theorem allPermutation (test : α → Bool) (xs ys : List α) (h : List.Perm xs ys) :
 xs.all test=ys.all test := by
 induction h with
 | nil=>rfl
 | cons x h ih=>change (test x && _ )=(test x && _); rw [ih]
 | swap a b rest=>
  change (test b && (test a && rest.all test))=(test a && (test b && rest.all test))
  cases test a <;> cases test b <;> rfl
 | trans h j ih ij=>exact ih.trans ij
private theorem allMapped (f : α → β) (test : β → Bool) (xs : List α) :
 (xs.map f).all test=xs.all (fun x=>test (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>change (test (f x) && _ )=(test (f x) && _); rw [ih]
private theorem allAgree (f g : α → Bool) (xs : List α) (same : ∀x,f x=g x) :
 xs.all f=xs.all g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>change (f x && _ )=(g x && _); rw [same x,ih]

theorem samePartitionRenaming (rename : Nat → Nat) (oldDomain newDomain : List Nat)
 (domainHeld : List.Perm newDomain (oldDomain.map rename))
 (oldLeft oldRight newLeft newRight : Nat → Nat → Bool)
 (leftHeld : ∀a b,newLeft (rename a) (rename b)=oldLeft a b)
 (rightHeld : ∀a b,newRight (rename a) (rename b)=oldRight a b) :
 samePartition newLeft newRight newDomain=samePartition oldLeft oldRight oldDomain := by
 unfold samePartition
 rw [allPermutation _ _ _ domainHeld,allMapped]
 apply allAgree
 intro a
 rw [allPermutation _ _ _ domainHeld,allMapped]
 apply allAgree
 intro b
 rw [leftHeld,rightHeld]

theorem initialStableRenaming (before after : Graph) (rename : Nat → Nat)
 (atomsHeld : ∀p,labelAt after (rename p)=labelAt before p)
 (positionsHeld : List.Perm (positions after) ((positions before).map rename))
 (oldNext newNext : List Nat)
 (nextHeld : ∀p,(MolecularGraphEnumeration.atIndex newNext (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldNext (p-1)).getD 0) :
 initialStable after newNext=initialStable before oldNext := by
 apply samePartitionRenaming rename _ _ positionsHeld
 · intro a b; rw [atomsHeld a,atomsHeld b]
 · intro a b; rw [nextHeld a,nextHeld b]

theorem stableRenaming (rename : Nat → Nat) (oldColours newColours oldNext newNext : List Nat)
 (domainHeld : List.Perm ((List.range newColours.length).map (fun n=>n+1))
  (((List.range oldColours.length).map (fun n=>n+1)).map rename))
 (coloursHeld : ∀p,(MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
 (nextHeld : ∀p,(MolecularGraphEnumeration.atIndex newNext (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldNext (p-1)).getD 0) :
 stable newColours newNext=stable oldColours oldNext := by
 apply samePartitionRenaming rename _ _ domainHeld
 · intro a b; rw [coloursHeld a,coloursHeld b]
 · intro a b; rw [nextHeld a,nextHeld b]
end SFT.Chemistry.MolecularGraphNeighbourTransport
