import SFT.MathematicsTranslation.ReconstructionChecks2766
namespace SFT.MathematicsTranslation.RamseyColourings
open ReconstructionChecks
set_option maxRecDepth 12000
set_option maxHeartbeats 8000000
def covered (mask : Nat) :=
  (choose 3 (List.range 6)).any fun triangle =>
    let colors := (choose 2 triangle).mapM fun edge =>
      (((choose 2 (List.range 6)).zipIdx).lookup (FiniteSort.sort edge (· ≤ ·))).map (fun i => decide (mask / 2^i % 2 = 1))
    colors.any fun cs => cs.eraseDups.length == 1
private theorem anyOfWitness {α : Type} {p : α → Bool} {xs : List α}
    (witness : ∃ x ∈ xs, p x = true) : xs.any p = true := by
  obtain ⟨x, hx, hp⟩ := witness
  induction xs with
  | nil => cases hx
  | cons y ys ih =>
    change (p y || ys.any p) = true
    cases hy : p y with
    | true => rfl
    | false =>
      cases hx with
      | head => exact (Bool.noConfusion (hy.symm.trans hp))
      | tail _ ht => exact ih ht

private theorem allOfMembers {α : Type} {p : α → Bool} {xs : List α}
    (h : ∀ x ∈ xs, p x = true) : xs.all p = true := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    change (p y && ys.all p) = true
    rw [h y (.head _)]
    exact ih (fun x hx => h x (.tail _ hx))

private def coveredBy (colour : Nat → Bool) :=
  (choose 3 (List.range 6)).any fun triangle =>
    let colors := (choose 2 triangle).mapM fun edge =>
      (((choose 2 (List.range 6)).zipIdx).lookup (FiniteSort.sort edge (· ≤ ·))).map colour
    colors.any fun cs => cs.eraseDups.length == 1
private theorem tri012 (colour : Nat → Bool) (h : colour 0 = colour 1) (j : colour 1 = colour 5) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,1,2], (.head _), ?_⟩
  change ([colour 0, colour 1, colour 5].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 5 <;> rfl
private theorem tri013 (colour : Nat → Bool) (h : colour 0 = colour 2) (j : colour 2 = colour 6) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,1,3], (.tail _ (.head _)), ?_⟩
  change ([colour 0, colour 2, colour 6].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 6 <;> rfl
private theorem tri014 (colour : Nat → Bool) (h : colour 0 = colour 3) (j : colour 3 = colour 7) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,1,4], (.tail _ (.tail _ (.head _))), ?_⟩
  change ([colour 0, colour 3, colour 7].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 7 <;> rfl
private theorem tri015 (colour : Nat → Bool) (h : colour 0 = colour 4) (j : colour 4 = colour 8) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,1,5], (.tail _ (.tail _ (.tail _ (.head _)))), ?_⟩
  change ([colour 0, colour 4, colour 8].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 8 <;> rfl
private theorem tri023 (colour : Nat → Bool) (h : colour 1 = colour 2) (j : colour 2 = colour 9) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))), ?_⟩
  change ([colour 1, colour 2, colour 9].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 9 <;> rfl
private theorem tri024 (colour : Nat → Bool) (h : colour 1 = colour 3) (j : colour 3 = colour 10) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))), ?_⟩
  change ([colour 1, colour 3, colour 10].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 10 <;> rfl
private theorem tri025 (colour : Nat → Bool) (h : colour 1 = colour 4) (j : colour 4 = colour 11) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))), ?_⟩
  change ([colour 1, colour 4, colour 11].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 11 <;> rfl
private theorem tri034 (colour : Nat → Bool) (h : colour 2 = colour 3) (j : colour 3 = colour 12) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))), ?_⟩
  change ([colour 2, colour 3, colour 12].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 12 <;> rfl
private theorem tri035 (colour : Nat → Bool) (h : colour 2 = colour 4) (j : colour 4 = colour 13) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))), ?_⟩
  change ([colour 2, colour 4, colour 13].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 13 <;> rfl
private theorem tri045 (colour : Nat → Bool) (h : colour 3 = colour 4) (j : colour 4 = colour 14) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[0,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))), ?_⟩
  change ([colour 3, colour 4, colour 14].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 14 <;> rfl
private theorem tri123 (colour : Nat → Bool) (h : colour 5 = colour 6) (j : colour 6 = colour 9) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,2,3], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))), ?_⟩
  change ([colour 5, colour 6, colour 9].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 9 <;> rfl
private theorem tri124 (colour : Nat → Bool) (h : colour 5 = colour 7) (j : colour 7 = colour 10) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,2,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))), ?_⟩
  change ([colour 5, colour 7, colour 10].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 10 <;> rfl
private theorem tri125 (colour : Nat → Bool) (h : colour 5 = colour 8) (j : colour 8 = colour 11) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,2,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))), ?_⟩
  change ([colour 5, colour 8, colour 11].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 11 <;> rfl
private theorem tri134 (colour : Nat → Bool) (h : colour 6 = colour 7) (j : colour 7 = colour 12) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))), ?_⟩
  change ([colour 6, colour 7, colour 12].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 12 <;> rfl
private theorem tri135 (colour : Nat → Bool) (h : colour 6 = colour 8) (j : colour 8 = colour 13) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))), ?_⟩
  change ([colour 6, colour 8, colour 13].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 13 <;> rfl
private theorem tri145 (colour : Nat → Bool) (h : colour 7 = colour 8) (j : colour 8 = colour 14) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[1,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))), ?_⟩
  change ([colour 7, colour 8, colour 14].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 14 <;> rfl
private theorem tri234 (colour : Nat → Bool) (h : colour 9 = colour 10) (j : colour 10 = colour 12) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[2,3,4], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))), ?_⟩
  change ([colour 9, colour 10, colour 12].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 12 <;> rfl
private theorem tri235 (colour : Nat → Bool) (h : colour 9 = colour 11) (j : colour 11 = colour 13) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[2,3,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))), ?_⟩
  change ([colour 9, colour 11, colour 13].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 13 <;> rfl
private theorem tri245 (colour : Nat → Bool) (h : colour 10 = colour 11) (j : colour 11 = colour 14) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[2,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))))))))))))))), ?_⟩
  change ([colour 10, colour 11, colour 14].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 14 <;> rfl
private theorem tri345 (colour : Nat → Bool) (h : colour 12 = colour 13) (j : colour 13 = colour 14) : coveredBy colour = true := by
  apply anyOfWitness
  refine ⟨[3,4,5], (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _)))))))))))))))))))), ?_⟩
  change ([colour 12, colour 13, colour 14].eraseDups.length == 1) = true
  rw [h,j]
  cases colour 14 <;> rfl
private theorem fork123 (colour : Nat → Bool) (h : colour 0 = colour 1) (j : colour 1 = colour 2) : coveredBy colour = true := by
  by_cases ab : colour 1 = colour 5
  · exact tri012 colour h ab
  by_cases ac : colour 2 = colour 6
  · exact tri013 colour (h.trans j) ac
  by_cases bc : colour 2 = colour 9
  · exact tri023 colour j bc
  apply tri123 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 2 <;> cases colour 5 <;> cases colour 6 <;> cases colour 9 <;> decide
private theorem fork124 (colour : Nat → Bool) (h : colour 0 = colour 1) (j : colour 1 = colour 3) : coveredBy colour = true := by
  by_cases ab : colour 1 = colour 5
  · exact tri012 colour h ab
  by_cases ac : colour 3 = colour 7
  · exact tri014 colour (h.trans j) ac
  by_cases bc : colour 3 = colour 10
  · exact tri024 colour j bc
  apply tri124 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 3 <;> cases colour 5 <;> cases colour 7 <;> cases colour 10 <;> decide
private theorem fork125 (colour : Nat → Bool) (h : colour 0 = colour 1) (j : colour 1 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 1 = colour 5
  · exact tri012 colour h ab
  by_cases ac : colour 4 = colour 8
  · exact tri015 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 11
  · exact tri025 colour j bc
  apply tri125 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 5 <;> cases colour 8 <;> cases colour 11 <;> decide
private theorem fork134 (colour : Nat → Bool) (h : colour 0 = colour 2) (j : colour 2 = colour 3) : coveredBy colour = true := by
  by_cases ab : colour 2 = colour 6
  · exact tri013 colour h ab
  by_cases ac : colour 3 = colour 7
  · exact tri014 colour (h.trans j) ac
  by_cases bc : colour 3 = colour 12
  · exact tri034 colour j bc
  apply tri134 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 3 <;> cases colour 6 <;> cases colour 7 <;> cases colour 12 <;> decide
private theorem fork135 (colour : Nat → Bool) (h : colour 0 = colour 2) (j : colour 2 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 2 = colour 6
  · exact tri013 colour h ab
  by_cases ac : colour 4 = colour 8
  · exact tri015 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 13
  · exact tri035 colour j bc
  apply tri135 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 6 <;> cases colour 8 <;> cases colour 13 <;> decide
private theorem fork145 (colour : Nat → Bool) (h : colour 0 = colour 3) (j : colour 3 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 3 = colour 7
  · exact tri014 colour h ab
  by_cases ac : colour 4 = colour 8
  · exact tri015 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 14
  · exact tri045 colour j bc
  apply tri145 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 7 <;> cases colour 8 <;> cases colour 14 <;> decide
private theorem fork234 (colour : Nat → Bool) (h : colour 1 = colour 2) (j : colour 2 = colour 3) : coveredBy colour = true := by
  by_cases ab : colour 2 = colour 9
  · exact tri023 colour h ab
  by_cases ac : colour 3 = colour 10
  · exact tri024 colour (h.trans j) ac
  by_cases bc : colour 3 = colour 12
  · exact tri034 colour j bc
  apply tri234 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 3 <;> cases colour 9 <;> cases colour 10 <;> cases colour 12 <;> decide
private theorem fork235 (colour : Nat → Bool) (h : colour 1 = colour 2) (j : colour 2 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 2 = colour 9
  · exact tri023 colour h ab
  by_cases ac : colour 4 = colour 11
  · exact tri025 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 13
  · exact tri035 colour j bc
  apply tri235 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 9 <;> cases colour 11 <;> cases colour 13 <;> decide
private theorem fork245 (colour : Nat → Bool) (h : colour 1 = colour 3) (j : colour 3 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 3 = colour 10
  · exact tri024 colour h ab
  by_cases ac : colour 4 = colour 11
  · exact tri025 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 14
  · exact tri045 colour j bc
  apply tri245 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 10 <;> cases colour 11 <;> cases colour 14 <;> decide
private theorem fork345 (colour : Nat → Bool) (h : colour 2 = colour 3) (j : colour 3 = colour 4) : coveredBy colour = true := by
  by_cases ab : colour 3 = colour 12
  · exact tri034 colour h ab
  by_cases ac : colour 4 = colour 13
  · exact tri035 colour (h.trans j) ac
  by_cases bc : colour 4 = colour 14
  · exact tri045 colour j bc
  apply tri345 colour <;> revert ab ac bc <;> rw [j] <;>
    cases colour 4 <;> cases colour 12 <;> cases colour 13 <;> cases colour 14 <;> decide
private theorem everyColouring (colour : Nat → Bool) : coveredBy colour = true := by
  cases h0 : colour 0 <;> cases h1 : colour 1 <;> cases h2 : colour 2 <;> cases h3 : colour 3 <;> cases h4 : colour 4
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork124 colour (h0.trans h1.symm) (h1.trans h3.symm)
  · exact fork124 colour (h0.trans h1.symm) (h1.trans h3.symm)
  · exact fork125 colour (h0.trans h1.symm) (h1.trans h4.symm)
  · exact fork345 colour (h2.trans h3.symm) (h3.trans h4.symm)
  · exact fork134 colour (h0.trans h2.symm) (h2.trans h3.symm)
  · exact fork134 colour (h0.trans h2.symm) (h2.trans h3.symm)
  · exact fork135 colour (h0.trans h2.symm) (h2.trans h4.symm)
  · exact fork245 colour (h1.trans h3.symm) (h3.trans h4.symm)
  · exact fork145 colour (h0.trans h3.symm) (h3.trans h4.symm)
  · exact fork235 colour (h1.trans h2.symm) (h2.trans h4.symm)
  · exact fork234 colour (h1.trans h2.symm) (h2.trans h3.symm)
  · exact fork234 colour (h1.trans h2.symm) (h2.trans h3.symm)
  · exact fork234 colour (h1.trans h2.symm) (h2.trans h3.symm)
  · exact fork234 colour (h1.trans h2.symm) (h2.trans h3.symm)
  · exact fork235 colour (h1.trans h2.symm) (h2.trans h4.symm)
  · exact fork145 colour (h0.trans h3.symm) (h3.trans h4.symm)
  · exact fork245 colour (h1.trans h3.symm) (h3.trans h4.symm)
  · exact fork135 colour (h0.trans h2.symm) (h2.trans h4.symm)
  · exact fork134 colour (h0.trans h2.symm) (h2.trans h3.symm)
  · exact fork134 colour (h0.trans h2.symm) (h2.trans h3.symm)
  · exact fork345 colour (h2.trans h3.symm) (h3.trans h4.symm)
  · exact fork125 colour (h0.trans h1.symm) (h1.trans h4.symm)
  · exact fork124 colour (h0.trans h1.symm) (h1.trans h3.symm)
  · exact fork124 colour (h0.trans h1.symm) (h1.trans h3.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
  · exact fork123 colour (h0.trans h1.symm) (h1.trans h2.symm)
theorem everyMask (mask : Nat) : covered mask = true := everyColouring (fun i => decide (mask / 2^i % 2 = 1))

theorem allMasks : ramseySix = true :=
  allOfMembers (fun mask _ => everyColouring (fun i => decide (mask / 2^i % 2 = 1)))

end SFT.MathematicsTranslation.RamseyColourings
