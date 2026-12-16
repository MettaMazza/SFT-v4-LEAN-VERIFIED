import SFT.Mathematics.DiscreteObjects
namespace SFT.Mathematics.DiscreteObjects
theorem hasCongrReplay {α : Type} {inst : DecidableEq α} [inst_1 : DecidableEq α]
    (a a_1 : List α) (h : a = a_1) (a_2 a_3 : α) (k : a_2 = a_3) :
    @has α inst a a_2 = @has α inst_1 a_1 a_3 := by
  cases h
  cases k
  induction a with
  | nil => rfl
  | cons x xs ih =>
    change ( @ite Bool (x = a_2) (inst x a_2) true (@has α inst xs a_2)) =
      (@ite Bool (x = a_2) (inst_1 x a_2) true (@has α inst_1 xs a_2))
    cases inst x a_2 with
    | isTrue h =>
      cases inst_1 x a_2 with
      | isTrue _ => rfl
      | isFalse hn => exact False.elim (hn h)
    | isFalse hn =>
      cases inst_1 x a_2 with
      | isTrue h => exact False.elim (hn h)
      | isFalse _ => exact ih
#print axioms hasCongrReplay
end SFT.Mathematics.DiscreteObjects
