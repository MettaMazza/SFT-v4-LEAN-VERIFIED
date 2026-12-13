import SFT.MathematicsTranslation.GeneratedLaw

namespace SFT.MathematicsTranslation

def coordinateCount (ds : List Dimension) := (ds.map (fun d => d.choices.length)).prod

private theorem append_length (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil => exact (Nat.zero_add _).symm
  | cons x xs ih => exact (congrArg Nat.succ ih).trans (Nat.succ_add _ _).symm

private theorem map_length (xs : List α) (f : α → β) : (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons _ xs ih => exact congrArg Nat.succ ih

private theorem flat_cons (x : α) (xs : List α) (f : α → List β) :
    (x :: xs).flatMap f = f x ++ xs.flatMap f := rfl

private theorem unfilter {p : α → Bool} {x : α} {xs : List α}
    (h : x ∈ xs.filter p) : x ∈ xs := by
  induction xs with
  | nil => cases h
  | cons a xs ih =>
    change x ∈ (match p a with | true => a :: xs.filter p | false => xs.filter p) at h
    cases ha : p a with
    | false =>
      rw [ha] at h
      exact .tail _ (ih h)
    | true =>
      rw [ha] at h
      cases h with
      | head => exact .head _
      | tail _ ht => exact .tail _ (ih ht)

private theorem blockLength (key : String) (choices : List Choice) (rest : List Coordinates) :
    (choices.flatMap fun c => rest.map fun cs => (key,c.name) :: cs).length =
      choices.length * rest.length := by
  induction choices with
  | nil => exact (Nat.zero_mul _).symm
  | cons c cs ih =>
    rw [flat_cons, append_length, map_length, ih, List.length_cons, Nat.succ_mul]
    exact Nat.add_comm _ _

theorem product_cardinality (ds : List Dimension) :
    (product ds).length = coordinateCount ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    change (d.choices.flatMap (fun c => (product ds).map fun cs => (d.key, c.name) :: cs)).length = _
    exact (blockLength d.key d.choices (product ds)).trans (congrArg (d.choices.length * ·) ih)

-- Membership requires every selected choice to occur in its own declared domain.
inductive Generated : List Dimension → Coordinates → Prop where
  | empty : Generated [] []
  | step {d : Dimension} {ds : List Dimension} {c : Choice} {cs : Coordinates} :
    c ∈ d.choices → Generated ds cs → Generated (d :: ds) ((d.key,c.name) :: cs)

theorem product_exact (ds : List Dimension) (cs : Coordinates) :
    cs ∈ product ds ↔ Generated ds cs := by
  constructor
  · induction ds generalizing cs with
    | nil =>
      intro h
      change cs ∈ [[]] at h
      cases h with
      | head => exact .empty
      | tail _ rest => cases rest
    | cons d ds ih =>
      intro h
      obtain ⟨c,hc,ys,hy,rfl⟩ := (product_cons_mem d ds cs).mp h
      exact .step hc (ih ys hy)
  · intro h
    induction h with
    | empty => exact .head _
    | step hc _ ih => exact (product_cons_mem _ _ _).mpr ⟨_,hc,_,ih,rfl⟩

-- Admission is structural. No observation or decision reason selects a coordinate.
inductive Admitted : List Dimension → Coordinates → Prop where
  | empty : Admitted [] []
  | step {d : Dimension} {ds : List Dimension} {c : Choice} {cs : Coordinates} :
    d.choices.filter Choice.admitted = [c] → Admitted ds cs →
      Admitted (d :: ds) ((d.key,c.name) :: cs)

theorem admitted_generated {ds : List Dimension} {cs : Coordinates} (h : Admitted ds cs) :
    cs ∈ product ds := by
  apply (product_exact ds cs).mpr
  induction h with
  | empty => exact .empty
  | @step d ds c cs he _ ih =>
    have hc : c ∈ d.choices.filter Choice.admitted := he ▸ List.Mem.head _
    exact .step (unfilter hc) ih

theorem admitted_unique {ds : List Dimension} {xs ys : Coordinates}
    (hx : Admitted ds xs) (hy : Admitted ds ys) : xs = ys := by
  induction hx generalizing ys with
  | empty => cases hy; rfl
  | step he _ ih =>
    cases hy with
    | step he' tail =>
      rw [he] at he'
      have eq := List.cons.inj he'
      rw [eq.1, ih tail]

end SFT.MathematicsTranslation
