import SFT.MathematicsTranslation.SemanticsObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SemanticsWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SemanticsOperations SemanticsObservations

def component : Nat → Bool
  | 1 => closed [] letTerm && !closed [] (.name "x")
  | 2 => free [] openTerm==["y"]
  | 3 => alpha alphaTerm "u"==some (.bind "u" a (.name "u"))
  | 4 => (capture true).any fun t => match t with | .bind x _ _ => x=="u" | _ => false
  | 5 => (evaluate true joinTerm).any fun (v,t) => v==ab && t.length==2
  | 6 => direct [] letTerm==some ["a","b"]
  | 7 => nf true (plug a (.join .hole b))==some ab
  | 8 => (direct [] a).any fun x => (direct [] b).any fun y => direct [] joinTerm==some (x++y)
  | 9 => (direct [] letTerm).any fun x => nf true letTerm==some (.value x)
  | 10 | 16 => equiv true joinTerm ab cs
  | 11 => inferType [] letTerm==some "word"
  | 12 => inferType [] (.same a a b a)==some "word"
  | 13 => samples.all fun x => x==x
  | 14 => ["a","b","c"].length==3 && ["a"].length != 2
  | 15 => (effects cmds a).any fun (r,t) => match r with
          | .error e => e=="halt" && t.length==3 && t.getLast?.any (fun entry => entry.2.1.lookup "x"==some a)
          | _ => false
  | 17 => (step true joinTerm).any fun r => size r<size joinTerm
  | 18 => [["a"],["a","b"]].all fun w => (w++["done"]).getLast? == some "done"
  | 19 => [["a"],["b"]].all fun w => (w++["a"]).length≥2
  | 20 => [[],["b"]].all fun w => (w++["a"])==w++["a"]
  | 21 => nf true joinTerm==some (.value (["a"]++["b"]))
  | 22 => simulate true joinTerm
  | 23 => simulate true (.join joinTerm a)
  | 24 => closed [] joinTerm && inferType [] joinTerm==some "word" && nf true joinTerm==some ab
  | _ => false
end SFT.MathematicsTranslation.SemanticsWitnesses
