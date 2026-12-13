import SFT.Chemistry.PolymerArchitecture
namespace SFT.Chemistry.PolymerGelation
open SFT.Physics.CapabilityValues
open PolymerArchitecture (Graph components)
def touches (component boundary : List Nat) : Bool := component.any (fun n=>boundary.any (fun m=>n==m))
def bridges (component inlet outlet : List Nat) : Bool := touches component inlet && touches component outlet
def select (inlet outlet : List Nat) : List (List Nat) → Option (List Nat)
 | []=>none
 | first::rest=>if bridges first inlet outlet then some first else select inlet outlet rest
def connectedLabel : HeldLabel := ⟨"polymer-gelation","finite-boundaries-connected",rfl,rfl⟩
def separatedLabel : HeldLabel := ⟨"polymer-gelation","finite-boundaries-not-connected",rfl,rfl⟩
abbrev Certificate := HeldLabel×Option (List Nat)
def certificate (graph : Graph) (inlet outlet : List PositiveCount) : Except String Certificate :=
 let left:=inlet.map PositiveCount.value
 let right:=outlet.map PositiveCount.value
 if left.isEmpty || right.isEmpty || touches left right then
 .error "finite gel test requires disjoint positive boundaries"
 else match select left right (components graph) with
 | some component=>.ok (connectedLabel,some component)
 | none=>.ok (separatedLabel,none)
theorem selectedMember (inlet outlet : List Nat) (cs : List (List Nat)) (component : List Nat)
 (chosen : select inlet outlet cs=some component) : component∈cs := by
 induction cs with
 | nil=>cases chosen
 | cons first rest ih=>
   cases h:bridges first inlet outlet with
   | true=>rw [select,h] at chosen; cases Option.some.inj chosen; exact .head _
   | false=>rw [select,h] at chosen; exact .tail _ (ih chosen)
theorem selectedBridges (inlet outlet : List Nat) (cs : List (List Nat)) (component : List Nat)
 (chosen : select inlet outlet cs=some component) : bridges component inlet outlet=true := by
 induction cs with
 | nil=>cases chosen
 | cons first rest ih=>
   cases h:bridges first inlet outlet with
   | true=>rw [select,h] at chosen; cases Option.some.inj chosen; exact h
   | false=>rw [select,h] at chosen; exact ih chosen
theorem noneExactly (inlet outlet : List Nat) (cs : List (List Nat)) :
 select inlet outlet cs=none ↔ ∀ component∈cs, bridges component inlet outlet=false := by
 induction cs with
 | nil=>
   constructor
   · intro _ component member; cases member
   · intro _; rfl
 | cons first rest ih=>
   cases h:bridges first inlet outlet with
   | true=>
     constructor
     · intro absent; rw [select,h] at absent; cases absent
     · intro all
       have contradiction:=all first (.head _)
       rw [h] at contradiction; cases contradiction
   | false=>
     rw [select,h]
     constructor
     · intro absent component member
       cases member with
       | head=>exact h
       | tail _ held=>exact ih.mp absent component held
     · intro all
       exact ih.mpr (fun component held=>all component (.tail first held))
theorem firstConnectingComponent (inlet outlet : List Nat) (priorRows : List (List Nat))
 (component : List Nat) (suffix : List (List Nat))
 (prior : ∀ c∈priorRows, bridges c inlet outlet=false)
 (connects : bridges component inlet outlet=true) :
 select inlet outlet (priorRows++component::suffix)=some component := by
 induction priorRows with
 | nil=>rw [List.nil_append,select,connects];rfl
 | cons first rest ih=>
   change select inlet outlet (first::(rest++component::suffix))=_
   rw [select,prior first (.head _)]
   exact ih (fun c h=>prior c (.tail first h))
theorem originalCertificate : certificate PolymerArchitecture.originalGraph [⟨1,by decide⟩] [⟨5,by decide⟩]=
 .ok (connectedLabel,some [1,2,3,4,5,6]) := by
 unfold certificate
 rw [PolymerArchitecture.originalComponents]
 rfl
theorem emptyInletRejected (graph : Graph) (outlet : List PositiveCount) : certificate graph [] outlet=
 .error "finite gel test requires disjoint positive boundaries" := rfl
end SFT.Chemistry.PolymerGelation
