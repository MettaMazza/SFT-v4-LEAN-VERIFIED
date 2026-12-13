import SFT.Chemistry.DihedralTorsion
namespace SFT.Chemistry.MolecularIonization
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues DihedralTorsion
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
def orderedIonizationTake (higher lower : Height) : Except String Ratio :=
 match higher with
 | .emptyOne | .otherEmptyOne _ | .invalid => .error "ionization heights must be exact positive ratios"
 | .ratio h => match lower with
  | .emptyOne | .otherEmptyOne _ | .invalid => .error "ionization heights must be exact positive ratios"
  | .ratio l => match barrierTake (.ratio h) (.ratio l) with
   | .ok value => .ok value
   | .error _ => .error "ionization requires a strictly higher separated terminal state"
set_option genInjectivity false in
inductive SupportInput where
 | tuple (values : List Height)
 | other

theorem _root_.SFT.Chemistry.MolecularIonization.SupportInput.tuple.inj : ∀ {values values_1 : List SFT.Chemistry.DihedralTorsion.Height},
  SFT.Chemistry.MolecularIonization.SupportInput.tuple values =
      SFT.Chemistry.MolecularIonization.SupportInput.tuple values_1 →
    values = values_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.MolecularIonization.SupportInput.tuple.inj_iff : ∀ (values values_1 : List SFT.Chemistry.DihedralTorsion.Height),
  SFT.Chemistry.MolecularIonization.SupportInput.tuple values =
      SFT.Chemistry.MolecularIonization.SupportInput.tuple values_1 ↔
    values = values_1 := by
  intros
  constructor
  · exact SFT.Chemistry.MolecularIonization.SupportInput.tuple.inj
  · rintro rfl
    rfl
def ratioLess (a b : Ratio) : Bool := a.numerator.value*b.denominator.value < b.numerator.value*a.denominator.value
-- Python min(key=fraction) retains the first member when exact values tie.
def leastTakeFrom (first : Ratio) : List Ratio → Ratio
 | [] => first
 | next::rest => leastTakeFrom (if ratioLess next first then next else first) rest
def leastAdiabaticTake (initial : Height) (terminals : SupportInput) : Except String Ratio := do
 let rows ← match terminals with
  | .other => throw "adiabatic support requires a nonempty finite generated terminal set"
  | .tuple rows => if rows.isEmpty then throw "adiabatic support requires a nonempty finite generated terminal set" else pure rows
 let takes ← rows.mapM fun terminal => orderedIonizationTake terminal initial
 match takes with
 | [] => throw "adiabatic support requires a nonempty finite generated terminal set"
 | first::rest => pure (leastTakeFrom first rest)
def verticalNotBelowAdiabatic (initial : Height) (terminals : SupportInput) (held : Height) : Except String Bool := do
 let included := match terminals with
  | .other => false
  | .tuple values => values.any (equalHeight held)
 if !included then throw "vertical terminal must belong to the generated ionic support"
 let adiabatic ← leastAdiabaticTake initial terminals
 let vertical ← orderedIonizationTake held initial
 pure (adiabatic.numerator.value*vertical.denominator.value ≤ vertical.numerator.value*adiabatic.denominator.value)
set_option genInjectivity false in
structure Carrier where
 species : HeldLabel
 initialState : HeldLabel
 initialConformation : HeldLabel
 ionicState : HeldLabel
 removed : HeldLabel
 orientation : HeldLabel
 path : HeldLabel
 condition : HeldLabel

theorem Carrier.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Carrier.mk x0 x1 x2 x3 x4 x5 x6 x7 = Carrier.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Carrier.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Carrier.mk x0 x1 x2 x3 x4 x5 x6 x7 = Carrier.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Carrier.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl

def validateCarrier (c : Carrier) : Except String Carrier := do
 if !([(c.species,"molecular-species"),(c.initialState,"initial-molecular-state"),
  (c.initialConformation,"initial-molecular-conformation"),(c.ionicState,"resulting-ionic-state"),
  (c.removed,"removed-carrier"),(c.orientation,"held-removal-orientation"),
  (c.path,"ionization-path"),(c.condition,"measurement-condition")].all
   fun (value,family) => Text.equal value.family family) then
  throw "molecular ionization carrier erased a required held field"
 pure c
theorem orderedTakeExact (higher lower : Ratio)
 (ordered : (fraction lower).numerator*(fraction higher).denominator <
  (fraction higher).numerator*(fraction lower).denominator) :
 orderedIonizationTake (.ratio higher) (.ratio lower)=
 .ok (rawRatio (LeptonTake.heldRemainder (fraction higher) (fraction lower) ordered)) := by
 dsimp only [orderedIonizationTake]
 rw [barrierTakeExact higher lower ordered]
theorem terminalTakeMagnitude (higher lower : Ratio)
 (ordered : (fraction lower).numerator*(fraction higher).denominator <
  (fraction higher).numerator*(fraction lower).denominator) :
 ((fraction higher).numerator*(fraction lower).denominator-(fraction lower).numerator*(fraction higher).denominator)*
 (LeptonTake.heldRemainder (fraction higher) (fraction lower) ordered).denominator=
 (LeptonTake.heldRemainder (fraction higher) (fraction lower) ordered).numerator*
 ((fraction higher).denominator*(fraction lower).denominator) := barrierMagnitude higher lower ordered
def initial : Height := .ratio ⟨⟨3,by decide⟩,⟨1,by decide⟩⟩
def terminalEight : Height := .ratio ⟨⟨8,by decide⟩,⟨1,by decide⟩⟩
def terminalSix : Height := .ratio ⟨⟨6,by decide⟩,⟨1,by decide⟩⟩
def terminalSeven : Height := .ratio ⟨⟨7,by decide⟩,⟨1,by decide⟩⟩
def terminalNine : Height := .ratio ⟨⟨9,by decide⟩,⟨1,by decide⟩⟩
def terminals : SupportInput := .tuple [terminalEight,terminalSix,terminalSeven]
def ratioPair (r : Ratio) : Nat × Nat := (r.numerator.value,r.denominator.value)
theorem orderedTakeWitness : (orderedIonizationTake terminalEight initial).map ratioPair=.ok (5,1) := rfl
theorem leastWitness : (leastAdiabaticTake initial terminals).map ratioPair=.ok (3,1) := rfl
theorem verticalWitness : verticalNotBelowAdiabatic initial terminals terminalSeven=.ok true := rfl
theorem reverseWitness : orderedIonizationTake initial terminalEight=
 .error "ionization requires a strictly higher separated terminal state" := rfl
theorem absentVerticalWitness : verticalNotBelowAdiabatic initial terminals terminalNine=
 .error "vertical terminal must belong to the generated ionic support" := rfl
end SFT.Chemistry.MolecularIonization
