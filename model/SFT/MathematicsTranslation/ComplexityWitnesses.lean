import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.ComplexityOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ComplexityWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations
def words (d : Nat) := products ["a","b"] d
def trace (w : Word) := (List.range (w.length+1)).reverse.map (fun i => w.take i)
def profile (d : Nat) := (d,2^d,((List.range' 1 d).map (2^·)).sum)
def layers (n : Nat) := Id.run do
  let mut rs := [n]
  for _ in List.range n do
    let last := rs.getLast!
    if last≤1 then break
    rs := rs++[last/2]
  return rs
def component : Nat → Bool
  | 1 => (words 3).length==8 && (words 3).all fun w => w.length==3
  | 2 => (words 3).all fun w => (trace w).length-1==3
  | 3 => (words 3).all fun w => ((trace w).map List.length).max? == some 3
  | 4 => (List.range' 1 6).map (fun d => (trace (List.replicate d "a")).length-1)==[1,2,3,4,5,6]
  | 5 => (words 4).length==(words 4).eraseDups.length && (words 4).length==16
  | 6 | 7 => (words 3).all fun w => (trace w).head? == some w && (trace w).getLast? == some [] && (trace w).length-1==w.length
  | 8 => let f := (words 3).map fun w => (w,w.map fun x => if x=="a" then "left" else "right")
         let r := f.map Prod.swap
         f.length==8 && r.length==8 && (words 3).all fun w => ((f.lookup w).bind (fun k => r.lookup k))==some w
  | 9 => [("accept","reject"),("reject","accept")]==["accept","reject"].map fun x => (x,if x=="accept" then "reject" else "accept")
  | 10 => [false,[true,true].all id].any id
  | 11 => (List.range' 1 6).map (fun d => (words d).length)==[2,4,8,16,32,64]
  | 12 => (List.range' 1 6).map (fun d => (profile d).2.2)==[2,6,14,30,62,126]
  | 13 => profile 4==(4,16,30)
  | 14 => (trace ["a","b","a"]).length-1==(profile 3).1
  | 15 => layers 8==[8,4,2,1]
  | 16 => let vs := ComplexityOperations.ts.map Prod.snd; vs.eraseDups.length==2 && vs.count "same"==2
  | 17 => (words 4).length==16 && ((List.range 5).map (2^·)).sum==31
  | 18 => ComplexityOperations.ratio 3 4 + ComplexityOperations.ratio 1 4 == 1
  | 19 => (List.replicate 4 "accept").eraseDups.length==1 && ["accept","reject"].eraseDups.length==2
  | 20 => ["accept","reject","accept","accept"].count "accept"==3
  | 21 => let g := [("a","left"),("b","right")]
          ([("x","a"),("y","b")].mapM (m:=Option) fun (x,y) => do return (x,← g.lookup y))==some [("x","left"),("y","right")]
  | 22 => (trace ["a","b","a","b"]).length-1==4
  | 23 => (words 4).any fun a => (words 4).any fun b => a.take 3==b.take 3 && a != b
  | 24 => (List.range' 1 7).all fun d => profile d==(d,2^d,((List.range' 1 d).map (2^·)).sum)
  | 25 => let ns := [1,2,4,1]; ns.max? == some 4 && ComplexityOperations.ratio ns.sum 4==2
  | 26 | 30 => ComplexityOperations.ratio 6 4==ComplexityOperations.ratio 3 2
  | 27 => (words 3).all fun w => [1,2].all fun k => w.length≤w.length+k
  | 28 => let w := ["a","a","b","a"]; let ks := w.eraseDups
          ks==["a","b"] && (ks.map fun x => (x,(w.zipIdx.filter (·.1==x)).map Prod.snd))==[("a",[0,1,3]),("b",[2])]
  | 29 => let cs := [1,1,3,1]; cs.sum==6 && ((List.range' 1 4).map (fun i => (cs.take i).sum))==[1,2,5,6] &&
          ComplexityOperations.ratio cs.sum cs.length==ComplexityOperations.ratio 3 2
  | 31 => ([["a","a","a"],["repeat","a"]].map List.length).min? == some 2
  | 32 => let w := ["a","b","c"]; w.reverse.reverse==w
  | _ => false
end SFT.MathematicsTranslation.ComplexityWitnesses
