import SFT.Chemistry.StereoisomerEnumeration
import SFT.Chemistry.ConstitutionalIsomerCollection
namespace SFT.Chemistry.StereoisomerCollection
open StereoisomerEnumeration MolecularGraphCarrier MolecularGraphEnumeration
open ConstitutionalIsomer ConstitutionalIsomerCollection
open SFT.Physics.CapabilityValues

def GeneratedStereoKey (graph : Graph) (centres : List PositiveCount) (hands : List String) (key : Code) : Prop :=
 ∃ candidate,stereoCandidate graph centres hands=.ok candidate ∧ MolecularGraphRuntime.canonicalGraphCode candidate=.ok key

theorem collectedStereoKeysExact (graph : Graph) (centres : List PositiveCount) (input : List (List String))
 (before after : Representatives) (completed : collectStereo graph centres input before=.ok after) (key : Code) :
 KeyPresent key after ↔ KeyPresent key before ∨ ∃ hands,hands∈input ∧ GeneratedStereoKey graph centres hands key := by
 induction input generalizing before after with
 | nil=>cases completed
        constructor
        · intro h; exact Or.inl h
        · intro h; cases h with
          | inl h=>exact h
          | inr h=>obtain ⟨hands,held,_⟩ := h; cases held
 | cons hands rest ih=>
  unfold collectStereo at completed
  cases built : stereoCandidate graph centres hands with
  | error error=>rw [built] at completed; cases completed
  | ok candidate=>
   rw [built] at completed
   dsimp only [Bind.bind,Except.bind] at completed
   cases encoded : MolecularGraphRuntime.canonicalGraphCode candidate with
   | error error=>rw [encoded] at completed; cases completed
   | ok code=>
    rw [encoded] at completed
    have tail := ih (retainFirst before code candidate) after completed
    constructor
    · intro h; cases tail.mp h with
      | inl h=>cases (retainedKeyExact before code key candidate).mp h with
        | inl h=>exact Or.inl h
        | inr same=>cases same; exact Or.inr ⟨hands,List.Mem.head _,candidate,built,encoded⟩
      | inr h=>obtain ⟨word,held,hg⟩ := h; exact Or.inr ⟨word,List.Mem.tail _ held,hg⟩
    · intro h; apply tail.mpr
      cases h with
      | inl h=>exact Or.inl ((retainedKeyExact before code key candidate).mpr (Or.inl h))
      | inr h=>
       obtain ⟨word,held,out,hmade,hcode⟩ := h
       cases held with
       | head=>
        rw [built] at hmade
        cases hmade
        rw [encoded] at hcode
        cases hcode
        exact Or.inl ((retainedKeyExact before _ _ candidate).mpr (Or.inr rfl))
       | tail _ held=>exact Or.inr ⟨word,held,out,hmade,hcode⟩

theorem collectedStereoRowOrigin (graph : Graph) (centres : List PositiveCount) (input : List (List String))
 (before after : Representatives) (completed : collectStereo graph centres input before=.ok after)
 (row : Code × Graph) (held : row∈after) : row∈before ∨ ∃ hands,hands∈input ∧
 stereoCandidate graph centres hands=.ok row.2 ∧ MolecularGraphRuntime.canonicalGraphCode row.2=.ok row.1 := by
 induction input generalizing before after with
 | nil=>cases completed; exact Or.inl held
 | cons hands rest ih=>
  unfold collectStereo at completed
  cases built : stereoCandidate graph centres hands with
  | error error=>rw [built] at completed; cases completed
  | ok candidate=>
   rw [built] at completed
   dsimp only [Bind.bind,Except.bind] at completed
   cases encoded : MolecularGraphRuntime.canonicalGraphCode candidate with
   | error error=>rw [encoded] at completed; cases completed
   | ok code=>
    rw [encoded] at completed
    cases ih (retainFirst before code candidate) after completed held with
    | inl h=>cases retainedRowOrigin before code candidate row h with
      | inl h=>exact Or.inl h
      | inr same=>cases same; exact Or.inr ⟨hands,List.Mem.head _,built,encoded⟩
    | inr h=>obtain ⟨word,member,hg,hc⟩ := h; exact Or.inr ⟨word,List.Mem.tail _ member,hg,hc⟩
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)

theorem everyReturnedStereoGenerated (graph : Graph) (centres : List PositiveCount) (graphs : List Graph)
 (returned : enumerateStereoisomers graph centres=.ok graphs) (candidate : Graph) (held : candidate∈graphs) :
 ∃ hands,FibreAssignment centres.length hands ∧ stereoCandidate graph centres hands=.ok candidate := by
 unfold enumerateStereoisomers at returned
 split at returned
 · cases returned
 · cases collected : collectStereo graph centres (handWords centres.length) [] with
   | error error=>rw [collected] at returned; cases returned
   | ok rows=>
    rw [collected] at returned
    cases returned
    obtain ⟨row,member,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ held
    have original := (sortedRepresentativeExact rows row).mp member
    cases collectedStereoRowOrigin graph centres _ [] rows collected row original with
    | inl impossible=>cases impossible
    | inr source=>
     obtain ⟨hands,member,hg,_⟩ := source
     exact ⟨hands,handCensusSound _ _ member,same ▸ hg⟩

theorem everyGeneratedStereoClassReturned (graph : Graph) (centres : List PositiveCount) (graphs : List Graph)
 (returned : enumerateStereoisomers graph centres=.ok graphs) (hands : List String) (key : Code)
 (assignment : FibreAssignment centres.length hands) (generated : GeneratedStereoKey graph centres hands key) :
 ∃ candidate,candidate∈graphs ∧ MolecularGraphRuntime.canonicalGraphCode candidate=.ok key := by
 unfold enumerateStereoisomers at returned
 split at returned
 · cases returned
 · cases collected : collectStereo graph centres (handWords centres.length) [] with
   | error error=>rw [collected] at returned; cases returned
   | ok rows=>
    rw [collected] at returned
    cases returned
    have kept := (collectedStereoKeysExact graph centres _ [] rows collected key).mpr
     (Or.inr ⟨hands,handCensusComplete _ _ assignment,generated⟩)
    obtain ⟨candidate,member⟩ := kept
    cases collectedStereoRowOrigin graph centres _ [] rows collected (key,candidate) member with
    | inl impossible=>cases impossible
    | inr source=>
     obtain ⟨word,held,hg,hcode⟩ := source
     exact ⟨candidate,mapped Prod.snd ((sortedRepresentativeExact rows (key,candidate)).mpr member),hcode⟩
end SFT.Chemistry.StereoisomerCollection
