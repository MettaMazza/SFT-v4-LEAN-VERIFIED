import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.ReversibleKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumStateOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Word := List String
abbrev Support := List Word
abbrev State := List (Word × String)
def labels := ["held","returned"]
def phases := ["phase-held","phase-returned"]
def productWords : Nat → Support
 | 0 => [[]]
 | n+1 => labels.flatMap fun x => (productWords n).map (x :: ·)
def words (n : Nat) := if n==0 then none else some (productWords n)
def canonical (s : State) := if !s.isEmpty && (s.map Prod.fst).eraseDups.length == s.length then some (FiniteSort.sort s (fun a b => if a.1 == b.1 then SFT.Host.Text.le a.2 b.2 else List.lex a.1 b.1 (fun x y => !(SFT.Host.Text.le y x)))) else none
def prod (l r : Support) := l.flatMap fun a => r.map (a ++ ·)
def marginal (s : Support) (k : Nat) (side : String) :=
 if side=="left" then some ((s.map (·.take k)).eraseDups) else
 if side=="right" then some ((s.map (·.drop k)).eraseDups) else none
def sameSet {α : Type} [BEq α] (l r : List α) := l.all r.contains && r.all l.contains
def factor (s : Support) (k : Nat) := ((marginal s k "left").bind fun l => (marginal s k "right").map (prod l ·)).any (sameSet s ·)
def step (p : String) := if p=="phase-held" then "phase-returned" else "phase-held"
def relative (s : State) := s.head?.map fun (r : Word × String) => s.map fun (p : Word × String) => if p.2==r.2 then "same" else "distinct"
abbrev Key := Sum String (String × String)
local instance : BEq Key where
  beq x y := match x,y with
    | .inl a,.inl b => a == b
    | .inr a,.inr b => a == b
    | _,_ => false
def merge (rows : List (String × String × String)) (retain : Bool) :=
 rows.foldl (init:=([] : List (Key × List String))) fun (groups : List (Key × List String)) (row : String × String × String) =>
  let (path,image,phase) := row
  let key:Key:=if retain then .inr (path,image) else .inl image
  if groups.any (fun item => item.1==key) then groups.map (fun (k,ps) => (k,if k==key then ps++[phase] else ps))
  else groups++[(key,[phase])]
def observe (w : Word) (cs : List (Support × String)) :=
 match cs.filter (fun (members,_) => members.contains w) with
 | [(_,label)] => some label
 | _ => none
def pair : Support := [["held","held"],["returned","returned"]]
def triple : Support := [["held","held","held"],["returned","returned","returned"]]
def halves : Support := [["held"],["returned"]]
def classes : List (Support × String) := [([["held"]],"class-held"),([["returned"]],"class-returned")]
def sampleState : State := [(["held"],"phase-held"),(["returned"],"phase-returned")]
def paths (p : String) := [("a","image","phase-held"),("b","image",p)]
def observation : Nat → Bool
 | 1 => labels.length==2 && (labels.drop 0).head? != (labels.drop 1).head?
 | 2 => words 3==some (productWords 3)
 | 3 => canonical [(["returned"],"phase-returned"),(["held"],"phase-held")]==some sampleState
 | 4 => let rows:List (String × Sum Word String):=[("prepared",.inl ["held"]),("phase",.inr (phases.drop (0)).head!)]; (rows.drop 0).head?.map Prod.fst==some "prepared"
 | 5 => prod halves [["held"]]==[["held","held"],["returned","held"]]
 | 6 => marginal pair 1 "left"==some halves && marginal pair 1 "right"==some halves
 | 7 => let m:List (String × Support):=[("preparation-a",pair),("preparation-b",pair)]; (m.map Prod.fst).eraseDups.length==2
 | 8 => (words 4).map List.length==some 16
 | 9 => relative sampleState==some ["same","distinct"]
 | 10 => relative (sampleState.map fun (w,p) => (w,step p))==some ["same","distinct"]
 | 11 => step (step (phases.drop (0)).head!)==(phases.drop (0)).head!
 | 12 => merge (paths (phases.drop (1)).head!) false==[(Sum.inl "image",phases)]
 | 13 => ((merge (paths (phases.drop (0)).head!) false).head?.map (fun r => r.2.length))==some 2
 | 14 => (merge (paths (phases.drop (1)).head!) true).length==2
 | 15 => !factor pair 1 && (words 2).any (factor · 1)
 | 16 => !factor triple 1
 | 17 => [1,2].all fun k => !factor triple k
 | 18 => [("outer-left","outer-right"),("middle-left","middle-right")].head? == some ("outer-left","outer-right")
 | 19 => ((marginal triple 1 "left").bind fun l => (marginal triple 1 "right").map (prod l ·)).any fun p => !sameSet triple p
 | 20 => (pair.zipIdx.map fun (w,i) => w++["record-"++toString (i+1)])==[["held","held","record-1"],["returned","returned","record-2"]]
 | 21 => marginal pair 1 "left"==some halves && pair.length==2
 | 22 => observe ["held"] classes==some "class-held"
 | 23 => observe ["held"] classes==observe ["held"] classes
 | 24 => let qs:=[("word-question","phase-question"),("phase-question","word-question")]; (qs.drop 0).head? != (qs.drop 1).head?
 | 25 => let r:=(("retained-question","held"),"later-read"); r.1.2=="held"
 | 26 => [("held","held"),("returned","returned")].eraseDups.length==2 && !factor pair 1
 | 27 => [("held","record-held"),("returned","record-returned")].eraseDups.length==2
 | 28 => true
 | _ => false
end SFT.MathematicsTranslation.QuantumStateOperations
