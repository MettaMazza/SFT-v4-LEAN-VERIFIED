import Lean
import HasReplay
open Lean
run_cmd do
  let some (.thmInfo t) := (← getEnv).find? `SFT.Mathematics.DiscreteObjects.hasCongrReplay | throwError "missing proof"
  let n := `SFT.Mathematics.DiscreteObjects.has.congr_simp
  Lean.Elab.Command.liftCoreM <| addDecl (.thmDecl {t with name := n, all := [n], value := mkConst t.name})
#print axioms SFT.Mathematics.DiscreteObjects.has.congr_simp
