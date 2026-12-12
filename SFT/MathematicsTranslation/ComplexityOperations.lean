import SFT.MathematicsTranslation.ComputabilityOperations
namespace SFT.MathematicsTranslation.ComplexityOperations
open FormalComputation ComputabilityOperations
def words (d : Nat) := products ["a","b"] d
def close (w : Word) := (List.range (w.length+1)).map (fun n => w.take (w.length-n))
def verify (w : Word) (trace : Language) := trace==close w
def choice := [("accept","reject"),("reject","accept")]
def translate (ws : Language) :=
  let f := (ws.eraseDups.map fun w => (w,w.map fun c => if c=="a" then "left" else "right"))
  let inv := f.foldl (fun (m : List (Word × Word)) (x,y) => (y,x)::m.filter (fun p => p.1 != y)) []
  (f,inv)
inductive Tree where
  | terminal (verdict : String)
  | branch (kind : String) (children : List Tree)
def evalTree : Tree → Bool
  | .terminal v => v=="accept"
  | .branch k cs => let vals := cs.attach.map (fun ⟨c,h⟩ => evalTree c)
    if k=="exists" then vals.any id else vals.all id
termination_by t => sizeOf t
decreasing_by have := List.sizeOf_lt_of_mem h; simp_wf; omega
def profile (d : Nat) (b : Nat := 2) :=
  let widths := (List.range (d+1)).map (b^·)
  let es := (List.range' 1 d).map (b^·)
  (d,widths.getLast!,es.sum,widths,es)
def paired : Word → Option Word
  | [] => some []
  | [_] => none
  | a::b::rest => return (a++b)::(← paired rest)
def parallel (w : Word) := do
  let mut layers := [w]
  let mut xs := w
  for _ in List.range w.length do
    if xs.length≤1 then break
    xs ← paired xs
    layers := layers++[xs]
  return layers
def partition (domain : Word) (m : List (String × String)) :=
  domain.foldlM (m:=Option) (fun (out : List (String × Word)) x => do
    let label ← m.lookup x
    return (label,((out.lookup label).getD [] ++ [x])) :: out.filter (fun p => p.1 != label)) []
def treeSize (labels : Word) (d : Nat) :=
  let leaves := products labels d
  (leaves.length,(leaves.flatMap (fun w => (List.range (d+1)).map (fun n => w.take n))).eraseDups.length)
def ratio (n d : Nat) : Rat := (n : Rat) / (d : Rat)
def distribution (s : Word) := s.eraseDups.map (fun k => (k,ratio (s.count k) s.length))
def compose (f g : List (String × String)) :=
  f.mapM (m:=Option) fun (k,v) => return (k,← g.lookup v)
def candidateRatio (c opt : Nat) := if c<opt || opt==0 then none else some (ratio c opt)
def kernel (s : Word) (p : Nat) :=
  let ks := s.eraseDups.take p
  (ks,ks.map (fun k => (k,s.zipIdx.filterMap fun (v,i) => if v==k then some i else none)))
def amortized (costs : List Nat) :=
  let (t,ps) := costs.foldl (fun (n,acc) k => (n+k,acc++[n+k])) (0,[])
  (t,ps,ratio t costs.length)
def reversible (w : Word) :=
  let record := (List.range w.length).map (fun i => w[w.length-1-i]!)
  (record,record.reverse)
def six := List.range' 1 6
def ts := [("aa","same"),("ab","different"),("ba","different"),("bb","same")]
def composed := compose [("x","a"),("y","b")] [("a","left"),("b","right")]
def collide (ws : Language) := ws.any fun a => ws.any fun b => a.take 3==b.take 3 && a != b
def observation : Nat → Bool
  | 1 => (words 3).all (fun w => w.length==3) && (words 3).eraseDups.length==8
  | 2 => (words 3).all fun w => (close w).length==w.length+1
  | 3 => (words 3).all fun w => ((close w).map List.length).max? == some w.length
  | 4 => six.map (fun d => (close (List.replicate d "a")).length-1)==[1,2,3,4,5,6]
  | 5 => let bs := products ["left","right"] 4; bs.length==16 && bs.eraseDups.length==16
  | 6 => (words 3).all fun w => verify w (close w) && (close w).length-1==w.length
  | 7 => (words 3).all fun w => verify w (close w)
  | 8 => let (f,r) := translate (words 3)
         f.length==8 && r.length==8 && (words 3).all fun w => ((f.lookup w).bind (fun x => r.lookup x))==some w
  | 9 => ["accept","reject"].all fun x => (choice.lookup x).any (·!=x)
  | 10 => evalTree (.branch "exists" [.terminal "reject",.branch "all" [.terminal "accept",.terminal "accept"]])
  | 11 => six.map (fun d => (words d).length)==[2,4,8,16,32,64]
  | 12 => six.all (fun d => (profile d).1==d) && (six.map (fun d => (d,(profile d).2.2.1))).length==6
  | 13 => profile 4==(4,16,30,[1,2,4,8,16],[2,4,8,16])
  | 14 => (close ["a","b","a"]).getLast? == some [] && (profile 3).1==3
  | 15 => (parallel (List.replicate 8 "a")).any fun ls => ls.map List.length==[8,4,2,1]
  | 16 => (partition ["aa","ab","ba","bb"] ts).any fun rows => eqSet rows [("same",["aa","bb"]),("different",["ab","ba"])]
  | 17 => treeSize ["left","right"] 4==(16,31)
  | 18 => eqSet (distribution ["accept","accept","reject","accept"]) [("accept",ratio 3 4),("reject",ratio 1 4)]
  | 19 => (List.replicate 4 "accept").eraseDups.length==1 && ["accept","reject"].eraseDups.length==2
  | 20 => ["accept","reject","accept","accept"].count "accept"==3
  | 21 => composed==some [("x","left"),("y","right")]
  | 22 => (close ["a","b","a","b"]).length-1==4
  | 23 => ((words 4).map (·.take 3)).eraseDups.length==8 && collide (words 4)
  | 24 => (List.range' 1 7).all fun d => let p := profile d; p.1==d && p.2.1==2^d && p.2.2.1==((List.range' 1 d).map (2^·)).sum
  | 25 => let vs := [1,2,4,1]; vs.max? == some 4 && ratio vs.sum vs.length==ratio 2 1
  | 26 => candidateRatio 6 4==some (ratio 3 2)
  | 27 => (words 3).all fun w => [1,2].all fun k => w.length≤w.length+k
  | 28 => kernel ["a","a","b","a"] 2==(["a","b"],[("a",[0,1,3]),("b",[2])])
  | 29 => amortized [1,1,3,1]==(6,[1,2,5,6],ratio 3 2)
  | 30 => ratio 6 4==ratio 3 2
  | 31 => ([["a","a","a"],["repeat","a"]].map List.length).min? == some 2
  | 32 => reversible ["a","b","c"]==(["c","b","a"],["a","b","c"])
  | 33 => true
  | _ => false
end SFT.MathematicsTranslation.ComplexityOperations
