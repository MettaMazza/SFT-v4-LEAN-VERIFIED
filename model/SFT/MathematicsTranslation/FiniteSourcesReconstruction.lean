import SFT.MathematicsTranslation.FiniteSourcesObservations
namespace SFT.MathematicsTranslation.FiniteSourcesReconstruction
open FiniteSources
-- The stack expansion follows source order in reverse on pop. Each expansion
-- appends an unseen vertex, and hence has at most edges.length further steps.
def routeBranches (edges : Edges) (finish : String) : Nat → Word → List Word
 | 0,p => if p.getLast? == some finish then [p] else []
 | n+1,p => if p.getLast? == some finish then [p] else
   edges.reverse.flatMap fun (l,r) => if p.getLast? == some l && !p.contains r then routeBranches edges finish n (p++[r]) else []
def routeCensus (es : Edges) (s t : String) := Representation.sortWords (routeBranches es t es.length [s])
def componentAt : Nat → Bool
 | 1 => abc.length == abc.eraseDups.length && abc.eraseDups.length == 3
 | 2 => indexed.map Prod.snd == ["a","b","a"] && ["a","b","a"] != ["a","a","b"]
 | 3 => trace.eraseDups.all trace.contains && (adjacent trace).all ([("ready","read"),("read","emit")] : Edges).contains
 | 4 => (spatial.take 4).all fun (l,r) => l != r && (spatial.take 4).contains (r,l)
 | 5 => routeCensus network "a" "d" == routes
 | 6 => refines fine coarse && Representation.sameSet fine.flatten coarse.flatten
 | 7 => [ab,ab,ab].all (· == ab)
 | 8 => changes changed changed.head! == [2]
 | 9 => Representation.words ab 2 == [["a","a"],["a","b"],["b","a"],["b","b"]]
 | 10 => good.all (fun w => (adjacent w).all allowed.contains) && !(adjacent bad).all allowed.contains
 | 11 => crossRows.length == crossRows.eraseDups.length && crossRows.eraseDups.length == 6 && projections crossRows ab ["x","y","z"]
 | 12 => joint.length < 4 && projections joint ab ["x","y"]
 | 13 =>
   let enlarged := ab++["c"]
   enlarged.take ab.length == ab && enlarged.length == enlarged.eraseDups.length && enlarged.eraseDups.length == 3
 | _ => false
def component (i : Nat) := if i == 14 then (List.range' 1 13).all componentAt else componentAt i
end SFT.MathematicsTranslation.FiniteSourcesReconstruction
