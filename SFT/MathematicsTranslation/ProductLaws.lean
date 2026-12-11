import SFT.MathematicsTranslation.GeneratedLaw

namespace SFT.MathematicsTranslation

def coordinateCount (ds : List Dimension) := (ds.map (fun d => d.choices.length)).prod

private theorem blockLength (key : String) (choices : List Choice) (rest : List Coordinates) :
    (choices.flatMap fun c => rest.map fun cs => (key,c.name) :: cs).length =
      choices.length * rest.length := by
  induction choices with
  | nil => simp
  | cons c cs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_map, ih,
      List.length_cons, Nat.add_mul, Nat.one_mul]
    exact Nat.add_comm _ _

theorem product_cardinality (ds : List Dimension) :
    (product ds).length = coordinateCount ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    simp only [product, blockLength, ih, coordinateCount, List.map_cons, List.prod_cons]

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
      have e : cs = [] := by simpa [product] using h
      subst cs
      exact .empty
    | cons d ds ih =>
      intro h
      obtain ⟨c,hc,ys,hy,rfl⟩ := (product_cons_mem d ds cs).mp h
      exact .step hc (ih ys hy)
  · intro h
    induction h with
    | empty => simp [product]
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
    have hc : c ∈ d.choices.filter Choice.admitted := by rw [he]; simp
    exact .step (List.mem_filter.mp hc).1 ih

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
