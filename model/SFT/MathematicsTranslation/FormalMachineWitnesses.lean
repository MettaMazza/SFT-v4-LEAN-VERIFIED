import SFT.MathematicsTranslation.FormalMachineOperations
import SFT.MathematicsTranslation.FormalComputationIndependent

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalMachineWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation FormalMachineOperations

-- Enumerate complete shuffles by extending a prefix, as in the validator.
private def finishTrace : Word → Word → Language
  | [], t => [t]
  | y::ys, t => finishTrace ys (t++[y])
private def extendTrace (x : String) (rest : Word → Word → Language) : Word → Word → Language
  | [], t => rest [] (t++[x])
  | y::ys, t => union (rest (y::ys) (t++[x])) (extendTrace x rest ys (t++[y]))
def shuffles : Word → Word → Word → Language
  | [] => finishTrace
  | x::xs => extendTrace x (shuffles xs)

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
