import SFT.MathematicsTranslation.CombAntichainMaximum
import Lean

namespace SFT.MathematicsTranslation.CombObservationBridges
open Comb.Entry007
open Lean Elab Command

-- Abstract one exact subexpression of the retained definition. Its unfolding hint is
-- preserved so conversion can compare the two bodies before evaluating the search.
run_cmd do
  let abstractOccurrence (src target : Name) (term : Expr) (ty : Expr) : CommandElabM Unit := do
    let .defnInfo decl ← getConstInfo src | throwError "expected a definition: {src}"
    let placeholder := mkFVar (← liftCoreM mkFreshFVarId)
    let marked := decl.value.replace fun e => if e == term then some placeholder else none
    let abstracted := marked.abstract #[placeholder]
    unless abstracted.hasLooseBVars do throwError "missing source subexpression in {src}"
    let body := Expr.lam `observation ty abstracted .default
    let signature := Expr.forallE `observation ty decl.type .default
    liftCoreM <| addDecl <| .defnDecl {
      name := target
      levelParams := decl.levelParams
      type := signature
      value := body
      hints := decl.hints
      safety := .safe
    }
  let .defnInfo obs ← getConstInfo ``Comb.observation007 | throwError "expected the primary observation"
  let value := obs.value.appFn!.appArg!
  unless value.getAppFn.isConstOf ``Comb.antichainMax do throwError "expected the primary maximum"
  abstractOccurrence ``Comb.observation007 `SFT.MathematicsTranslation.CombObservationBridges.primaryWith value (mkConst ``Nat)
  abstractOccurrence ``CombIndependent.witness `SFT.MathematicsTranslation.CombObservationBridges.independentWith (mkConst ``CombIndependent.antichain) (mkConst ``Nat)
  abstractOccurrence ``Comb.Entry007.spec `SFT.MathematicsTranslation.CombObservationBridges.specWith (mkConst ``Comb.Entry007.observed) (mkConst ``Bool)

set_option maxHeartbeats 3000
theorem primaryDefinition : Comb.observation007 = primaryWith (Comb.antichainMax 4) := rfl
theorem independentDefinition : CombIndependent.witness = independentWith CombIndependent.antichain := rfl
theorem specDefinition : spec = specWith observed := rfl

theorem primaryTruth : observed = true :=
  primaryDefinition.trans ((congrArg primaryWith Comb.antichainFour).trans (by decide +kernel))

theorem independentTruth : CombIndependent.witness 7 = true :=
  (congrFun independentDefinition 7).trans
    ((congrArg (fun x => independentWith x 7) Comb.independentFourSize).trans (by decide +kernel))
end SFT.MathematicsTranslation.CombObservationBridges
