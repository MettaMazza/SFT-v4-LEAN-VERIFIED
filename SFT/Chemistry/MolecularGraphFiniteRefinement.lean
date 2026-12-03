import SFT.Chemistry.MolecularGraphCellTransport
import SFT.Chemistry.MolecularGraphCanonical
namespace SFT.Chemistry.MolecularGraphFiniteRefinement
open MolecularGraphCarrier MolecularGraphRelabelling MolecularGraphRefinement MolecularGraphRefinementOrder
open MolecularGraphNeighbourTransport MolecularGraphWordOrder
-- These premises express the original positive endpoint/domain guards.
def EndpointsHeld (graph : Graph) : Prop :=
 ∀bond,bond∈graph.bonds → bond.left.value∈positions graph ∧ bond.right.value∈positions graph
private theorem optionMapCompose (f : α → β) (g : β → γ) (value : Option α) :
 (value.map f).map g=value.map (fun x=>g (f x)) := by cases value <;> rfl
private theorem mapFilter (f : α → Option β) (g : β → γ) (xs : List α) :
 (xs.filterMap f).map g=xs.filterMap (fun x=>(f x).map g) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  rw [List.filterMap_cons,List.filterMap_cons]
  cases f x with
  | none=>exact ih
  | some v=>exact congrArg (List.cons (g v)) ih
private theorem mapPerm (f : α → β) (xs ys : List α) (held : List.Perm xs ys) :
 List.Perm (xs.map f) (ys.map f) := by
 induction held with
 | nil=>exact List.Perm.nil
 | cons x h ih=>exact List.Perm.cons (f x) ih
 | swap a b rest=>exact List.Perm.swap (f a) (f b) (rest.map f)
 | trans h j ih ij=>exact ih.trans ij

theorem finiteBondColourTransport (rename : Nat → Nat) (injective : ∀a b,rename a=rename b→a=b)
 (before after : Bond) (held : BondRenamed rename before after)
 (oldColour newColour : Nat → α)
 (leftHeld : newColour (rename before.left.value)=oldColour before.left.value)
 (rightHeld : newColour (rename before.right.value)=oldColour before.right.value) (p : Nat) :
 (sourceBondRow after (Int.ofNat (rename p))).map (colourNeighbour newColour)=
 (sourceBondRow before (Int.ofNat p)).map (colourNeighbour oldColour) := by
 rw [sourceBondRowRenaming rename injective before after held p,optionMapCompose,sourceBondRowUnordered]
 unfold endpointRow
 split
 · change some (before.order.value,before.orientation,newColour (rename before.right.value))=
    some (before.order.value,before.orientation,oldColour before.right.value)
   rw [rightHeld]
 · split
   · change some (before.order.value,before.orientation,newColour (rename before.left.value))=
      some (before.order.value,before.orientation,oldColour before.left.value)
     rw [leftHeld]
   · rfl

theorem finiteBondListColourTransport (domain : List Nat) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b) (before after : List Bond)
 (held : BondsRenamed rename before after)
 (endpoints : ∀bond,bond∈before → bond.left.value∈domain ∧ bond.right.value∈domain)
 (oldColour newColour : Nat → α) (colourHeld : ∀p,p∈domain → newColour (rename p)=oldColour p) (p : Nat) :
 after.filterMap (fun b=>(sourceBondRow b (Int.ofNat (rename p))).map (colourNeighbour newColour))=
 before.filterMap (fun b=>(sourceBondRow b (Int.ofNat p)).map (colourNeighbour oldColour)) := by
 induction held with
 | nil=>rfl
 | @cons before after rest remaining pair restHeld ih=>
  have bounds := endpoints before (List.Mem.head _)
  have first := finiteBondColourTransport rename injective before after pair oldColour newColour
   (colourHeld _ bounds.1) (colourHeld _ bounds.2) p
  have tail := ih (fun b hb=>endpoints b (List.Mem.tail before hb))
  rw [List.filterMap_cons,List.filterMap_cons,first]
  cases (sourceBondRow before (Int.ofNat p)).map (colourNeighbour oldColour) with
  | none=>exact tail
  | some v=>exact congrArg (List.cons v) tail

theorem finiteColouredNeighbours (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (oldColour newColour : Nat → α)
 (colourHeld : ∀p,p∈positions before → newColour (rename p)=oldColour p) (p : Nat) :
 List.Perm ((neighbours after (Int.ofNat (rename p))).map (colourNeighbour newColour))
  ((neighbours before (Int.ofNat p)).map (colourNeighbour oldColour)) := by
 have raw := finiteBondListColourTransport (positions before) rename injective _ _ held endpoints oldColour newColour colourHeld p
 have left := mapPerm (colourNeighbour newColour) _ _
  (neighbourSortPermutation (after.bonds.filterMap (fun b=>sourceBondRow b (Int.ofNat (rename p)))))
 have right := mapPerm (colourNeighbour oldColour) _ _
  (neighbourSortPermutation (before.bonds.filterMap (fun b=>sourceBondRow b (Int.ofNat p))))
 rw [mapFilter] at left right
 rw [raw] at left
 exact left.trans right.symm

theorem finiteSignatureTransport (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (oldColour newColour : Nat → α)
 (colourHeld : ∀p,p∈positions before → newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) (p : Nat) (inDomain : p∈positions before) :
 sourceSignature after newColour le (rename p)=sourceSignature before oldColour le p := by
 have rows := sortedRowsPermutation (neighbourhoodLE le) (neighbourhoodOrder le laws) _ _
  (finiteColouredNeighbours before after rename injective held endpoints oldColour newColour colourHeld p)
 unfold sourceSignature
 rw [atomsHeld p inDomain,rows]

private theorem mapCompose (f : α → β) (g : β → γ) (xs : List α) :
 (xs.map f).map g=xs.map (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (g (f x))) ih
private theorem mapsEqualOn (f g : α → β) (xs : List α) (held : ∀x,x∈xs→f x=g x) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  rw [List.map_cons,List.map_cons,held x (List.Mem.head _)]
  exact congrArg (List.cons (g x)) (ih (fun y hy=>held y (List.Mem.tail x hy)))

theorem finiteSignaturesTransport (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α)
 (colourHeld : ∀p,p∈positions before → newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) :
 List.Perm (signatures after newColour le) (signatures before oldColour le) := by
 rw [signaturesAreSourceMap,signaturesAreSourceMap]
 have rows := mapPerm (sourceSignature after newColour le) _ _ domainHeld
 rw [mapCompose] at rows
 have same := mapsEqualOn (fun p=>sourceSignature after newColour le (rename p))
  (sourceSignature before oldColour le) (positions before)
  (finiteSignatureTransport before after rename injective held endpoints atomsHeld oldColour newColour colourHeld le laws)
 rw [same] at rows
 exact rows

theorem finiteRankTransport (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α)
 (colourHeld : ∀p,p∈positions before → newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) (p : Nat) (inDomain : p∈positions before) :
 sourceRank le (signatures after newColour le) (sourceSignature after newColour le (rename p))=
 sourceRank le (signatures before oldColour le) (sourceSignature before oldColour le p) := by
 rw [finiteSignatureTransport before after rename injective held endpoints atomsHeld oldColour newColour colourHeld le laws p inDomain]
 exact sourceRankPermutation le laws _ _
  (finiteSignaturesTransport before after rename injective held endpoints atomsHeld domainHeld oldColour newColour colourHeld le laws) _

private theorem mapMember (f : α → β) (xs : List α) (x : α) (h : x∈xs) : f x∈xs.map f := by
 induction h with
 | head=>exact List.Mem.head _
 | tail y h ih=>exact List.Mem.tail (f y) ih
private theorem mappedWitness (f : α → β) (xs : List α) (y : β) (h : y∈xs.map f) :
 ∃x,x∈xs ∧ f x=y := by
 induction xs with
 | nil=>cases h
 | cons x xs ih=>
  cases h with
  | head=>exact ⟨x,List.Mem.head _,rfl⟩
  | tail _ ht=>
   obtain ⟨z,hz,eq⟩ := ih ht
   exact ⟨z,List.Mem.tail x hz,eq⟩
private theorem rangeMember (n i : Nat) (h : i<n) : i∈List.range n := by
 induction n generalizing i with
 | zero=>exact False.elim (Nat.not_lt_zero _ h)
 | succ n ih=>
  rw [SFT.Host.SHA256Chunks.rangeShift]
  cases i with
  | zero=>exact List.Mem.head _
  | succ i=>exact List.Mem.tail 0 (mapMember Nat.succ _ i (ih i (Nat.lt_of_succ_lt_succ h)))
private theorem rangeBound (n i : Nat) (h : i∈List.range n) : i<n := by
 induction n generalizing i with
 | zero=>cases h
 | succ n ih=>
  rw [SFT.Host.SHA256Chunks.rangeShift] at h
  cases h with
  | head=>exact Nat.zero_lt_succ n
  | tail _ ht=>
   obtain ⟨j,hj,eq⟩ := mappedWitness Nat.succ _ i ht
   cases eq
   exact Nat.succ_lt_succ (ih j hj)

theorem positionIndexWitness (graph : Graph) (p : Nat) (held : p∈positions graph) :
 ∃i,i<graph.atoms.length ∧ p=i+1 := by
 obtain ⟨i,hi,eq⟩ := mappedWitness (fun n=>n+1) _ p held
 exact ⟨i,rangeBound _ i hi,eq.symm⟩

theorem positionFromBounds (graph : Graph) (p : Nat) (positive : 0<p) (bound : p≤graph.atoms.length) :
 p∈positions graph := by
 cases p with
 | zero=>exact False.elim (Nat.not_lt_zero _ positive)
 | succ i=>
  exact mapMember (fun n=>n+1) _ i (rangeMember graph.atoms.length i bound)

theorem checkedBondBounds (limit : Nat) (bonds : List Bond) (seen : List (Nat × Nat))
 (accepted : checkBonds limit bonds seen=.ok ()) :
 ∀bond,bond∈bonds → (endpoints bond).1≤limit ∧ (endpoints bond).2≤limit := by
 induction bonds generalizing seen with
 | nil=>intro bond h; cases h
 | cons first rest ih=>
  unfold checkBonds at accepted
  dsimp only at accepted
  split at accepted
  · cases accepted
  · rename_i allowed
    split at accepted
    · cases accepted
    · intro bond member
      cases member with
      | tail _ ht=>exact ih _ accepted bond ht
      | head=>
       constructor
       · apply Nat.le_of_not_gt
         intro bad
         have yes : decide (limit<(endpoints first).1)=true := decide_eq_true bad
         apply allowed
         rw [yes]
         rfl
       · apply Nat.le_of_not_gt
         intro bad
         have yes : decide (limit<(endpoints first).2)=true := decide_eq_true bad
         apply allowed
         rw [yes]
         cases decide (limit<(endpoints first).1) <;> rfl

theorem checkedRawEndpoints (limit : Nat) (bonds : List Bond) (seen : List (Nat × Nat))
 (accepted : checkBonds limit bonds seen=.ok ()) (bond : Bond) (member : bond∈bonds) :
 bond.left.value≤limit ∧ bond.right.value≤limit := by
 have bounds := checkedBondBounds limit bonds seen accepted bond member
 unfold endpoints at bounds
 split at bounds
 · exact bounds
 · exact ⟨bounds.2,bounds.1⟩

theorem constructorEndpointsHeld (atoms : List Atom) (bonds : List Bond) (graph : Graph)
 (accepted : constructGraph atoms bonds=.ok graph) : EndpointsHeld graph := by
 have fields := graphRetainsCarrier atoms bonds graph accepted
 unfold constructGraph at accepted
 cases empty : atoms.isEmpty with
 | true=>rw [empty] at accepted; cases accepted
 | false=>
  rw [empty] at accepted
  dsimp only [Bool.false_eq_true,ite_false,Bind.bind,Except.bind] at accepted
  cases checked : checkBonds atoms.length bonds [] with
  | error e=>rw [checked] at accepted; cases accepted
  | ok unit=>
   cases unit
   intro bond member
   rw [fields.2] at member
   have bounds := checkedRawEndpoints atoms.length bonds [] checked bond member
   rw [←fields.1] at bounds
   exact ⟨positionFromBounds graph bond.left.value bond.left.positive bounds.1,
    positionFromBounds graph bond.right.value bond.right.positive bounds.2⟩

private theorem permMember (xs ys : List α) (perm : List.Perm xs ys) (x : α) (member : x∈xs) : x∈ys := by
 induction perm with
 | nil=>cases member
 | cons a h ih=>cases member with
   | head=>exact List.Mem.head _
   | tail _ ht=>exact List.Mem.tail a (ih ht)
 | swap a b rest=>cases member with
   | head=>exact List.Mem.tail a (List.Mem.head _)
   | tail _ ht=>cases ht with
     | head=>exact List.Mem.head _
     | tail _ hr=>exact List.Mem.tail a (List.Mem.tail b hr)
 | trans h j ih ij=>exact ij (ih member)

theorem finiteSuccessorValues (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColour newColour : Nat → α)
 (colourHeld : ∀p,p∈positions before → newColour (rename p)=oldColour p)
 (le : α → α → Bool) (laws : OrderFacts le) (p : Nat) (inDomain : p∈positions before) :
 (MolecularGraphEnumeration.atIndex (rankSignatures le (signatures after newColour le)) (rename p-1)).getD 0=
 (MolecularGraphEnumeration.atIndex (rankSignatures le (signatures before oldColour le)) (p-1)).getD 0 := by
 have afterMember := permMember _ _ domainHeld.symm (rename p) (mapMember rename _ p inDomain)
 obtain ⟨i,ib,pi⟩ := positionIndexWitness before p inDomain
 obtain ⟨j,jb,pj⟩ := positionIndexWitness after (rename p) afterMember
 have oldLookup : MolecularGraphEnumeration.atIndex (rankSignatures le (signatures before oldColour le)) (p-1)=
  some (sourceRank le (signatures before oldColour le) (sourceSignature before oldColour le p)) := by
  rw [pi]
  exact successorSourceIndex before oldColour le i ib
 have newLookup : MolecularGraphEnumeration.atIndex (rankSignatures le (signatures after newColour le)) (rename p-1)=
  some (sourceRank le (signatures after newColour le) (sourceSignature after newColour le (rename p))) := by
  rw [pj]
  exact successorSourceIndex after newColour le j jb
 rw [oldLookup,newLookup]
 exact finiteRankTransport before after rename injective held endpoints atomsHeld domainHeld oldColour newColour colourHeld le laws p inDomain

theorem initialSuccessorFinite (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (p : Nat) (inDomain : p∈positions before) :
 (MolecularGraphEnumeration.atIndex (initialSuccessor after) (rename p-1)).getD 0=
 (MolecularGraphEnumeration.atIndex (initialSuccessor before) (p-1)).getD 0 :=
 finiteSuccessorValues before after rename injective held endpoints atomsHeld domainHeld
  (labelAt before) (labelAt after) atomsHeld MolecularGraphEnumeration.stringListLE stringListOrder p inDomain

theorem laterSuccessorFinite (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (held : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before → labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColours newColours : List Nat)
 (colourHeld : ∀p,p∈positions before → (MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
 (p : Nat) (inDomain : p∈positions before) :
 (MolecularGraphEnumeration.atIndex (successor after newColours) (rename p-1)).getD 0=
 (MolecularGraphEnumeration.atIndex (successor before oldColours) (p-1)).getD 0 :=
 finiteSuccessorValues before after rename injective held endpoints atomsHeld domainHeld
  (fun p=>(MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
  (fun p=>(MolecularGraphEnumeration.atIndex newColours (p-1)).getD 0)
  colourHeld (fun a b : Nat=>a≤b) natOrder p inDomain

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
private theorem allAgreeOn (f g : α → Bool) (xs : List α) (same : ∀x,x∈xs→f x=g x) :
 xs.all f=xs.all g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  change (f x && _ )=(g x && _)
  rw [same x (List.Mem.head _),ih (fun y hy=>same y (List.Mem.tail x hy))]

theorem samePartitionFinite (rename : Nat → Nat) (oldDomain newDomain : List Nat)
 (domainHeld : List.Perm newDomain (oldDomain.map rename))
 (oldLeft oldRight newLeft newRight : Nat → Nat → Bool)
 (leftHeld : ∀a,a∈oldDomain→∀b,b∈oldDomain→newLeft (rename a) (rename b)=oldLeft a b)
 (rightHeld : ∀a,a∈oldDomain→∀b,b∈oldDomain→newRight (rename a) (rename b)=oldRight a b) :
 samePartition newLeft newRight newDomain=samePartition oldLeft oldRight oldDomain := by
 unfold samePartition
 rw [allPermutation _ _ _ domainHeld,allMapped]
 apply allAgreeOn
 intro a ha
 rw [allPermutation _ _ _ domainHeld,allMapped]
 apply allAgreeOn
 intro b hb
 rw [leftHeld a ha b hb,rightHeld a ha b hb]

theorem initialStableFinite (before after : Graph) (rename : Nat → Nat)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldNext newNext : List Nat)
 (nextHeld : ∀p,p∈positions before→(MolecularGraphEnumeration.atIndex newNext (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldNext (p-1)).getD 0) :
 initialStable after newNext=initialStable before oldNext := by
 apply samePartitionFinite rename _ _ domainHeld
 · intro a ha b hb; rw [atomsHeld a ha,atomsHeld b hb]
 · intro a ha b hb; rw [nextHeld a ha,nextHeld b hb]

theorem stableFinite (rename : Nat → Nat) (oldColours newColours oldNext newNext : List Nat)
 (domainHeld : List.Perm ((List.range newColours.length).map (fun n=>n+1))
  (((List.range oldColours.length).map (fun n=>n+1)).map rename))
 (coloursHeld : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1))→
  (MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0)
 (nextHeld : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1))→
  (MolecularGraphEnumeration.atIndex newNext (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldNext (p-1)).getD 0) :
 stable newColours newNext=stable oldColours oldNext := by
 apply samePartitionFinite rename _ _ domainHeld
 · intro a ha b hb; rw [coloursHeld a ha,coloursHeld b hb]
 · intro a ha b hb; rw [nextHeld a ha,nextHeld b hb]

theorem laterSuccessorSupport (graph : Graph) (colours : List Nat) :
 (successor graph colours).length=graph.atoms.length := by
 unfold successor rankSignatures
 rw [SFT.Foundation.CommonRefinement.mapLength,signatureSupport]

structure ColourCorrespondence (before after : Graph) (rename : Nat → Nat)
 (oldColours newColours : List Nat) : Prop where
 oldSupport : oldColours.length=before.atoms.length
 newSupport : newColours.length=after.atoms.length
 values : ∀p,p∈positions before→(MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
  (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0

theorem colourDomains (before after : Graph) (rename : Nat → Nat)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColours newColours : List Nat) (held : ColourCorrespondence before after rename oldColours newColours) :
 List.Perm ((List.range newColours.length).map (fun n=>n+1))
  (((List.range oldColours.length).map (fun n=>n+1)).map rename) := by
 rw [held.oldSupport,held.newSupport]
 exact domainHeld

theorem correspondingCells (before after : Graph) (rename : Nat → Nat)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldColours newColours : List Nat) (held : ColourCorrespondence before after rename oldColours newColours) :
 MolecularGraphExhaustion.PermutedCells ((cells oldColours).map (List.map rename)) (cells newColours) := by
 apply MolecularGraphCellTransport.cellsFromColourCorrespondence oldColours newColours rename
  (colourDomains before after rename domainHeld oldColours newColours held)
 intro p hp
 rw [held.oldSupport] at hp
 exact held.values p hp

inductive StatesCorrespond (before after : Graph) (rename : Nat → Nat) :
 MolecularGraphCanonical.State → MolecularGraphCanonical.State → Prop where
 | initial : StatesCorrespond before after rename .initial .initial
 | refining {oldColours newColours : List Nat} :
   ColourCorrespondence before after rename oldColours newColours →
   StatesCorrespond before after rename (.refining oldColours) (.refining newColours)
 | finished {oldCells newCells : List (List Nat)} :
   MolecularGraphExhaustion.PermutedCells (oldCells.map (List.map rename)) newCells →
   StatesCorrespond before after rename (.finished oldCells) (.finished newCells)

theorem stepCorrespondence (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (oldState newState : MolecularGraphCanonical.State)
 (held : StatesCorrespond before after rename oldState newState) :
 StatesCorrespond before after rename (MolecularGraphCanonical.step before oldState)
  (MolecularGraphCanonical.step after newState) := by
 cases held with
 | initial=>
  have next : ColourCorrespondence before after rename (initialSuccessor before) (initialSuccessor after) :=
   ⟨initialSuccessorSupport before,initialSuccessorSupport after,
    initialSuccessorFinite before after rename injective bondsHeld endpoints atomsHeld domainHeld⟩
  have stop := initialStableFinite before after rename atomsHeld domainHeld _ _ next.values
  change StatesCorrespond before after rename
   (if initialStable before (initialSuccessor before)=true then .finished (cells (initialSuccessor before)) else .refining (initialSuccessor before))
   (if initialStable after (initialSuccessor after)=true then .finished (cells (initialSuccessor after)) else .refining (initialSuccessor after))
  rw [stop]
  by_cases done : initialStable before (initialSuccessor before)=true
  · simp only [ite_eq_left done]
    exact StatesCorrespond.finished (correspondingCells before after rename domainHeld _ _ next)
  · simp only [ite_eq_right done]
    exact StatesCorrespond.refining next
 | @refining oldColours newColours colours=>
  have next : ColourCorrespondence before after rename (successor before oldColours) (successor after newColours) :=
   ⟨laterSuccessorSupport before oldColours,laterSuccessorSupport after newColours,
    laterSuccessorFinite before after rename injective bondsHeld endpoints atomsHeld domainHeld oldColours newColours colours.values⟩
  have prior : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1))→
   (MolecularGraphEnumeration.atIndex newColours (rename p-1)).getD 0=
   (MolecularGraphEnumeration.atIndex oldColours (p-1)).getD 0 := by
   intro p hp; rw [colours.oldSupport] at hp; exact colours.values p hp
  have later : ∀p,p∈((List.range oldColours.length).map (fun n=>n+1))→
   (MolecularGraphEnumeration.atIndex (successor after newColours) (rename p-1)).getD 0=
   (MolecularGraphEnumeration.atIndex (successor before oldColours) (p-1)).getD 0 := by
   intro p hp; rw [colours.oldSupport] at hp; exact next.values p hp
  have stop := stableFinite rename oldColours newColours _ _
   (colourDomains before after rename domainHeld oldColours newColours colours) prior later
  change StatesCorrespond before after rename
   (if stable oldColours (successor before oldColours)=true then .finished (cells (successor before oldColours)) else .refining (successor before oldColours))
   (if stable newColours (successor after newColours)=true then .finished (cells (successor after newColours)) else .refining (successor after newColours))
  rw [stop]
  by_cases done : stable oldColours (successor before oldColours)=true
  · simp only [ite_eq_left done]
    exact StatesCorrespond.finished (correspondingCells before after rename domainHeld _ _ next)
  · simp only [ite_eq_right done]
    exact StatesCorrespond.refining next
 | finished partition=>exact StatesCorrespond.finished partition

theorem runStepsCorrespondence (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (steps : Nat) (oldState newState : MolecularGraphCanonical.State)
 (held : StatesCorrespond before after rename oldState newState) :
 StatesCorrespond before after rename (MolecularGraphCanonical.runSteps before steps oldState)
  (MolecularGraphCanonical.runSteps after steps newState) := by
 induction steps generalizing oldState newState with
 | zero=>exact held
 | succ n ih=>exact ih _ _ (stepCorrespondence before after rename injective bondsHeld endpoints atomsHeld domainHeld oldState newState held)

theorem returnedCellsCorrespondence (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (steps : Nat) (oldCells : List (List Nat))
 (returned : MolecularGraphCanonical.runSteps before steps .initial=.finished oldCells) :
 ∃newCells,MolecularGraphCanonical.runSteps after steps .initial=.finished newCells ∧
  MolecularGraphExhaustion.PermutedCells (oldCells.map (List.map rename)) newCells := by
 have run := runStepsCorrespondence before after rename injective bondsHeld endpoints atomsHeld domainHeld steps
  .initial .initial StatesCorrespond.initial
 rw [returned] at run
 generalize output : MolecularGraphCanonical.runSteps after steps .initial = result at run
 cases run with
 | @finished old new relation=>exact ⟨new,rfl,relation⟩

private theorem filteredWitness (f : α → Option β) (xs : List α) (y : β) (h : y∈xs.filterMap f) :
 ∃x,x∈xs ∧ f x=some y := by
 induction xs with
 | nil=>cases h
 | cons x xs ih=>
  rw [List.filterMap_cons] at h
  cases value : f x with
  | none=>
   rw [value] at h
   obtain ⟨z,hz,eq⟩ := ih h
   exact ⟨z,List.Mem.tail x hz,eq⟩
  | some v=>
   rw [value] at h
   cases h with
   | head=>exact ⟨x,List.Mem.head _,value⟩
   | tail _ ht=>
    obtain ⟨z,hz,eq⟩ := ih ht
    exact ⟨z,List.Mem.tail x hz,eq⟩

theorem indexedRowInDomain (colours : List Nat) (row : Nat × Nat)
 (member : row∈MolecularGraphCellTransport.indexedColours colours) :
 row.2∈((List.range colours.length).map (fun n=>n+1)) := by
 rw [MolecularGraphCellTransport.indexedColoursFromPositions] at member
 obtain ⟨p,hp,eq⟩ := mappedWitness _ _ _ member
 cases eq
 exact hp

theorem cellPositionInDomain (colours : List Nat) (cell : List Nat) (cellHeld : cell∈cells colours)
 (p : Nat) (member : p∈cell) : p∈((List.range colours.length).map (fun n=>n+1)) := by
 rw [MolecularGraphCellTransport.cellsAreIndexedFibres] at cellHeld
 obtain ⟨rank,hr,eq⟩ := mappedWitness _ _ _ cellHeld
 cases eq
 obtain ⟨row,rowHeld,value⟩ := filteredWitness _ _ _ member
 have inDomain := indexedRowInDomain colours row rowHeld
 change (if row.1==rank then some row.2 else none)=some p at value
 split at value
 · have same := Option.some.inj value
   rw [same] at inDomain
   exact inDomain
 · cases value

def CellsWithin (graph : Graph) (partition : List (List Nat)) : Prop :=
 ∀cell,cell∈partition→∀p,p∈cell→p∈positions graph

theorem constructedCellsWithin (graph : Graph) (colours : List Nat) (support : colours.length=graph.atoms.length) :
 CellsWithin graph (cells colours) := by
 intro cell hc p hp
 have member := cellPositionInDomain colours cell hc p hp
 rw [support] at member
 exact member

def StateWithin (graph : Graph) : MolecularGraphCanonical.State → Prop
 | .initial=>True
 | .refining colours=>colours.length=graph.atoms.length
 | .finished partition=>CellsWithin graph partition

theorem stepWithin (graph : Graph) (state : MolecularGraphCanonical.State) (within : StateWithin graph state) :
 StateWithin graph (MolecularGraphCanonical.step graph state) := by
 cases state with
 | initial=>
  change StateWithin graph (if initialStable graph (initialSuccessor graph)=true then .finished (cells (initialSuccessor graph)) else .refining (initialSuccessor graph))
  split
  · exact constructedCellsWithin graph _ (initialSuccessorSupport graph)
  · exact initialSuccessorSupport graph
 | refining colours=>
  change StateWithin graph (if stable colours (successor graph colours)=true then .finished (cells (successor graph colours)) else .refining (successor graph colours))
  split
  · exact constructedCellsWithin graph _ (laterSuccessorSupport graph colours)
  · exact laterSuccessorSupport graph colours
 | finished partition=>exact within

theorem runWithin (graph : Graph) (steps : Nat) (state : MolecularGraphCanonical.State) (within : StateWithin graph state) :
 StateWithin graph (MolecularGraphCanonical.runSteps graph steps state) := by
 induction steps generalizing state with
 | zero=>exact within
 | succ n ih=>exact ih _ (stepWithin graph state within)

theorem returnedCellsWithin (graph : Graph) (steps : Nat) (partition : List (List Nat))
 (returned : MolecularGraphCanonical.runSteps graph steps .initial=.finished partition) :
 CellsWithin graph partition := by
 have kept := runWithin graph steps .initial True.intro
 rw [returned] at kept
 exact kept
end SFT.Chemistry.MolecularGraphFiniteRefinement
