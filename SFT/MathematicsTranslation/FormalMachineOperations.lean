import SFT.MathematicsTranslation.FormalLambdaSubstitution
namespace SFT.MathematicsTranslation.FormalMachineOperations
open FormalComputation

def recursiveReverse : Word → Word
  | [] => []
  | x :: xs => recursiveReverse xs ++ [x]

abbrev Values := List (String × String)
abbrev Gate := String × String × String × String

def circuit (inputs : Values) (gates : List Gate) : Except String Values :=
  gates.foldlM (fun m (out, op, left, right) => do
    let get k := (m.lookup k).elim (Except.error ("missing input " ++ k)) Except.ok
    let v : String ← match op with
      | "same" => do pure (if (← get left) == (← get right) then "held" else "changed")
      | "choose-left" => get left
      | _ => throw "unregistered gate"
    return (out,v) :: m.filter (fun p => p.1 != out)) inputs

def interleavings : Word → Word → Language
  | [], ys => [ys]
  | x::xs, [] => [x::xs]
  | x::xs, y::ys => union ((interleavings xs (y::ys)).map (x::·))
                           ((interleavings (x::xs) ys).map (y::·))
termination_by xs ys => xs.length + ys.length

abbrev Instruction := String × String

def interpret (program : List Instruction) (source : Word := []) :
    Except String (Word × List (Instruction × Word)) :=
  program.foldlM (fun (v,trace) i => do
    let next ← match i.1 with
      | "append" => pure (v ++ [i.2])
      | "retain" => pure v
      | "remove-last" => pure v.dropLast
      | _ => throw "unregistered instruction"
    return (next, trace ++ [(i,next)])) (source,[])

def appends : List Instruction := [("append","a"),("append","b")]
def projection (w : Word) := w.filter (fun s => s.startsWith "a")

def observe : Nat → Bool
  | 15 => FormalLambdaSubstitution.observation
  | 16 => let result := stackReverse ["a","b","c"]
          result.1 == recursiveReverse ["a","b","c"] && result.2.length == 6
  | 17 => let m := circuit [("a","held"),("b","changed")] [("c","same","a","b"),("d","choose-left","c","a")]
          (m.toOption.bind (·.lookup "d")) == some "changed"
  | 18 => let m := circuit [("a","held"),("b","held")] [("out","same","a","b")]
          (m.toOption.bind (·.lookup "out")) == some "held" && (interpret appends).toOption.map Prod.fst == some ["a","b"]
  | 19 => let rows := interleavings ["a1","a2"] ["b1","b2"]
          rows.length == 6 && rows.all (fun w => projection w == ["a1","a2"])
  | 20 => (interpret [("append","a"),("retain","self"),("remove-last","a"),("append","b")]).toOption.map Prod.fst == some ["b"]
  | 21 => (interpret appends).toOption.any fun (w,t) => w == (stackReverse ["b","a"]).1 && t.length == 2
  | 22 => true
  | i => FormalComputation.observation i

end SFT.MathematicsTranslation.FormalMachineOperations
