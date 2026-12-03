import SFT.Chemistry.MolecularGraphNeighbourTransport
set_option backward.isDefEq.respectTransparency false
namespace SFT.Chemistry.MolecularGraphCellTransport
open MolecularGraphRefinement MolecularGraphRefinementOrder MolecularGraphExhaustion MolecularGraphWordOrder
-- Original zip-indexed colour table, with its one-based source positions.
def indexedColours (colours : List Nat) : List (Nat × Nat) :=
 colours.zipIdx.map (fun row=>(row.1,row.2+1))
def renameRow (rename : Nat → Nat) (row : Nat × Nat) : Nat × Nat := (row.1,rename row.2)
def cellFor (rows : List (Nat × Nat)) (rank : Nat) : List Nat :=
 rows.filterMap (fun row=>if row.1==rank then some row.2 else none)
private theorem mapCompose (f : α → β) (g : β → γ) (xs : List α) :
 (xs.map f).map g=xs.map (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (g (f x))) ih
private theorem mapPerm (f : α → β) (xs ys : List α) (h : List.Perm xs ys) :
 List.Perm (xs.map f) (ys.map f) := by
 induction h with
 | nil=>exact List.Perm.nil
 | cons x h ih=>exact List.Perm.cons (f x) ih
 | swap a b rest=>exact List.Perm.swap (f a) (f b) (rest.map f)
 | trans h j ih ij=>exact ih.trans ij
private theorem filterPerm (f : α → Option β) (xs ys : List α) (h : List.Perm xs ys) :
 List.Perm (xs.filterMap f) (ys.filterMap f) := by
 induction h with
 | nil=>exact List.Perm.nil
 | cons x h ih=>
  rw [List.filterMap_cons,List.filterMap_cons]
  cases f x with
  | none=>exact ih
  | some y=>exact List.Perm.cons y ih
 | swap a b rest=>
  simp only [List.filterMap_cons]
  cases ha : f a <;> cases hb : f b
  · exact List.Perm.refl _
  · exact List.Perm.refl _
  · exact List.Perm.refl _
  · exact List.Perm.swap _ _ _
 | trans h j ih ij=>exact ih.trans ij
private theorem zipColours (colours : List Nat) (start : Nat) :
 ((colours.zipIdx start).map (fun row=>(row.1,row.2+1))).map Prod.fst=colours := by
 induction colours generalizing start with
 | nil=>rfl
 | cons c cs ih=>
  rw [List.zipIdx_cons,List.map_cons,List.map_cons]
  exact congrArg (List.cons c) (ih (start+1))
theorem indexedColoursRetainValues (colours : List Nat) :
 (indexedColours colours).map Prod.fst=colours := zipColours colours 0
private theorem renamedValues (rows : List (Nat × Nat)) (rename : Nat → Nat) :
 (rows.map (renameRow rename)).map Prod.fst=rows.map Prod.fst := by
 rw [mapCompose]
 rfl

theorem coloursPermutation (oldColours newColours : List Nat) (rename : Nat → Nat)
 (held : List.Perm (indexedColours newColours) ((indexedColours oldColours).map (renameRow rename))) :
 List.Perm newColours oldColours := by
 have values := mapPerm Prod.fst _ _ held
 rw [indexedColoursRetainValues,renamedValues,indexedColoursRetainValues] at values
 exact values

private theorem cellZip (colours : List Nat) (start rank : Nat) :
 cellFor ((colours.zipIdx start).map (fun row=>(row.1,row.2+1))) rank=
 (colours.zipIdx start).filterMap (fun row=>if row.1==rank then some (row.2+1) else none) := by
 induction colours generalizing start with
 | nil=>rfl
 | cons c cs ih=>
  rw [List.zipIdx_cons,List.map_cons]
  unfold cellFor at *
  rw [List.filterMap_cons,List.filterMap_cons]
  dsimp at *
  by_cases h : (c==rank)=true
  · rw [ite_eq_left h]
    exact congrArg (List.cons (start+1)) (ih (start+1))
  · rw [ite_eq_right h]
    exact ih (start+1)
private theorem mapsEqual (f g : α → β) (xs : List α) (same : ∀x,f x=g x) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>rw [List.map_cons,List.map_cons,same x,ih]

theorem cellsAreIndexedFibres (colours : List Nat) :
 cells colours=(sortedRows (fun a b : Nat=>a≤b) (distinctRows (fun a b : Nat=>a≤b) colours)).map
  (cellFor (indexedColours colours)) := by
 unfold cells
 apply mapsEqual
 intro rank
 exact (cellZip colours 0 rank).symm

theorem cellForRenaming (rows : List (Nat × Nat)) (rename : Nat → Nat) (rank : Nat) :
 cellFor (rows.map (renameRow rename)) rank=(cellFor rows rank).map rename := by
 induction rows with
 | nil=>rfl
 | cons row rest ih=>
  rw [List.map_cons]
  unfold cellFor at *
  rw [List.filterMap_cons,List.filterMap_cons]
  dsimp [renameRow] at *
  by_cases h : (row.1==rank)=true
  · rw [ite_eq_left h,ite_eq_left h]
    exact congrArg (List.cons (rename row.2)) ih
  · rw [ite_eq_right h,ite_eq_right h]
    exact ih

theorem cellOccurrenceTransport (oldRows newRows : List (Nat × Nat)) (rename : Nat → Nat)
 (held : List.Perm newRows (oldRows.map (renameRow rename))) (rank : Nat) :
 List.Perm ((cellFor oldRows rank).map rename) (cellFor newRows rank) := by
 have same := filterPerm (fun row=>if row.1==rank then some row.2 else none) _ _ held
 change List.Perm (cellFor newRows rank) (cellFor (oldRows.map (renameRow rename)) rank) at same
 rw [cellForRenaming] at same
 exact same.symm

private theorem mapCells (ranks : List Nat) (oldRows newRows : List (Nat × Nat)) (rename : Nat → Nat)
 (held : List.Perm newRows (oldRows.map (renameRow rename))) :
 PermutedCells ((ranks.map (cellFor oldRows)).map (List.map rename)) (ranks.map (cellFor newRows)) := by
 induction ranks with
 | nil=>exact PermutedCells.nil
 | cons rank rest ih=>
  exact PermutedCells.cons (cellOccurrenceTransport oldRows newRows rename held rank).symm ih

theorem cellsRenaming (oldColours newColours : List Nat) (rename : Nat → Nat)
 (held : List.Perm (indexedColours newColours) ((indexedColours oldColours).map (renameRow rename))) :
 PermutedCells ((cells oldColours).map (List.map rename)) (cells newColours) := by
 have ranks := orderedDistinctPermutation (fun a b : Nat=>a≤b) natOrder _ _
  (coloursPermutation oldColours newColours rename held)
 rw [cellsAreIndexedFibres,cellsAreIndexedFibres,ranks]
 exact mapCells _ _ _ rename held

private theorem indexedRange (colours : List Nat) (start : Nat) :
 (colours.zipIdx start).map (fun row=>(row.1,row.2+1))=
 (List.range colours.length).map (fun i=>((MolecularGraphEnumeration.atIndex colours i).getD 0,start+i+1)) := by
 induction colours generalizing start with
 | nil=>rfl
 | cons c cs ih=>
  rw [List.zipIdx_cons,List.map_cons]
  change (c,start+1)::_=(List.range (cs.length+1)).map _
  rw [SFT.Host.SHA256Chunks.rangeShift,List.map_cons,mapCompose]
  change (c,start+1)::_=(c,start+1)::_
  apply congrArg (List.cons (c,start+1))
  rw [ih]
  apply mapsEqual
  intro i
  change ((MolecularGraphEnumeration.atIndex cs i).getD 0,(start+1)+i+1)=
   ((MolecularGraphEnumeration.atIndex cs i).getD 0,start+(i+1)+1)
  rw [Nat.add_assoc start 1 i,Nat.add_comm 1 i]

theorem indexedColoursFromPositions (colours : List Nat) :
 indexedColours colours=((List.range colours.length).map (fun n=>n+1)).map
  (fun p=>((MolecularGraphEnumeration.atIndex colours (p-1)).getD 0,p)) := by
 unfold indexedColours
 rw [indexedRange,mapCompose]
 apply mapsEqual
 intro i
 rw [Nat.zero_add]
 rfl

private theorem mapsEqualOn (f g : α → β) (xs : List α) (same : ∀x,x∈xs→f x=g x) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  rw [List.map_cons,List.map_cons,same x (List.Mem.head _)]
  exact congrArg (List.cons (g x)) (ih (fun y h=>same y (List.Mem.tail x h)))

theorem indexedColoursTransport (oldColours newColours : List Nat) (rename : Nat → Nat)
 (domainHeld : List.Perm ((List.range newColours.length).map (fun n=>n+1))
  (((List.range oldColours.length).map (fun n=>n+1)).map rename))
 (coloursHeld : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1)) →
  (MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0) :
 List.Perm (indexedColours newColours) ((indexedColours oldColours).map (renameRow rename)) := by
 rw [indexedColoursFromPositions,indexedColoursFromPositions,mapCompose]
 have mapped := mapPerm (fun p=>((MolecularGraphEnumeration.atIndex newColours (p-1)).getD 0,p)) _ _ domainHeld
 rw [mapCompose] at mapped
 have same := mapsEqualOn
  (fun p=>((MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0,rename p))
  (fun p=>renameRow rename ((MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0,p))
  ((List.range oldColours.length).map (fun n=>n+1)) (fun p hp=>by rw [coloursHeld p hp]; rfl)
 simp only [mapCompose] at mapped same ⊢
 rw [same] at mapped
 exact mapped

theorem cellsFromColourCorrespondence (oldColours newColours : List Nat) (rename : Nat → Nat)
 (domainHeld : List.Perm ((List.range newColours.length).map (fun n=>n+1))
  (((List.range oldColours.length).map (fun n=>n+1)).map rename))
 (coloursHeld : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1)) →
  (MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0) :
 PermutedCells ((cells oldColours).map (List.map rename)) (cells newColours) :=
 cellsRenaming oldColours newColours rename (indexedColoursTransport oldColours newColours rename domainHeld coloursHeld)
end SFT.Chemistry.MolecularGraphCellTransport
