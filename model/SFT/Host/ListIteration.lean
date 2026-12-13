namespace SFT.Host.ListIteration

def forIn' {α : Type u} {β : Type v} {m : Type v → Type w} [Monad m]
    (xs : List α) (initial : β) (step : (a : α) → a ∈ xs → β → m (ForInStep β)) : m β :=
 let rec loop : (ys : List α) → β → (∀ a, a ∈ ys → a ∈ xs) → m β
   | [], acc, _ => pure acc
   | a :: rest, acc, includeMem => do
     match ← step a (includeMem a (.head _)) acc with
     | .done result => pure result
     | .yield next => loop rest next (fun x hx => includeMem x (.tail _ hx))
 loop xs initial (fun _ hx => hx)

scoped instance [Monad m] : ForIn' m (List α) α inferInstance where
 forIn' := ListIteration.forIn'

end SFT.Host.ListIteration

#print axioms SFT.Host.ListIteration.forIn'
