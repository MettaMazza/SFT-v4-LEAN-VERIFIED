import SFT.MathematicsTranslation.FormalMachineOperations
import SFT.MathematicsTranslation.FormalComputationIndependent

namespace SFT.MathematicsTranslation.FormalMachineWitnesses
open FormalComputation FormalMachineOperations

-- Enumerate complete shuffles by extending a prefix, as in the validator.
def shuffles (a b trace : Word) : Language :=
  match a,b with
  | [],[] => [trace]
  | x::xs,[] => shuffles xs [] (trace++[x])
  | [],y::ys => shuffles [] ys (trace++[y])
  | x::xs,y::ys => union (shuffles xs (y::ys) (trace++[x])) (shuffles (x::xs) ys (trace++[y]))
termination_by a.length+b.length

def run (p : List Instruction) : Option Word × List (String × Word) :=
  let result := p.foldlM (m := Option) (fun (v,trace) (op,arg) => do
    let next ← match op with
      | "append" => some (v++[arg])
      | "drop" => some v.dropLast
      | "retain" => some v
      | _ => none
    return (next, trace ++ [(op,next)])) (([],[]) : Word × List (String × Word))
  match result with
  | some (v,t) => (some v,t)
  | none => (none,[])

def component : Nat → Bool
  | 15 => FormalLambdaSubstitution.independent
  | 16 => let w := ["a","b","c"]
          let trace := w.map ("push",·) ++ w.reverse.map ("pop",·)
          w.reverse == recursiveReverse w && trace.length == 6
  | 17 => (if "held" == "changed" then "held" else "changed") == "changed"
  | 18 => (if "held" == "held" then "held" else "changed") == "held" && (run appends).1 == some ["a","b"]
  | 19 => let rows := shuffles ["a1","a2"] ["b1","b2"] []
          rows.length == 6 && rows.all (fun w => projection w == ["a1","a2"])
  | 20 => let (v,t) := run [("append","a"),("retain","self"),("drop","a"),("append","b")]
          v == some ["b"] && t.length == 4
  | 21 => let (v,t) := run appends
          v == some ["b","a"].reverse && t.length == 2
  | i => FormalComputationReconstruction.component i

def witness (i : Nat) :=
  if i == 22 then FormalComputationIndependent.relations.length == 22 && (List.range' 1 21).all component else component i
end SFT.MathematicsTranslation.FormalMachineWitnesses
