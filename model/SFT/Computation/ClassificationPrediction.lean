import SFT.Computation.Inference
namespace SFT.Computation.ClassificationPrediction
open SFT.Mathematics.DiscreteObjects SFT.Mathematics.GeometryTopology SFT.Mathematics.AlgebraOperations
open SFT.Foundation.Count.TraceDerivation

set_option genInjectivity false in
structure Training where
  inputs : List String
  labels : List String
  hypotheses : List Inference.Hypothesis
  examples : List Inference.Evidence

theorem Training.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Training.mk x0 x1 x2 x3 = Training.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Training.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Training.mk x0 x1 x2 x3 = Training.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Training.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Sealed (training : Training) where
  hypothesis : Inference.Hypothesis
  retained : hypothesis ∈ Inference.retained training.examples training.hypotheses

theorem _root_.SFT.Computation.ClassificationPrediction.Sealed.mk.inj : ∀ {training : SFT.Computation.ClassificationPrediction.Training} {hypothesis : SFT.Computation.Inference.Hypothesis}
  {retained :
    hypothesis ∈
      SFT.Computation.Inference.retained (SFT.Computation.ClassificationPrediction.Training.examples training)
        (SFT.Computation.ClassificationPrediction.Training.hypotheses training)}
  {hypothesis_1 : SFT.Computation.Inference.Hypothesis}
  {retained_1 :
    hypothesis_1 ∈
      SFT.Computation.Inference.retained (SFT.Computation.ClassificationPrediction.Training.examples training)
        (SFT.Computation.ClassificationPrediction.Training.hypotheses training)},
  SFT.Computation.ClassificationPrediction.Sealed.mk hypothesis retained =
      SFT.Computation.ClassificationPrediction.Sealed.mk hypothesis_1 retained_1 →
    hypothesis = hypothesis_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Computation.ClassificationPrediction.Sealed.mk.inj_iff : ∀ {training : SFT.Computation.ClassificationPrediction.Training} (hypothesis : SFT.Computation.Inference.Hypothesis)
  (retained :
    hypothesis ∈
      SFT.Computation.Inference.retained (SFT.Computation.ClassificationPrediction.Training.examples training)
        (SFT.Computation.ClassificationPrediction.Training.hypotheses training))
  (hypothesis_1 : SFT.Computation.Inference.Hypothesis)
  (retained_1 :
    hypothesis_1 ∈
      SFT.Computation.Inference.retained (SFT.Computation.ClassificationPrediction.Training.examples training)
        (SFT.Computation.ClassificationPrediction.Training.hypotheses training)),
  SFT.Computation.ClassificationPrediction.Sealed.mk hypothesis retained =
      SFT.Computation.ClassificationPrediction.Sealed.mk hypothesis_1 retained_1 ↔
    hypothesis = hypothesis_1 := by
  intros
  constructor
  · exact SFT.Computation.ClassificationPrediction.Sealed.mk.inj
  · rintro rfl
    rfl

def outputs (training : Training) (sealed : Sealed training) (input : String) : List String :=
  (sealed.hypothesis.2.filter (fun row => decide (row.1 = input) && has training.inputs row.1 && has training.labels row.2)).map Prod.snd

theorem outputMeaning (training : Training) (sealed : Sealed training) (input label : String) : label ∈ outputs training sealed input ↔
    (input,label) ∈ sealed.hypothesis.2 ∧ input ∈ training.inputs ∧ label ∈ training.labels := by
  constructor
  · intro h; obtain ⟨row,held,same⟩ := memMapPreimage _ _ _ h
    have p := (filterMemberIff _ _ _).mp held; have q := (andTrue _ _).mp p.2; have z := (andTrue _ _).mp q.1
    have first := of_decide_eq_true z.1
    cases row with
    | mk a b =>
      dsimp at first same
      cases first
      cases same
      exact ⟨p.1,(hasIff _ _).mp z.2,(hasIff _ _).mp q.2⟩
  · intro h; exact memMap Prod.snd (input,label) _ ((filterMemberIff _ _ _).mpr
      ⟨h.1,(andTrue _ _).mpr ⟨(andTrue _ _).mpr ⟨decide_eq_true rfl,(hasIff _ _).mpr h.2.1⟩,(hasIff _ _).mpr h.2.2⟩⟩)

def predict (training : Training) (sealed : Sealed training) (input : String) : Except String String :=
  match outputs training sealed input with
  | [] => .error "prediction requires exactly one supported label"
  | label::rest => match rest with
    | [] => .ok label
    | _::_ => .error "prediction requires exactly one supported label"

theorem predictionMeaning (training : Training) (sealed : Sealed training) (input label : String) :
    predict training sealed input = .ok label ↔ outputs training sealed input = [label] := by
  unfold predict
  cases rows : outputs training sealed input with
  | nil => constructor <;> intro h <;> cases h
  | cons a as => cases as with
    | nil => constructor <;> intro h <;> cases h <;> rfl
    | cons b bs => constructor <;> intro h <;> cases h

theorem predictionSource (training : Training) (sealed : Sealed training) (input label : String)
    (h : predict training sealed input = .ok label) :
    (input,label) ∈ sealed.hypothesis.2 ∧ input ∈ training.inputs ∧ label ∈ training.labels := by
  have rows := (predictionMeaning _ _ _ _).mp h
  apply (outputMeaning _ _ _ _).mp
  rw [rows]; exact .head _

theorem trainingRetained (training : Training) (sealed : Sealed training) (row : Inference.Evidence)
    (held : row ∈ training.examples) : row ∈ sealed.hypothesis.2 :=
  ((Inference.retainedMeaning _ _ _).mp sealed.retained).2 row held

set_option genInjectivity false in
structure Target where
  input : String
  label : String
  deriving DecidableEq

theorem Target.mk.inj {x0 x1 y0 y1} (h : Target.mk x0 x1 = Target.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 y0 y1} : Target.mk x0 x1 = Target.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Prediction (training : Training) (sealed : Sealed training) where
  input : String
  label : String
  checked : predict training sealed input = .ok label

theorem _root_.SFT.Computation.ClassificationPrediction.Prediction.mk.inj : ∀ {training : SFT.Computation.ClassificationPrediction.Training}
  {sealed : SFT.Computation.ClassificationPrediction.Sealed training} {input label : String}
  {checked : SFT.Computation.ClassificationPrediction.predict training sealed input = Except.ok label}
  {input_1 label_1 : String}
  {checked_1 : SFT.Computation.ClassificationPrediction.predict training sealed input_1 = Except.ok label_1},
  SFT.Computation.ClassificationPrediction.Prediction.mk input label checked =
      SFT.Computation.ClassificationPrediction.Prediction.mk input_1 label_1 checked_1 →
    input = input_1 ∧ label = label_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Computation.ClassificationPrediction.Prediction.mk.inj_iff : ∀ {training : SFT.Computation.ClassificationPrediction.Training}
  {sealed : SFT.Computation.ClassificationPrediction.Sealed training} (input label : String)
  (checked : SFT.Computation.ClassificationPrediction.predict training sealed input = Except.ok label)
  (input_1 label_1 : String)
  (checked_1 : SFT.Computation.ClassificationPrediction.predict training sealed input_1 = Except.ok label_1),
  SFT.Computation.ClassificationPrediction.Prediction.mk input label checked =
      SFT.Computation.ClassificationPrediction.Prediction.mk input_1 label_1 checked_1 ↔
    input = input_1 ∧ label = label_1 := by
  intros
  constructor
  · exact SFT.Computation.ClassificationPrediction.Prediction.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl

def agrees (training : Training) (sealed : Sealed training) (target : Target) : Bool :=
  match predict training sealed target.input with
  | .ok label => decide (label = target.label)
  | .error _ => false

def matchesLedger (training : Training) (sealed : Sealed training) (targets : List Target) : List Target :=
  targets.filter (agrees training sealed)
def nonmatches (training : Training) (sealed : Sealed training) (targets : List Target) : List Target :=
  targets.filter (fun t => !agrees training sealed t)

theorem agreementMeaning (training : Training) (sealed : Sealed training) (t : Target) : agrees training sealed t = true ↔
    predict training sealed t.input = .ok t.label := by
  unfold agrees
  cases run : predict training sealed t.input with
  | error err => constructor <;> intro h <;> cases h
  | ok label =>
    constructor
    · intro h; have same := of_decide_eq_true h; cases same; rfl
    · intro h; cases h; exact decide_eq_true rfl

theorem matchLedgerMeaning (training : Training) (sealed : Sealed training) (targets : List Target) (t : Target) :
    t ∈ matchesLedger training sealed targets ↔ t ∈ targets ∧ predict training sealed t.input = .ok t.label := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; exact ⟨p.1,(agreementMeaning _ _ _).mp p.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(agreementMeaning _ _ _).mpr h.2⟩

theorem nonmatchMeaning (training : Training) (sealed : Sealed training) (targets : List Target) (t : Target) :
    t ∈ nonmatches training sealed targets ↔ t ∈ targets ∧ agrees training sealed t = false := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; exact ⟨p.1,(notTrue _).mp p.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(notTrue _).mpr h.2⟩

theorem evaluationExhaustion (training : Training) (sealed : Sealed training) (targets : List Target) (t : Target)
    (held : t ∈ targets) : t ∈ matchesLedger training sealed targets ∨ t ∈ nonmatches training sealed targets := by
  cases h : agrees training sealed t with
  | false => exact .inr ((nonmatchMeaning _ _ _ _).mpr ⟨held,h⟩)
  | true => exact .inl ((filterMemberIff _ _ _).mpr ⟨held,h⟩)

def falsified (training : Training) (sealed : Sealed training) (target : Target) : Bool :=
  match predict training sealed target.input with
  | .ok label => decide (label ≠ target.label)
  | .error _ => false

def falsifications (training : Training) (sealed : Sealed training) (targets : List Target) : List Target :=
  targets.filter (falsified training sealed)

theorem falsifiedMeaning (training : Training) (sealed : Sealed training) (t : Target) : falsified training sealed t = true ↔
    ∃ label, predict training sealed t.input = .ok label ∧ label ≠ t.label := by
  unfold falsified
  cases run : predict training sealed t.input with
  | error err =>
    constructor
    · intro h; cases h
    · intro ⟨label,h,_⟩; cases h
  | ok label =>
    constructor
    · intro h; exact ⟨label,rfl,of_decide_eq_true h⟩
    · intro ⟨other,h,different⟩; cases h; exact decide_eq_true different

theorem falsificationMeaning (training : Training) (sealed : Sealed training) (targets : List Target) (t : Target) :
    t ∈ falsifications training sealed targets ↔ t ∈ targets ∧ ∃ label, predict training sealed t.input = .ok label ∧ label ≠ t.label := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; exact ⟨p.1,(falsifiedMeaning _ _ _).mp p.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(falsifiedMeaning _ _ _).mpr h.2⟩

theorem evaluationDisjoint (training : Training) (sealed : Sealed training) (targets : List Target) (t : Target)
    (h : t ∈ matchesLedger training sealed targets) : t ∉ falsifications training sealed targets := by
  intro bad
  have same := ((matchLedgerMeaning _ _ _ _).mp h).2
  obtain ⟨label,run,different⟩ := ((falsificationMeaning _ _ _ _).mp bad).2
  rw [same] at run
  cases run
  exact different rfl

theorem noPredictionNotFalsified (training : Training) (sealed : Sealed training) (t : Target) (err : String)
    (h : predict training sealed t.input = .error err) : falsified training sealed t = false := by
  unfold falsified; rw [h]

theorem unsupportedInput (training : Training) (sealed : Sealed training) (input label : String)
    (absent : input ∉ training.inputs) : predict training sealed input ≠ .ok label :=
  fun h => absent (predictionSource _ _ _ _ h).2.1

set_option genInjectivity false in
structure TargetCustody (training : Training) where
  sealed : Sealed training
  targets : List Target
  heldApart : ∀ target, target ∈ targets → ∀ row, row ∈ training.examples → target.input ≠ row.1

theorem _root_.SFT.Computation.ClassificationPrediction.TargetCustody.mk.inj : ∀ {training : SFT.Computation.ClassificationPrediction.Training}
  {sealed : SFT.Computation.ClassificationPrediction.Sealed training}
  {targets : List SFT.Computation.ClassificationPrediction.Target}
  {heldApart :
    ∀ (target : SFT.Computation.ClassificationPrediction.Target),
      target ∈ targets →
        ∀ (row : SFT.Computation.Inference.Evidence),
          row ∈ SFT.Computation.ClassificationPrediction.Training.examples training →
            SFT.Computation.ClassificationPrediction.Target.input target ≠ Prod.fst row}
  {sealed_1 : SFT.Computation.ClassificationPrediction.Sealed training}
  {targets_1 : List SFT.Computation.ClassificationPrediction.Target}
  {heldApart_1 :
    ∀ (target : SFT.Computation.ClassificationPrediction.Target),
      target ∈ targets_1 →
        ∀ (row : SFT.Computation.Inference.Evidence),
          row ∈ SFT.Computation.ClassificationPrediction.Training.examples training →
            SFT.Computation.ClassificationPrediction.Target.input target ≠ Prod.fst row},
  SFT.Computation.ClassificationPrediction.TargetCustody.mk sealed targets heldApart =
      SFT.Computation.ClassificationPrediction.TargetCustody.mk sealed_1 targets_1 heldApart_1 →
    sealed = sealed_1 ∧ targets = targets_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Computation.ClassificationPrediction.TargetCustody.mk.inj_iff : ∀ {training : SFT.Computation.ClassificationPrediction.Training}
  (sealed : SFT.Computation.ClassificationPrediction.Sealed training)
  (targets : List SFT.Computation.ClassificationPrediction.Target)
  (heldApart :
    ∀ (target : SFT.Computation.ClassificationPrediction.Target),
      target ∈ targets →
        ∀ (row : SFT.Computation.Inference.Evidence),
          row ∈ SFT.Computation.ClassificationPrediction.Training.examples training →
            SFT.Computation.ClassificationPrediction.Target.input target ≠ Prod.fst row)
  (sealed_1 : SFT.Computation.ClassificationPrediction.Sealed training)
  (targets_1 : List SFT.Computation.ClassificationPrediction.Target)
  (heldApart_1 :
    ∀ (target : SFT.Computation.ClassificationPrediction.Target),
      target ∈ targets_1 →
        ∀ (row : SFT.Computation.Inference.Evidence),
          row ∈ SFT.Computation.ClassificationPrediction.Training.examples training →
            SFT.Computation.ClassificationPrediction.Target.input target ≠ Prod.fst row),
  SFT.Computation.ClassificationPrediction.TargetCustody.mk sealed targets heldApart =
      SFT.Computation.ClassificationPrediction.TargetCustody.mk sealed_1 targets_1 heldApart_1 ↔
    sealed = sealed_1 ∧ targets = targets_1 := by
  intros
  constructor
  · exact SFT.Computation.ClassificationPrediction.TargetCustody.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl

theorem targetNotTraining (training : Training) (custody : TargetCustody training) (target : Target)
    (held : target ∈ custody.targets) : (target.input,target.label) ∉ training.examples := by
  intro bad; exact custody.heldApart target held (target.input,target.label) bad rfl

structure Extension (first second : Training) : Prop where
  hypotheses : ∀ h, h ∈ first.hypotheses → h ∈ second.hypotheses
  examples : ∀ e, e ∈ second.examples → e ∈ first.examples
  inputs : first.inputs = second.inputs
  labels : first.labels = second.labels

def extendSealed (first second : Training) (inc : Extension first second) (sealed : Sealed first) : Sealed second :=
  ⟨sealed.hypothesis,(Inference.retainedMeaning _ _ _).mpr
    ⟨inc.hypotheses _ ((Inference.retainedMeaning _ _ _).mp sealed.retained).1,
     fun e held => trainingRetained first sealed e (inc.examples e held)⟩⟩

theorem extensionPreservesOutputs (first second : Training) (inc : Extension first second) (sealed : Sealed first) (input : String) :
    outputs second (extendSealed _ _ inc sealed) input = outputs first sealed input := by
  unfold outputs extendSealed
  rw [inc.inputs,inc.labels]

theorem extensionPreservesPrediction (first second : Training) (inc : Extension first second) (sealed : Sealed first) (input : String) :
    predict second (extendSealed _ _ inc sealed) input = predict first sealed input := by
  unfold predict
  rw [extensionPreservesOutputs]

end SFT.Computation.ClassificationPrediction
