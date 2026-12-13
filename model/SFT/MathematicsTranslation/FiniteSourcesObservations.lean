import SFT.MathematicsTranslation.RepresentationObservations
namespace SFT.MathematicsTranslation.FiniteSources
abbrev Word := List String
abbrev Edges := List (String × String)
def support (forms : Word) : Except String Word :=
 if forms.isEmpty || forms.length != forms.eraseDups.length then .error "source support must be nonempty, complete and duplicate-free" else .ok forms
def orderedSequence (rows : List (Nat × String)) : Except String Word :=
 if rows.map Prod.fst != List.range' 1 rows.length then .error "sequence positions must be complete successors" else .ok (rows.map Prod.snd)
def adjacent (w : Word) := w.zip w.tail
def validProcess (states : Word) (edges : Edges) (trace : Word) :=
 !trace.isEmpty && trace.all states.contains && (adjacent trace).all edges.contains
def symmetricAdjacency (cells : Word) (edges : Edges) :=
 edges.eraseDups.all fun (l,r) => cells.contains l && cells.contains r && l != r && edges.contains (r,l)
def paths (edges : Edges) (source target : String) (lim : Nat) :=
 let (front,found) := (List.range lim).foldl (fun (st : List Word × List Word) _ =>
   let done := st.1.filter (fun p => p.getLast? == some target)
   let next := st.1.flatMap fun p => if p.getLast? == some target then [] else
     edges.filterMap fun (l,r) => if p.getLast? == some l && !p.contains r then some (p++[r]) else none
   (next,st.2++done)) ([[source]],[])
 Representation.sortWords ((found ++ front.filter (fun (p : Word) => p.getLast? == some target)).eraseDups)
def partition (s : Word) (classes : List Word) :=
 let xs := classes.flatten
 xs.length == xs.eraseDups.length && Representation.sameSet xs s
def refines (fine coarse : List Word) := fine.all fun f => coarse.any fun c => f.all c.contains
def stationary (ss : List Word) := !ss.isEmpty && ss.tail.all fun s => some s == ss.head?
def finiteMemory (alphabet : Word) (edges : Edges) (ws : List Word) :=
 ws.all fun w => w.all alphabet.contains && (adjacent w).all edges.contains
def ab : Word := ["a","b"]
def abc := ["a","b","c"]
def indexed : List (Nat × String) := [(1,"a"),(2,"b"),(3,"a")]
def trace := ["ready","read","emit"]
def cells := ["nw","ne","sw","se"]
def network : Edges := [("a","b"),("a","c"),("b","d"),("c","d")]
def spatial : Edges := [("nw","ne"),("ne","nw"),("nw","sw"),("sw","nw"),("ne","se"),("se","ne"),("sw","se"),("se","sw")]
def fine := [["a"],["b"],["c"]]
def coarse := [["a","b"],["c"]]
def routes := [["a","b","d"],["a","c","d"]]
def changed := [ab,["a"],ab]
def changes (ss : List Word) (first : Word) := ss.zipIdx.filterMap fun (w,i) => if w != first then some (i+1) else none
def allowed : Edges := [("a","a"),("a","b"),("b","a")]
def good := [["a","a","b"],["b","a","a"]]
def bad := ["a","b","b"]
def crossRows := ab.flatMap fun a => ["x","y","z"].map fun b => (a,b)
def joint : Edges := [("a","x"),("b","y")]
def projections (ps : Edges) (left right : Word) := Representation.sameSet (ps.map Prod.fst) left && Representation.sameSet (ps.map Prod.snd) right
def observation : Nat → Bool
 | 1 => (support abc).toOption == some abc
 | 2 => (orderedSequence indexed).toOption == some ["a","b","a"] && ["a","b","a"] != ["a","a","b"]
 | 3 => validProcess trace [("ready","read"),("read","emit")] trace && !validProcess trace [("ready","read")] trace
 | 4 => symmetricAdjacency cells spatial
 | 5 => paths network "a" "d" 4 == routes
 | 6 => partition abc fine && partition abc coarse && refines fine coarse
 | 7 => stationary [ab,ab,ab]
 | 8 => !stationary changed && changes changed ab == [2]
 | 9 => Representation.words ab 2 == [["a","a"],["a","b"],["b","a"],["b","b"]]
 | 10 => finiteMemory ab allowed good && !finiteMemory ab allowed [bad]
 | 11 => crossRows == [("a","x"),("a","y"),("a","z"),("b","x"),("b","y"),("b","z")]
 | 12 => joint.length == 2 && projections joint ab ["x","y"] && joint.length < 4
 | 13 => ((support (ab++["c"])).toOption.map (List.take 2)) == some ab && ((support (ab++["c"])).toOption.map List.length) == some 3
 | 14 => (List.range' 1 14).length == 14 && (support abc).toOption == some abc && (paths network "a" "d" 4).length == 2
 | _ => false
end SFT.MathematicsTranslation.FiniteSources
