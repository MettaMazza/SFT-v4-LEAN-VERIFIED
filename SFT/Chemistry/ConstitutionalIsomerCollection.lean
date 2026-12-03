import SFT.Chemistry.ConstitutionalIsomerCensus
namespace SFT.Chemistry.ConstitutionalIsomerCollection
open ConstitutionalIsomer MolecularGraphCarrier MolecularGraphEnumeration
private theorem anyOrigin (p : α → Bool) (xs : List α) (h : xs.any p=true) :
 ∃ x,x∈xs ∧ p x=true := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>
  change (p a || xs.any p)=true at h
  cases ha : p a with
  | true=>exact ⟨a,List.Mem.head _,ha⟩
  | false=>rw [ha] at h
           obtain ⟨x,hx,hp⟩ := ih h
           exact ⟨x,List.Mem.tail _ hx,hp⟩
private theorem appendOrigin (xs ys : List α) (x : α) (h : x∈xs++ys) : x∈xs ∨ x∈ys := by
 induction xs with
 | nil=>exact Or.inr h
 | cons a xs ih=>cases h with
   | head=>exact Or.inl (List.Mem.head _)
   | tail _ h=>cases ih h with
     | inl h=>exact Or.inl (List.Mem.tail _ h)
     | inr h=>exact Or.inr h

def KeyPresent (key : Code) (rows : Representatives) : Prop :=
 ∃ graph,(key,graph)∈rows
private theorem presentFromAny (rows : Representatives) (key : Code)
 (h : rows.any (fun row=>codeEqual row.1 key)=true) : KeyPresent key rows := by
 obtain ⟨row,held,same⟩ := anyOrigin _ rows h
 have eq := (codeEqualityExact row.1 key).mp same
 cases row with
 | mk code graph=>dsimp at eq; cases eq; exact ⟨graph,held⟩
theorem retainedKeyExact (rows : Representatives) (code key : Code) (graph : Graph) :
 KeyPresent key (retainFirst rows code graph) ↔ KeyPresent key rows ∨ key=code := by
 unfold retainFirst
 split
 · rename_i existing
   constructor
   · intro h; exact Or.inl h
   · intro h; cases h with
     | inl h=>exact h
     | inr same=>cases same; exact presentFromAny rows _ existing
 · constructor
   · intro ⟨g,held⟩
     cases appendOrigin rows [(code,graph)] (key,g) held with
     | inl h=>exact Or.inl ⟨g,h⟩
     | inr h=>cases h with
       | head=>exact Or.inr rfl
       | tail _ h=>cases h
   · intro h; cases h with
     | inl h=>obtain ⟨g,held⟩ := h; exact ⟨g,SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held⟩
     | inr same=>cases same
                 exact ⟨graph,SFT.Foundation.Count.TraceDerivation.memAppendRight _ _ _ (List.Mem.head _)⟩
def GeneratedKey (elements : List String) (edges : List Edge) (mask : Nat) (key : Code) : Prop :=
 ∃ graph,candidate elements edges mask=.ok (some graph) ∧
 MolecularGraphRuntime.canonicalGraphCode graph=.ok key
-- The actual collect loop neither loses a new canonical class nor invents one.
theorem collectedKeysExact (elements : List String) (edges : List Edge)
 (input : List Nat) (before after : Representatives)
 (completed : collect elements edges input before=.ok after) (key : Code) :
 KeyPresent key after ↔ KeyPresent key before ∨ ∃ mask,mask∈input ∧ GeneratedKey elements edges mask key := by
 induction input generalizing before after with
 | nil=>cases completed
        constructor
        · intro h; exact Or.inl h
        · intro h; cases h with
          | inl h=>exact h
          | inr h=>obtain ⟨m,hm,_⟩ := h; cases hm
 | cons mask rest ih=>
  unfold collect at completed
  cases choice : candidate elements edges mask with
  | error error=>rw [choice] at completed; cases completed
  | ok value=>
   rw [choice] at completed
   dsimp only [Bind.bind,Except.bind] at completed
   cases value with
   | none=>
    have tail := ih before after completed
    constructor
    · intro h; cases tail.mp h with
      | inl h=>exact Or.inl h
      | inr h=>obtain ⟨m,hm,hg⟩ := h; exact Or.inr ⟨m,List.Mem.tail _ hm,hg⟩
    · intro h; apply tail.mpr
      cases h with
      | inl h=>exact Or.inl h
      | inr h=>
       obtain ⟨m,hm,g,hmade,hcode⟩ := h
       cases hm with
       | head=>rw [choice] at hmade; cases hmade
       | tail _ hm=>exact Or.inr ⟨m,hm,g,hmade,hcode⟩
   | some graph=>
    dsimp only at completed
    cases encoded : MolecularGraphRuntime.canonicalGraphCode graph with
    | error error=>rw [encoded] at completed; cases completed
    | ok code=>
     rw [encoded] at completed
     have tail := ih (retainFirst before code graph) after completed
     constructor
     · intro h; cases tail.mp h with
       | inl h=>cases (retainedKeyExact before code key graph).mp h with
         | inl h=>exact Or.inl h
         | inr same=>cases same; exact Or.inr ⟨mask,List.Mem.head _,graph,choice,encoded⟩
       | inr h=>obtain ⟨m,hm,hg⟩ := h; exact Or.inr ⟨m,List.Mem.tail _ hm,hg⟩
     · intro h; apply tail.mpr
       cases h with
       | inl h=>exact Or.inl ((retainedKeyExact before code key graph).mpr (Or.inl h))
       | inr h=>
        obtain ⟨m,hm,g,hmade,hcode⟩ := h
        cases hm with
        | head=>
         rw [choice] at hmade
         cases hmade
         rw [encoded] at hcode
         cases hcode
         exact Or.inl ((retainedKeyExact before _ _ graph).mpr (Or.inr rfl))
        | tail _ hm=>exact Or.inr ⟨m,hm,g,hmade,hcode⟩
theorem retainedRowOrigin (before : Representatives) (code : Code) (graph : Graph) (row : Code × Graph)
 (held : row∈retainFirst before code graph) : row∈before ∨ row=(code,graph) := by
 unfold retainFirst at held
 split at held
 · exact Or.inl held
 · cases appendOrigin before [(code,graph)] row held with
   | inl h=>exact Or.inl h
   | inr h=>cases h with
     | head=>exact Or.inr rfl
     | tail _ h=>cases h

theorem collectedRowOrigin (elements : List String) (edges : List Edge)
 (input : List Nat) (before after : Representatives)
 (completed : collect elements edges input before=.ok after) (row : Code × Graph)
 (held : row∈after) : row∈before ∨ ∃ mask,mask∈input ∧
 candidate elements edges mask=.ok (some row.2) ∧ MolecularGraphRuntime.canonicalGraphCode row.2=.ok row.1 := by
 induction input generalizing before after with
 | nil=>cases completed; exact Or.inl held
 | cons mask rest ih=>
  unfold collect at completed
  cases choice : candidate elements edges mask with
  | error error=>rw [choice] at completed; cases completed
  | ok value=>
   rw [choice] at completed
   dsimp only [Bind.bind,Except.bind] at completed
   cases value with
   | none=>cases ih before after completed held with
     | inl h=>exact Or.inl h
     | inr h=>obtain ⟨m,hm,hg,hc⟩ := h; exact Or.inr ⟨m,List.Mem.tail _ hm,hg,hc⟩
   | some graph=>
    dsimp only at completed
    cases encoded : MolecularGraphRuntime.canonicalGraphCode graph with
    | error error=>rw [encoded] at completed; cases completed
    | ok code=>
     rw [encoded] at completed
     cases ih (retainFirst before code graph) after completed held with
     | inl h=>cases retainedRowOrigin before code graph row h with
       | inl h=>exact Or.inl h
       | inr same=>cases same; exact Or.inr ⟨mask,List.Mem.head _,choice,encoded⟩
     | inr h=>obtain ⟨m,hm,hg,hc⟩ := h; exact Or.inr ⟨m,List.Mem.tail _ hm,hg,hc⟩

private theorem inserted (row value : Code × Graph) (rows : Representatives) :
 value∈insertRepresentative row rows ↔ value∈row::rows := by
 induction rows with
 | nil=>exact ⟨id,id⟩
 | cons first rest ih=>
  rw [insertRepresentative]
  split
  · exact ⟨id,id⟩
  · constructor
    · intro h; cases h with
      | head=>exact List.Mem.tail _ (List.Mem.head _)
      | tail _ h=>cases ih.mp h with
        | head=>exact List.Mem.head _
        | tail _ h=>exact List.Mem.tail _ (List.Mem.tail _ h)
    · intro h; cases h with
      | head=>exact List.Mem.tail _ (ih.mpr (List.Mem.head _))
      | tail _ h=>cases h with
        | head=>exact List.Mem.head _
        | tail _ h=>exact List.Mem.tail _ (ih.mpr (List.Mem.tail _ h))
theorem sortedRepresentativeExact (rows : Representatives) (row : Code × Graph) :
 row∈sortRepresentatives rows ↔ row∈rows := by
 induction rows with
 | nil=>exact ⟨id,id⟩
 | cons first rest ih=>
  constructor
  · intro h; cases (inserted first row _).mp h with
    | head=>exact List.Mem.head _
    | tail _ h=>exact List.Mem.tail _ (ih.mp h)
  · intro h; apply (inserted first row _).mpr
    cases h with
    | head=>exact List.Mem.head _
    | tail _ h=>exact List.Mem.tail _ (ih.mpr h)

-- End-to-end source correspondence for the successfully completed census.
theorem everyReturnedGraphGenerated (elements : List String) (graphs : List Graph)
 (returned : enumerateConstitutionalGraphs elements=.ok graphs) (graph : Graph) (held : graph∈graphs) :
 ∃ mask,0<mask ∧ mask<2^(edgePairs (carrierPositions elements.length)).length ∧
 candidate elements (edgePairs (carrierPositions elements.length)) mask=.ok (some graph) := by
 unfold enumerateConstitutionalGraphs at returned
 split at returned
 · cases returned
 · dsimp only at returned
   cases collected : collect elements (edgePairs (carrierPositions elements.length))
     (masks (edgePairs (carrierPositions elements.length)).length) [] with
   | error error=>rw [collected] at returned; cases returned
   | ok rows=>
    rw [collected] at returned
    cases returned
    obtain ⟨row,hmapped,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ held
    have original := (sortedRepresentativeExact rows row).mp hmapped
    cases collectedRowOrigin elements _ _ [] rows collected row original with
    | inl h=>cases h
    | inr h=>
     obtain ⟨mask,hm,hg,_⟩ := h
     have bound := (ConstitutionalIsomerCensus.maskCensusExact _ _).mp hm
     exact ⟨mask,bound.1,bound.2,same ▸ hg⟩
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)

theorem everyGeneratedClassReturned (elements : List String) (graphs : List Graph)
 (returned : enumerateConstitutionalGraphs elements=.ok graphs) (mask : Nat) (key : Code)
 (positive : 0<mask) (bound : mask<2^(edgePairs (carrierPositions elements.length)).length)
 (generated : GeneratedKey elements (edgePairs (carrierPositions elements.length)) mask key) :
 ∃ graph,graph∈graphs ∧ MolecularGraphRuntime.canonicalGraphCode graph=.ok key := by
 unfold enumerateConstitutionalGraphs at returned
 split at returned
 · cases returned
 · dsimp only at returned
   cases collected : collect elements (edgePairs (carrierPositions elements.length))
     (masks (edgePairs (carrierPositions elements.length)).length) [] with
   | error error=>rw [collected] at returned; cases returned
   | ok rows=>
    rw [collected] at returned
    cases returned
    have maskHeld := (ConstitutionalIsomerCensus.maskCensusExact _ _).mpr ⟨positive,bound⟩
    have kept := (collectedKeysExact elements _ _ [] rows collected key).mpr (Or.inr ⟨mask,maskHeld,generated⟩)
    obtain ⟨graph,held⟩ := kept
    have original := collectedRowOrigin elements _ _ [] rows collected (key,graph) held
    cases original with
    | inl impossible=>cases impossible
    | inr source=>
     obtain ⟨m,hm,hg,hcode⟩ := source
     exact ⟨graph,mapped Prod.snd ((sortedRepresentativeExact rows (key,graph)).mpr held),hcode⟩
end SFT.Chemistry.ConstitutionalIsomerCollection
