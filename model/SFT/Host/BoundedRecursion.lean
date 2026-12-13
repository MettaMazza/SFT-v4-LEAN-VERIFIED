namespace SFT.Host.BoundedRecursion

def iter {σ α : Type} (base : σ → α) (step : (σ → α) → σ → α) :
    Nat → σ → α
  | 0 => base
  | n + 1 => step (iter base step n)

section
variable {σ α : Type} (base : σ → α) (step : (σ → α) → σ → α) (rank : σ → Nat)
variable (locality : ∀ s f g, (∀ t, rank t < rank s → f t = g t) → step f s = step g s)

include locality in
theorem stable (i j : Nat) (s : σ) (hi : rank s < i) (hj : rank s < j) :
    iter base step i s = iter base step j s := by
  induction i generalizing s j with
  | zero => exact False.elim (Nat.not_lt_zero _ hi)
  | succ i ih =>
    cases j with
    | zero => exact False.elim (Nat.not_lt_zero _ hj)
    | succ j =>
      apply locality
      intro t h
      exact ih j t (Nat.lt_of_lt_of_le h (Nat.le_of_lt_succ hi))
        (Nat.lt_of_lt_of_le h (Nat.le_of_lt_succ hj))

def run (s : σ) := iter base step (rank s + 1) s

include locality in
theorem equation (s : σ) : run base step rank s = step (run base step rank) s := by
  apply locality
  intro t h
  exact stable base step rank locality _ _ t h (Nat.lt_succ_self _)

end
end SFT.Host.BoundedRecursion
