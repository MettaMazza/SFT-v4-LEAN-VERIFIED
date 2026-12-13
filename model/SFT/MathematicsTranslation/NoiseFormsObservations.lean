import SFT.MathematicsTranslation.RepresentationObservations
import SFT.Host.Utf8Append

local instance SFT.MathematicsTranslation.NoiseFormsObservations.utf8Append : Append String := ⟨SFT.Host.Utf8Append.append⟩
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.NoiseForms
abbrev Word := List String
abbrev Change := Nat × String × String
set_option genInjectivity false in
inductive Trace where | emptyOne | changes (xs : List Change) deriving BEq

theorem _root_.SFT.MathematicsTranslation.NoiseForms.Trace.changes.inj : ∀ {xs xs_1 : List SFT.MathematicsTranslation.NoiseForms.Change},
  SFT.MathematicsTranslation.NoiseForms.Trace.changes xs = SFT.MathematicsTranslation.NoiseForms.Trace.changes xs_1 →
    xs = xs_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.NoiseForms.Trace.changes.inj_iff : ∀ (xs xs_1 : List SFT.MathematicsTranslation.NoiseForms.Change),
  SFT.MathematicsTranslation.NoiseForms.Trace.changes xs = SFT.MathematicsTranslation.NoiseForms.Trace.changes xs_1 ↔
    xs = xs_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.NoiseForms.Trace.changes.inj
  · rintro rfl
    rfl
def changed (s w : Word) := (s.zip w).zipIdx.filterMap fun ((a,b),i) => if a != b then some (i+1,a,b) else none
def trace (s w : Word) : Except String Trace :=
 if s.length != w.length then .error "error comparison requires common positions" else
 let xs := changed s w
 .ok (if xs.isEmpty then .emptyOne else .changes xs)
def applyMask (w : Word) (ps : List Nat) := w.zipIdx.map fun (s,i) => if ps.contains (i+1) then (if s=="L" then "R" else "L") else s
def combinations {α} : List α → Nat → List (List α)
 | _,0 => [[]]
 | [],_+1 => []
 | x::xs,k+1 => ((combinations xs k).map (x::·)) ++ combinations xs (k+1)
def maskRows (width budget : Nat) := (List.range' 1 budget).flatMap (combinations (List.range' 1 width))
def masks (w b : Nat) : Except String (List (List Nat)) :=
 if w<1 || b<1 then .error "mask width and budget are positive" else .ok (maskRows w b)
def predClass (ws : List Word) (acts : List (List Nat)) (w : Word) := ws.filter fun s => acts.any fun m => applyMask s m == w
def contiguous (ps : List Nat) := !ps.isEmpty && ps == List.range' ps.head! ps.length
def budget (s w : Word) (b : Nat) := (trace s w).toOption.any fun t => match t with | .emptyOne => true | .changes xs => xs.length ≤ b
def a := List.replicate 3 "L"
def b := List.replicate 3 "R"
def code := [a,b]
def rll := ["R","L","L"]
def rlr := ["R","L","R"]
def m3 := (masks 3 1).toOption.getD []
def m4 := (masks 4 1).toOption.getD []
def four := List.replicate 4 "L"
def actionE := ("erasure",2,"L","absent")
def actionS := ("substitution",2,"L","R")
def position (t : Trace) := match t with | .emptyOne => none | .changes xs => xs.head?.map Prod.fst
def observation : Nat → Bool
 | 1 => predClass code [[1],[2,3]] rll == code
 | 2 => (trace a rll).toOption == some (.changes [(1,"L","R")]) && (trace a a).toOption == some .emptyOne
 | 3 => m3 == [[1],[2],[3]] && (m3.map (applyMask a)).eraseDups.length==3
 | 4 => applyMask (applyMask a [1]) [3]==rlr && (trace a rlr).toOption==some (.changes [(1,"L","R"),(3,"L","R")])
 | 5 => code.all fun w => m3.all fun m => !code.contains (applyMask w m)
 | 6 => (m3.map fun m => ((trace a (applyMask a m)).toOption.bind position))==[some 1,some 2,some 3]
 | 7 => code.all fun w => m3.all fun m => (predClass code m3 (applyMask w m)).length==1
 | 8 => actionE != actionS && ([actionE.1,toString actionE.2.1,actionE.2.2.1,actionE.2.2.2].length == [actionS.1,toString actionS.2.1,actionS.2.2.1,actionS.2.2.2].length) && [actionS.1,toString actionS.2.1,actionS.2.2.1,actionS.2.2.2].length==4
 | 9 => ((combinations [1,2,3] 2).filter contiguous)==[[1,2],[2,3]] && !contiguous [1,3]
 | 10 => m4.length==4 && Representation.sameSet m4 [[1],[2],[3],[4]]
 | 11 => m4.all (fun m => budget four (applyMask four m) 1) && !budget four (applyMask four [1,3]) 1
 | 12 => (List.range' 1 12).length==12 && m3.length==3 && m3.all (fun m => !code.contains (applyMask a m))
 | _ => false
end SFT.MathematicsTranslation.NoiseForms
