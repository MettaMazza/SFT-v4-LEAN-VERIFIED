import SFT.Chemistry.ConstitutionalIsomer
import SFT.Chemistry.ChemicalSubstructure
namespace SFT.Chemistry.StereoisomerEnumeration
open SFT.Host MolecularGraphCarrier MolecularGraphEnumeration ConstitutionalIsomer
open SFT.Physics.CapabilityValues
-- Original enumerate_stereoisomers: complete product in original fibre order.
def handWords : Nat → List (List String)
 | 0=>[[]]
 | n+1=>(handWords n).map (List.cons "fibre-a") ++ (handWords n).map (List.cons "fibre-b")
def centrePositions (centres : List PositiveCount) : List Nat := centres.map (fun c=>c.value)
def supportAdmitted (graph : Graph) (centres : List PositiveCount) : Bool :=
 ChemicalSubstructure.distinctImages (centrePositions centres) &&
 !(centrePositions centres).any (fun position=>position > graph.atoms.length)
def assignedOrientation (assignment : List (Nat × String)) (position : Nat) (original : String) : String :=
 ((assignment.find? (fun row=>row.1==position)).map Prod.snd).getD original
def stereoCandidate (graph : Graph) (centres : List PositiveCount) (hands : List String) : Except String Graph := do
 let assignment := (centrePositions centres).zip hands
 let atoms ← graph.atoms.zipIdx.mapM fun (atom,index)=>
  constructAtom atom.element atom.isotope atom.chargeHand atom.chargeMagnitude
   (assignedOrientation assignment (index+1) atom.orientation)
 constructGraph atoms graph.bonds
def collectStereo (graph : Graph) (centres : List PositiveCount) : List (List String) → Representatives → Except String Representatives
 | [],rows=>pure rows
 | hands::rest,rows=>do
  let candidate ← stereoCandidate graph centres hands
  let code ← MolecularGraphRuntime.canonicalGraphCode candidate
  collectStereo graph centres rest (retainFirst rows code candidate)
def enumerateStereoisomers (graph : Graph) (centres : List PositiveCount) : Except String (List Graph) := do
 if !supportAdmitted graph centres then throw "stereocentre support is invalid"
 let rows ← collectStereo graph centres (handWords centres.length) []
 pure ((sortRepresentatives rows).map Prod.snd)

inductive FibreAssignment : Nat → List String → Prop where
 | nil : FibreAssignment 0 []
 | a {n word} : FibreAssignment n word → FibreAssignment (n+1) ("fibre-a"::word)
 | b {n word} : FibreAssignment n word → FibreAssignment (n+1) ("fibre-b"::word)
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
private theorem appendOrigin (xs ys : List α) (x : α) (h : x∈xs++ys) : x∈xs ∨ x∈ys := by
 induction xs with
 | nil=>exact Or.inr h
 | cons a xs ih=>cases h with
   | head=>exact Or.inl (List.Mem.head _)
   | tail _ h=>cases ih h with
     | inl h=>exact Or.inl (List.Mem.tail _ h)
     | inr h=>exact Or.inr h
theorem handCensusSound (n : Nat) (word : List String) (held : word∈handWords n) : FibreAssignment n word := by
 induction n generalizing word with
 | zero=>cases held with
   | head=>exact .nil
   | tail _ h=>cases h
 | succ n ih=>
  cases appendOrigin _ _ word held with
  | inl h=>
   obtain ⟨rest,member,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
   cases same
   exact .a (ih rest member)
  | inr h=>
   obtain ⟨rest,member,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
   cases same
   exact .b (ih rest member)
theorem handCensusComplete (n : Nat) (word : List String) (admitted : FibreAssignment n word) : word∈handWords n := by
 induction admitted with
 | nil=>exact List.Mem.head _
 | a h ih=>exact SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ (mapped _ ih)
 | b h ih=>exact SFT.Foundation.Count.TraceDerivation.memAppendRight _ _ _ (mapped _ ih)
theorem handCensusExact (n : Nat) (word : List String) : word∈handWords n ↔ FibreAssignment n word :=
 ⟨handCensusSound n word,handCensusComplete n word⟩
theorem assignmentLength (n : Nat) (word : List String) (h : FibreAssignment n word) : word.length=n := by
 induction h with
 | nil=>rfl
 | a h ih=>exact congrArg Nat.succ ih
 | b h ih=>exact congrArg Nat.succ ih
theorem noCentresOneAssignment : handWords 0=[[]] := rfl
theorem invalidSupportRejected (graph : Graph) (centres : List PositiveCount)
 (bad : supportAdmitted graph centres=false) : enumerateStereoisomers graph centres=
 .error "stereocentre support is invalid" := by
 unfold enumerateStereoisomers
 rw [bad]; rfl
end SFT.Chemistry.StereoisomerEnumeration
