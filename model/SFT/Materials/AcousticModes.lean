import SFT.Materials.CubicCoordination
namespace SFT.Materials.AcousticModes
set_option genInjectivity false in
structure AcousticBranch where
 orientation : String
 generator : String

private def leanQuoted (s : String) : Std.Format :=
  let digit := fun n : Nat => Char.ofNat (if n < 10 then n + 48 else n + 87)
  let escape := fun c : Char =>
    if c == '\n' then ['\\','n'] else if c == '\t' then ['\\','t']
    else if c == '\\' || c == '"' then ['\\',c]
    else if c.toNat <= 31 || c.toNat == 127 then ['\\','x',digit (c.toNat / 16),digit (c.toNat % 16)]
    else [c]
  .text (String.ofList ('"' :: ((SFT.Host.Text.chars s).flatMap escape ++ ['"'])))

instance : Repr AcousticBranch where
  reprPrec x _ := Std.Format.bracket "{ "
    (Std.Format.nil ++ Std.Format.text "orientation" ++ Std.Format.text " := " ++
      (Std.Format.nest 15 (leanQuoted x.orientation)).group ++
      Std.Format.text "," ++ Std.Format.line ++ Std.Format.text "generator" ++
      Std.Format.text " := " ++ (Std.Format.nest 13 (leanQuoted x.generator)).group) " }"

theorem AcousticBranch.mk.inj {x0 x1 y0 y1} (h : AcousticBranch.mk x0 x1 = AcousticBranch.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem AcousticBranch.mk.inj_iff {x0 x1 y0 y1} : AcousticBranch.mk x0 x1 = AcousticBranch.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact AcousticBranch.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def branches : List AcousticBranch :=
 [⟨"longitudinal","propagation-axis"⟩,
  ⟨"transverse","first-cross-axis"⟩,
  ⟨"transverse","second-cross-axis"⟩]

def acousticBranchCensus : Except String (List AcousticBranch) := do
 let coordination ← CubicCoordination.simpleCubicCoordination
 if branches.length == coordination / 2 then .ok branches
 else .error "acoustic orientation count does not equal spatial generator rank"

theorem exactThreeBranches : branches.length=3 := rfl
theorem sourceCoordinationRelation : branches.length=6/2 := rfl
theorem originalGuardPassed : acousticBranchCensus=.ok branches := rfl
theorem oneLongitudinal : (branches.filter (fun b => SFT.Host.Text.equal b.orientation "longitudinal")).length=1 := rfl
theorem twoTransverse : (branches.filter (fun b => SFT.Host.Text.equal b.orientation "transverse")).length=2 := rfl

theorem completeOrientationMembership (row : AcousticBranch) : row∈branches ↔
 row=⟨"longitudinal","propagation-axis"⟩ ∨
 row=⟨"transverse","first-cross-axis"⟩ ∨ row=⟨"transverse","second-cross-axis"⟩ := by
 constructor
 · intro h
   cases h with
   | head => exact Or.inl rfl
   | tail _ h => cases h with
     | head => exact Or.inr (Or.inl rfl)
     | tail _ h => cases h with
       | head => exact Or.inr (Or.inr rfl)
       | tail _ impossible => cases impossible
 · intro h
   cases h with
   | inl h => cases h; exact .head _
   | inr h => cases h with
     | inl h => cases h; exact .tail _ (.head _)
     | inr h => cases h; exact .tail _ (.tail _ (.head _))
end SFT.Materials.AcousticModes
