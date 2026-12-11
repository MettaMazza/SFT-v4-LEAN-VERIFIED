import SFT.MathematicsTranslation.CombRamseyFaces
import SFT.MathematicsTranslation.Comb011
import Lean
namespace SFT.MathematicsTranslation.CombRamseyObservation
open Comb.Entry011
open Lean Elab Command

-- Abstract one exact subexpression of the retained definition. Its unfolding hint is
-- preserved so conversion can compare the two bodies before evaluating the search.
private def abstractOccurrence (src target : Name) (term : Expr) (ty : Expr) : CommandElabM Unit := do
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

run_cmd do
  abstractOccurrence ``CombIndependent.witness `SFT.MathematicsTranslation.CombRamseyObservation.independentWith (mkConst ``CombIndependent.ramsey) (mkConst ``Bool)
  abstractOccurrence ``Comb.Entry011.spec `SFT.MathematicsTranslation.CombRamseyObservation.specWith (mkConst ``Comb.Entry011.observed) (mkConst ``Bool)

set_option maxHeartbeats 3000
theorem independentDefinition : CombIndependent.witness = independentWith CombIndependent.ramsey := rfl
theorem specDefinition : spec = specWith observed := rfl
theorem primaryTruth : observed = true := Comb.RamseyCertificate.primaryRamsey
theorem independentTruth : CombIndependent.witness 11 = true :=
  (congrFun independentDefinition 11).trans
    ((congrArg (fun x => independentWith x 11) Comb.RamseyCertificate.independentRamsey).trans (by decide +kernel))
end SFT.MathematicsTranslation.CombRamseyObservation
