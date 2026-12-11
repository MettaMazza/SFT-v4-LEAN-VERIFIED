import SFT.MathematicsTranslation.GraphWitnessSupport

namespace SFT.MathematicsTranslation.Graph.CutAccountingAudit

-- True marks the source side of a cut. Retain the two crossing directions separately.
def crossings (first : Bool) : List Bool → Nat × Nat
  | [] => (0,0)
  | next :: rest =>
    let (outward,inward) := crossings next rest
    (outward + (if first && !next then 1 else 0),
     inward + (if !first && next then 1 else 0))

def terminalSide (first : Bool) : List Bool → Bool
  | [] => first
  | next :: rest => terminalSide next rest

theorem balance (first : Bool) (rest : List Bool) :
    (crossings first rest).1 + (terminalSide first rest).toNat =
      (crossings first rest).2 + first.toNat := by
  induction rest generalizing first with
  | nil => simp [crossings,terminalSide]
  | cons next rest ih =>
    have h := ih next
    cases first <;> cases next <;> simp [crossings,terminalSide] at * <;> omega

theorem unitNetCrossing (rest : List Bool) (endsOutside : terminalSide true rest = false) :
    (crossings true rest).1 = (crossings true rest).2 + 1 := by
  simpa [endsOutside] using balance true rest

theorem middlePath :
    crossings true (["a","b","t"].map (["s","b"].contains ·)) = (2,1) := by decide +kernel

end SFT.MathematicsTranslation.Graph.CutAccountingAudit
