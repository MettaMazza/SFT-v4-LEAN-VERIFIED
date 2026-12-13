namespace SFT.Host.ListIndex

/-- List indexing with the same invalid-index branch as Lean's list instance. -/
def get! {α : Type u} [Inhabited α] : List α → Nat → α
  | [], _ => panic! "invalid index"
  | x :: xs, i => match i with
    | 0 => x
    | j+1 => get! xs j

end SFT.Host.ListIndex
