import SFT.Chemistry.PolymerArchitecture
namespace SFT.Chemistry.PolymerPhaseTransition
open SFT.Physics.CapabilityValues
abbrev Row := PositiveCount × HeldLabel
abbrev Transition := Nat × String × String
def samePhase (a b : HeldLabel) : Bool :=
 SFT.Host.Text.equal a.family b.family && SFT.Host.Text.equal a.label b.label
def sameCounts : List Nat → List Nat → Bool
 | [],[]=>true
 | a::as,b::bs=>(a==b) && sameCounts as bs
 | [],_::_=>false
 | _::_,[]=>false
def changed (previous current : Row) : List Transition :=
 if samePhase previous.2 current.2 then []
 else [(current.1.value,previous.2.label,current.2.label)]
def scan (previous : Row) : List Row → List Transition
 | []=>[]
 | current::rest=>changed previous current ++ scan current rest
def phaseTrace (rows : List Row) : Except String (List Transition) :=
 let counts:=rows.map (fun row=>row.1.value)
 if rows.isEmpty || !(sameCounts counts (PolymerArchitecture.sorted counts)) then
 .error "polymer phase record requires ordered positive states"
 else match rows with
 | []=>.error "polymer phase record requires ordered positive states"
 | first::rest=>.ok (scan first rest)
theorem emptyRejected : phaseTrace [] =
 .error "polymer phase record requires ordered positive states" := rfl
theorem terminalScan (previous : Row) : scan previous []=[] := rfl
theorem completeAdjacentScan (previous current : Row) (rest : List Row) :
 scan previous (current::rest)=changed previous current++scan current rest := rfl
theorem unchangedOmitted (previous current : Row) (h:samePhase previous.2 current.2=true) :
 changed previous current=[] := by rw [changed,h]; rfl
theorem changeRetained (previous current : Row) (h:samePhase previous.2 current.2=false) :
 changed previous current=[(current.1.value,previous.2.label,current.2.label)] := by rw [changed,h]; rfl
def lastRow (previous : Row) : List Row → Row
 | []=>previous
 | current::rest=>lastRow current rest
theorem traceAppend (previous : Row) (rows : List Row) (last : Row) :
 scan previous (rows++[last]) = scan previous rows ++
 changed (lastRow previous rows) last := by
 induction rows generalizing previous with
 | nil=>
  change changed previous last ++ [] = changed previous last
  cases h:samePhase previous.2 last.2 <;> rw [changed,h] <;> rfl
 | cons current rest ih=>
  change changed previous current ++ scan current (rest++[last]) =
   (changed previous current ++ scan current rest) ++ changed _ last
  rw [ih]
  cases h:samePhase previous.2 current.2 <;> rw [changed,h] <;> rfl
def phaseA : HeldLabel := ⟨"polymer-phase","a",rfl,rfl⟩
def phaseB : HeldLabel := ⟨"polymer-phase","b",rfl,rfl⟩
def originalRows : List Row := [(⟨1,by decide⟩,phaseA),(⟨2,by decide⟩,phaseB),(⟨3,by decide⟩,phaseB)]
theorem originalTrace : phaseTrace originalRows = .ok [(2,"a","b")] := rfl
end SFT.Chemistry.PolymerPhaseTransition
