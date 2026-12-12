import SFT.MathematicsTranslation.ProductLaws
import Init.Data.String.Lemmas.Intercalate
namespace SFT.MathematicsTranslation.FiniteProductIdentities
def token (c : Choice) := c.name.toList ++ "__".toList
def code (cs : Coordinates) := cs.flatMap fun x => x.2.toList ++ "__".toList
def separated (a b : Choice) : Bool := Id.run do
 let n := min (token a).length (token b).length
 return (token a).take n != (token b).take n
def compatible (d : Dimension) : Bool := match d.choices with
 | [a,b] => separated a b
 | _ => false
private theorem apart (a b : Choice) (x y : List Char) (h : separated a b = true) :
    token a ++ x ≠ token b ++ y := by
  intro e
  let n := min (token a).length (token b).length
  have eq := congrArg (List.take n) e
  rw [List.take_append_of_le_length (Nat.min_le_left _ _),List.take_append_of_le_length (Nat.min_le_right _ _)] at eq
  exact (bne_iff_ne.mp h) eq
private theorem block (d : Dimension) (c : Choice) (rest : List Coordinates) :
 ((rest.map fun xs => (d.key,c.name)::xs).map code) = (rest.map code).map (token c ++ ·) := by
  simp [List.map_map,Function.comp_def,code,token]
private theorem uniqueCodes (ds : List Dimension) (ok : ds.all compatible = true) :
    ((product ds).map code).Nodup := by
  induction ds with
  | nil => simp [product]
  | cons d ds ih =>
    have hh : compatible d = true ∧ ds.all compatible = true := by simpa using ok
    obtain ⟨hd,ht⟩ := hh
    cases hc : d.choices with
    | nil => simp [compatible,hc] at hd
    | cons a cs =>
      cases cs with
      | nil => simp [compatible,hc] at hd
      | cons b cs =>
        cases cs with
        | cons _ _ => simp [compatible,hc] at hd
        | nil =>
          have h : separated a b = true := by simpa [compatible,hc] using hd
          have hn := ih ht
          have prefixN (c : Choice) : (((product ds).map code).map (token c ++ ·)).Nodup :=
            hn.map _ (fun x y ne eq => ne (List.append_cancel_left eq))
          simp only [product,hc,List.flatMap_cons,List.flatMap_nil,List.append_nil,List.map_append,block,List.nodup_append]
          refine ⟨prefixN a,prefixN b,?_⟩
          intro x hx y hy
          obtain ⟨u,_,rfl⟩ := List.mem_map.mp hx
          obtain ⟨v,_,rfl⟩ := List.mem_map.mp hy
          exact apart a b u v h
private theorem padded {cs : Coordinates} (ne : cs ≠ []) :
    code cs = (identityOf cs ++ "__").toList := by
  induction cs with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil => simp [code,identityOf]
    | cons y ys =>
      have hh := ih (by simp)
      simp only [code,List.flatMap_cons] at hh ⊢
      rw [hh]
      simp [identityOf,List.append_assoc]
private theorem idsDistinct (ds : List Dimension) (ok : ds.all compatible = true) :
    ((product ds).map identityOf).Nodup := by
  cases ds with
  | nil => simp [product]
  | cons d ds =>
    have hx : ∀ cs ∈ product (d::ds), cs ≠ [] := by
      intro cs hc
      obtain ⟨_,_,_,_,rfl⟩ := (product_cons_mem d ds cs).mp hc
      simp
    have he : ((product (d::ds)).map identityOf).map (fun s => (s ++ "__").toList) =
      (product (d::ds)).map code := by
      rw [List.map_map]
      apply List.map_congr_left
      intro cs hc
      exact (padded (hx cs hc)).symm
    apply List.Pairwise.of_map (fun (s : String) => (s ++ "__").toList) (S := (· ≠ ·))
    · intro a b hn eq; exact hn (congrArg (fun (s : String) => (s ++ "__").toList) eq)
    · rw [he]; exact uniqueCodes _ ok
private theorem dedupLength {α : Type} [BEq α] [LawfulBEq α] (xs acc : List α) (h : xs.Nodup)
    (disjoint : ∀ x ∈ xs, x ∉ acc) :
    (List.eraseDupsBy.loop (· == ·) xs acc).length = xs.length + acc.length := by
  induction xs generalizing acc with
  | nil => simp [List.eraseDupsBy.loop]
  | cons x xs ih =>
    have ha : acc.any (x == ·) = false := by
      apply Bool.eq_false_iff.mpr
      intro has
      obtain ⟨y,hy,he⟩ := List.any_eq_true.mp has
      exact disjoint x (by simp) (beq_iff_eq.mp he ▸ hy)
    have hd : ∀ y ∈ xs, y ∉ x::acc := by
      intro y hy hmem
      rcases List.mem_cons.mp hmem with eq|hm
      · exact (List.nodup_cons.mp h).1 (eq ▸ hy)
      · exact disjoint y (by simp [hy]) hm
    simp only [List.eraseDupsBy.loop,ha,List.length_cons]
    rw [ih _ (List.nodup_cons.mp h).2 hd]
    simp; omega
theorem collision (ds : List Dimension) (ok : ds.all compatible = true) :
    collisionFree ((product ds).map candidateOf) = true := by
  unfold collisionFree
  simp only [List.map_map,List.length_map]
  change (((product ds).map identityOf).eraseDups.length == (product ds).length) = true
  have hh := dedupLength _ [] (idsDistinct ds ok) (by simp)
  simpa [List.eraseDups,List.eraseDupsBy] using (beq_iff_eq.mpr hh)
end SFT.MathematicsTranslation.FiniteProductIdentities
