import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.OnePresentationIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def claim := "SFT-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002"
def coverage := ["none","proper","complete"]
def axes := ["observer","observed","content","succession","report","substrate"]
def states := ["undifferentiated","added"]
def survivor := "complete-presented-occurrence__observer-undifferentiated__observed-undifferentiated__content-undifferentiated__succession-undifferentiated__report-undifferentiated__substrate-undifferentiated"

def records :=
  let product := (List.range axes.length).foldl (fun rows _ =>
    rows.flatMap fun w => states.map (fun s => w ++ [s])) ([[]] : List (List String))
  coverage.flatMap fun c => product.map fun word =>
    let coords := axes.zip word
    let name := SFT.Host.Text.intercalate "__" ((c ++ "-presented-occurrence") ::
      coords.map fun (axis,s) => axis ++ "-" ++ s)
    (name,c,coords)

def pythonDecision : Value → Option Bool
  | .boolean b => some b
  | .integer n => if n == 0 then some false else if n == 1 then some true else none
  | _ => none

def reconstruct (doc : Value) : Except String Value := do
  let generated := records.map Prod.fst
  let expected := records.map fun (name,c,coords) => (name,c == "complete" && coords.all (fun r => r.2 == "undifferentiated"))
  let decisions ← (← rows doc "decisions").foldlM (fun (acc : List (String × Option Bool)) r => do
    let name ← str r "candidate_id"
    let kept := pythonDecision (← field r "survives")
    return (name,kept) :: acc.filter (fun p => p.1 != name)) []
  let cs ← rows doc "controls"
  let validate : Except String Bool := do
    if (← str doc "claim_id") != claim then return false
    let census ← field doc "census"
    unless ← countEq census "expected_cardinality" 192 do return false
    let received ← (← rows census "candidates").mapM fun r => str r "candidate_id"
    if received != generated || generated.length != generated.eraseDups.length || generated.eraseDups.length != 192 then return false
    if decisions.length != generated.eraseDups.length || !expected.all (fun (k,b) => decisions.lookup k == some (some b)) then return false
    if (expected.filter Prod.snd).map Prod.fst != [survivor] then return false
    let closure ← field doc "closure"
    if (← str closure "scope") != "depth_independent" then return false
    if !sameValue (← field closure "minimality_passed") (.boolean true) then return false
    if !sameValue (← field closure "named_shape_uniqueness_passed") (.boolean true) then return false
    let kinds ← cs.mapM fun r => str r "kind"
    if cs.length != kinds.eraseDups.length || kinds.eraseDups.length != 4 then return false
    for c in cs do
      if !sameValue (← field c "passed") (.boolean true) then return false
    return true
  let passed ← validate
  let cert := Value.object [("presentation_coverage",.array (coverage.map Value.text)),
    ("differentiation_axes",.array (axes.map Value.text)),("differentiation_states",.array (states.map Value.text)),
    ("generated_count",.integer (.ofNat generated.length)),("survivor",if passed then .text survivor else .null)]
  return .object [("validated_seal_hash",← field doc "seal_hash"),("recomputed_from_declared_inputs",.boolean true),
    ("passed",.boolean passed),("certificate",cert)]
end SFT.MathematicsTranslation.OnePresentationIndependent
