import SFT.MathematicsTranslation.ReconstructionChecks
import SFT.MathematicsTranslation.ValidityChecks
import SFT.Chemistry.HandoffSource

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationCheckReader
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def integer : Value → Option Int
  | .integer n => some n
  | _ => none

def integerOrBool : Value → Option Int
  | .boolean b => some (if b then 1 else 0)
  | v => integer v

def rationalPair (v : Value) : Except String (Int × Int) := do
  let .array [.integer a,.integer b] := v | throw "rational certificate must be a numerator/denominator pair"
  if b == 0 then throw "rational certificate is malformed"
  return (a,b)

-- For the registered field and identity checks the labels are strings or integers.
def pythonLabel : Value → String
  | .text s => s
  | .integer n => SFT.Host.Canonical.render (.integer n)
  | .boolean b => if b then "True" else "False"
  | .null => "None"
  | v => render v

def reconstruct (check : Value) : Except String Bool := do
  match ← str check "kind" with
  | "field_coverage" =>
    let .array expected := get check "expected" | return false
    let .array actual := get check "actual" | return false
    return sameValue (.array expected) (.array actual) && expected.length == (expected.map pythonLabel).eraseDups.length
  | "rational_order" =>
    return ReconstructionChecks.rationalTest (← rationalPair (← field check "left"))
      (← rationalPair (← field check "right")) fun x y => decide (x < y)
  | "rational_equality" =>
    return ReconstructionChecks.rationalTest (← rationalPair (← field check "left"))
      (← rationalPair (← field check "right")) (· == ·)
  | "integer_equality" =>
    let some n := integer (get check "left") | return false
    return integer (get check "right") == some n
  | "strict_chain" =>
    let .array xs := get check "values" | return false
    if xs.length < 2 then return false
    for (a,b) in xs.zip xs.tail do
      match a,b with
      | .text s,.text t => if SFT.Host.Text.le t s then return false
      | _,_ =>
        let some x := integerOrBool a | throw "unsupported comparison in strict_chain"
        let some y := integerOrBool b | throw "unsupported comparison in strict_chain"
        if x ≥ y then return false
    return true
  | "all_unique" =>
    let .array xs := get check "values" | return false
    return !xs.isEmpty && xs.length == (xs.map pythonLabel).eraseDups.length
  | "all_at_least" =>
    let .array xs := get check "values" | return false
    let some bound := integerOrBool (get check "bound") | return false
    return (xs.mapM integer).any fun vals => ReconstructionChecks.atLeast vals bound
  | "successor_trace" =>
    let .array xs := get check "values" | return false
    return (xs.mapM integer).any ReconstructionChecks.successorTrace
  | "finite_product_count" =>
    let .array xs := get check "axes" | return false
    let some expected := integerOrBool (get check "expected") | return false
    return (xs.mapM integerOrBool).any fun vals => ReconstructionChecks.productCount vals expected
  | "factorial_table" =>
    let .array xs := get check "values" | return false
    return !xs.isEmpty && xs.all fun v => (integerOrBool v).any fun n =>
      n > 0 && ReconstructionChecks.factorial n.toNat == n.toNat * ReconstructionChecks.factorial (n.toNat-1)
  | "bool_word_roundtrip" => return (integer (get check "maximum_length")).any ReconstructionChecks.wordRoundtrip
  | "ramsey_k6_two_colour" => return ReconstructionChecks.ramseySix
  | "implication_tautology" => return ReconstructionChecks.implication
  | "contradiction_tautology" => return ReconstructionChecks.contradiction
  | _ => return false

def validity (c : Value) : Except String Bool := do
  match ← str c "kind" with
  | "exact_list" =>
    let .array xs := get c "expected" | return false
    return !xs.isEmpty && sameValue (.array xs) (get c "actual")
  | "positive_integer" => return (integer (get c "value")).any ValidityChecks.positiveInteger
  | "zero_nonzero_contradiction" =>
    let some required := integerOrBool (get c "required") | return false
    return (integer (get c "observed")).any (ValidityChecks.zeroNonzero required)
  | "token_coverage" =>
    let .array xs := get c "required" | return false
    let .array ys := get c "observed" | return false
    return !xs.isEmpty && sameValue (.array xs) (.array ys) && xs.length == (xs.map render).eraseDups.length
  | "distinct_identity" =>
    let .text x := get c "left" | return false
    let .text y := get c "right" | return false
    return ValidityChecks.distinctIdentity x y
  | "all_false" =>
    let .array xs := get c "values" | return false
    return !xs.isEmpty && xs.all (fun v => sameValue v (.boolean false))
  | _ => return false

end SFT.MathematicsTranslation.ObligationCheckReader
