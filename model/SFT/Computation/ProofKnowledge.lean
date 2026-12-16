import SFT.Computation.SecurityPartition
import SFT.Computation.StateTransition
namespace SFT.Computation.ProofKnowledge
open SFT.Mathematics.DiscreteObjects SFT.Mathematics.GeometryTopology SFT.Mathematics.AlgebraOperations

set_option genInjectivity false in
structure Transcript where
  statement : String
  initial : String
  proverActions : List String
  proverTrace : List String
  interfaceState : String
  verifierActions : List String
  verifierTrace : List String
  deriving DecidableEq

theorem Transcript.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Transcript.mk x0 x1 x2 x3 x4 x5 x6 = Transcript.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Transcript.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Transcript.mk x0 x1 x2 x3 x4 x5 x6 = Transcript.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Transcript.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


set_option genInjectivity false in
structure Extraction where
  transcript : Transcript
  witness : String
  deriving DecidableEq

theorem Extraction.mk.inj {x0 x1 y0 y1} (h : Extraction.mk x0 x1 = Extraction.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Extraction.mk.inj_iff {x0 x1 y0 y1} : Extraction.mk x0 x1 = Extraction.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Extraction.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Model where
  statements : List String
  witnesses : List (String × String)
  prover : StateTransition.System
  verifier : StateTransition.System
  transcripts : List Transcript
  acceptance : List Transcript
  extractor : List Extraction
  adversary : List Transcript

theorem Model.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Model.mk x0 x1 x2 x3 x4 x5 x6 x7 = Model.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Model.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Model.mk x0 x1 x2 x3 x4 x5 x6 x7 = Model.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Model.mk.inj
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


def accepts (m : Model) (t : Transcript) : Bool :=
  has m.statements t.statement && has m.transcripts t && has m.acceptance t

def extractions (m : Model) (t : Transcript) : List Extraction :=
  m.extractor.filter (fun e => decide (e.transcript = t) && has m.witnesses (t.statement,e.witness))

theorem acceptanceMeaning (m : Model) (t : Transcript) : accepts m t = true ↔
    t.statement ∈ m.statements ∧ t ∈ m.transcripts ∧ t ∈ m.acceptance := by
  constructor
  · intro h; have p := (andTrue _ _).mp h; have q := (andTrue _ _).mp p.1
    exact ⟨(hasIff _ _).mp q.1,(hasIff _ _).mp q.2,(hasIff _ _).mp p.2⟩
  · intro h; exact (andTrue _ _).mpr ⟨(andTrue _ _).mpr ⟨(hasIff _ _).mpr h.1,(hasIff _ _).mpr h.2.1⟩,(hasIff _ _).mpr h.2.2⟩

theorem extractionMeaning (m : Model) (t : Transcript) (e : Extraction) : e ∈ extractions m t ↔
    e ∈ m.extractor ∧ e.transcript = t ∧ (t.statement,e.witness) ∈ m.witnesses := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; have q := (andTrue _ _).mp p.2
    exact ⟨p.1,of_decide_eq_true q.1,(hasIff _ _).mp q.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(andTrue _ _).mpr ⟨decide_eq_true h.2.1,(hasIff _ _).mpr h.2.2⟩⟩

def extractable (m : Model) (t : Transcript) : Bool := !(extractions m t).isEmpty

theorem exactExtraction (m : Model) (t : Transcript) : extractable m t = true ↔
    ∃ e, e ∈ m.extractor ∧ e.transcript = t ∧ (t.statement,e.witness) ∈ m.witnesses := by
  constructor
  · intro h
    cases rows : extractions m t with
    | nil => unfold extractable at h; rw [rows] at h; cases h
    | cons e es =>
      have held : e ∈ extractions m t := by rw [rows]; exact .head _
      exact ⟨e,(extractionMeaning _ _ _).mp held⟩
  · intro ⟨e,h⟩
    have held := (extractionMeaning _ _ _).mpr h
    cases rows : extractions m t with
    | nil => rw [rows] at held; cases held
    | cons a as => unfold extractable; rw [rows]; rfl

def knowledge (m : Model) : Bool :=
  m.adversary.all (fun t => if accepts m t then extractable m t else true)

theorem exactKnowledge (m : Model) : knowledge m = true ↔
    ∀ t, t ∈ m.adversary → accepts m t = true →
      ∃ e, e ∈ m.extractor ∧ e.transcript = t ∧ (t.statement,e.witness) ∈ m.witnesses := by
  constructor
  · intro h t held accepted
    have checked := allTrueAtMember _ _ h t held
    rw [accepted] at checked
    exact (exactExtraction _ _).mp checked
  · intro h; apply (allTrueIffMembers _ _).mpr
    intro t held
    cases accepted : accepts m t with
    | false => rfl
    | true => exact (exactExtraction _ _).mpr (h t held accepted)

set_option genInjectivity false in
structure Interaction (m : Model) where
  transcript : Transcript
  source : transcript ∈ m.transcripts
  statementHeld : transcript.statement ∈ m.statements
  proverRun : StateTransition.run m.prover transcript.initial transcript.proverActions = .ok transcript.proverTrace
  interfaceHeld : transcript.proverTrace.getLast? = some transcript.interfaceState
  verifierRun : StateTransition.run m.verifier transcript.interfaceState transcript.verifierActions = .ok transcript.verifierTrace

theorem Interaction.mk.inj {m : Model} {transcript : Transcript} {source : transcript ∈ Model.transcripts m} {statementHeld : Transcript.statement transcript ∈ Model.statements m} {proverRun : SFT.Computation.StateTransition.run (Model.prover m) (Transcript.initial transcript) (Transcript.proverActions transcript) = Except.ok (Transcript.proverTrace transcript)} {interfaceHeld : List.getLast? (Transcript.proverTrace transcript) = Option.some (Transcript.interfaceState transcript)} {verifierRun : SFT.Computation.StateTransition.run (Model.verifier m) (Transcript.interfaceState transcript) (Transcript.verifierActions transcript) = Except.ok (Transcript.verifierTrace transcript)} {transcript_1 : Transcript} {source_1 : transcript_1 ∈ Model.transcripts m} {statementHeld_1 : Transcript.statement transcript_1 ∈ Model.statements m} {proverRun_1 : SFT.Computation.StateTransition.run (Model.prover m) (Transcript.initial transcript_1) (Transcript.proverActions transcript_1) = Except.ok (Transcript.proverTrace transcript_1)} {interfaceHeld_1 : List.getLast? (Transcript.proverTrace transcript_1) = Option.some (Transcript.interfaceState transcript_1)} {verifierRun_1 : SFT.Computation.StateTransition.run (Model.verifier m) (Transcript.interfaceState transcript_1) (Transcript.verifierActions transcript_1) = Except.ok (Transcript.verifierTrace transcript_1)} (h : Interaction.mk transcript source statementHeld proverRun interfaceHeld verifierRun = Interaction.mk transcript_1 source_1 statementHeld_1 proverRun_1 interfaceHeld_1 verifierRun_1) :
    transcript = transcript_1 := by
  cases h
  exact rfl

theorem Interaction.mk.inj_iff {m : Model} {transcript : Transcript} {source : transcript ∈ Model.transcripts m} {statementHeld : Transcript.statement transcript ∈ Model.statements m} {proverRun : SFT.Computation.StateTransition.run (Model.prover m) (Transcript.initial transcript) (Transcript.proverActions transcript) = Except.ok (Transcript.proverTrace transcript)} {interfaceHeld : List.getLast? (Transcript.proverTrace transcript) = Option.some (Transcript.interfaceState transcript)} {verifierRun : SFT.Computation.StateTransition.run (Model.verifier m) (Transcript.interfaceState transcript) (Transcript.verifierActions transcript) = Except.ok (Transcript.verifierTrace transcript)} {transcript_1 : Transcript} {source_1 : transcript_1 ∈ Model.transcripts m} {statementHeld_1 : Transcript.statement transcript_1 ∈ Model.statements m} {proverRun_1 : SFT.Computation.StateTransition.run (Model.prover m) (Transcript.initial transcript_1) (Transcript.proverActions transcript_1) = Except.ok (Transcript.proverTrace transcript_1)} {interfaceHeld_1 : List.getLast? (Transcript.proverTrace transcript_1) = Option.some (Transcript.interfaceState transcript_1)} {verifierRun_1 : SFT.Computation.StateTransition.run (Model.verifier m) (Transcript.interfaceState transcript_1) (Transcript.verifierActions transcript_1) = Except.ok (Transcript.verifierTrace transcript_1)} :
    Interaction.mk transcript source statementHeld proverRun interfaceHeld verifierRun = Interaction.mk transcript_1 source_1 statementHeld_1 proverRun_1 interfaceHeld_1 verifierRun_1 ↔ transcript = transcript_1 := by
  constructor
  · exact Interaction.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure AcceptedInteraction (m : Model) extends Interaction m where
  accepted : accepts m transcript = true

theorem AcceptedInteraction.mk.inj {m : Model} {toInteraction : Interaction m} {accepted : accepts m (Interaction.transcript toInteraction) = Bool.true} {toInteraction_1 : Interaction m} {accepted_1 : accepts m (Interaction.transcript toInteraction_1) = Bool.true} (h : AcceptedInteraction.mk toInteraction accepted = AcceptedInteraction.mk toInteraction_1 accepted_1) :
    toInteraction = toInteraction_1 := by
  cases h
  exact rfl

theorem AcceptedInteraction.mk.inj_iff {m : Model} {toInteraction : Interaction m} {accepted : accepts m (Interaction.transcript toInteraction) = Bool.true} {toInteraction_1 : Interaction m} {accepted_1 : accepts m (Interaction.transcript toInteraction_1) = Bool.true} :
    AcceptedInteraction.mk toInteraction accepted = AcceptedInteraction.mk toInteraction_1 accepted_1 ↔ toInteraction = toInteraction_1 := by
  constructor
  · exact AcceptedInteraction.mk.inj
  · rintro h0
    cases h0
    rfl


theorem interactionRuns (m : Model) (i : Interaction m) :
    StateTransition.Execution m.prover i.transcript.initial i.transcript.proverActions i.transcript.proverTrace ∧
    StateTransition.Execution m.verifier i.transcript.interfaceState i.transcript.verifierActions i.transcript.verifierTrace := by
  exact ⟨(StateTransition.runFromMeaning _ _ _ _).mp ((StateTransition.runAdmission _ _ _ _).mp i.proverRun).2,
    (StateTransition.runFromMeaning _ _ _ _).mp ((StateTransition.runAdmission _ _ _ _).mp i.verifierRun).2⟩

theorem acceptedExtraction (m : Model) (checked : knowledge m = true)
    (i : AcceptedInteraction m) (held : i.transcript ∈ m.adversary) :
    ∃ e, e ∈ m.extractor ∧ e.transcript = i.transcript ∧ (i.transcript.statement,e.witness) ∈ m.witnesses :=
  (exactKnowledge m).mp checked _ held i.accepted

def failures (m : Model) : List Transcript :=
  m.adversary.filter (fun t => accepts m t && !extractable m t)

theorem failureMeaning (m : Model) (t : Transcript) : t ∈ failures m ↔
    t ∈ m.adversary ∧ accepts m t = true ∧ extractable m t = false := by
  constructor
  · intro h; have p := (filterMemberIff _ _ _).mp h; have q := (andTrue _ _).mp p.2
    exact ⟨p.1,q.1,(notTrue _).mp q.2⟩
  · intro h; exact (filterMemberIff _ _ _).mpr ⟨h.1,(andTrue _ _).mpr ⟨h.2.1,(notTrue _).mpr h.2.2⟩⟩

theorem missingStatement (m : Model) (t : Transcript) (absent : t.statement ∉ m.statements) : accepts m t ≠ true :=
  fun h => absent ((acceptanceMeaning _ _).mp h).1

structure Extension (first second : Model) : Prop where
  statements : ∀ x, x ∈ first.statements → x ∈ second.statements
  witnesses : ∀ x, x ∈ first.witnesses → x ∈ second.witnesses
  transcripts : ∀ x, x ∈ first.transcripts → x ∈ second.transcripts
  acceptance : ∀ x, x ∈ first.acceptance → x ∈ second.acceptance
  extractor : ∀ x, x ∈ first.extractor → x ∈ second.extractor
  adversary : ∀ x, x ∈ first.adversary → x ∈ second.adversary
  proverRuns : ∀ initial actions trace, StateTransition.run first.prover initial actions = .ok trace → StateTransition.run second.prover initial actions = .ok trace
  verifierRuns : ∀ initial actions trace, StateTransition.run first.verifier initial actions = .ok trace → StateTransition.run second.verifier initial actions = .ok trace

theorem acceptanceExtension (first second : Model) (inc : Extension first second) (t : Transcript)
    (h : accepts first t = true) : accepts second t = true := by
  have p := (acceptanceMeaning _ _).mp h
  exact (acceptanceMeaning _ _).mpr ⟨inc.statements _ p.1,inc.transcripts _ p.2.1,inc.acceptance _ p.2.2⟩

theorem extractionExtension (first second : Model) (inc : Extension first second) (t : Transcript)
    (h : extractable first t = true) : extractable second t = true := by
  obtain ⟨e,held,same,witness⟩ := (exactExtraction _ _).mp h
  exact (exactExtraction _ _).mpr ⟨e,inc.extractor _ held,same,inc.witnesses _ witness⟩

def extendInteraction (first second : Model) (inc : Extension first second) (i : Interaction first) : Interaction second :=
  ⟨i.transcript,inc.transcripts _ i.source,inc.statements _ i.statementHeld,
   inc.proverRuns _ _ _ i.proverRun,i.interfaceHeld,inc.verifierRuns _ _ _ i.verifierRun⟩

def extendAccepted (first second : Model) (inc : Extension first second) (i : AcceptedInteraction first) : AcceptedInteraction second :=
  ⟨extendInteraction _ _ inc i.toInteraction,acceptanceExtension _ _ inc _ i.accepted⟩

theorem extensionRetainsTranscript (first second : Model) (inc : Extension first second) (i : Interaction first) :
    (extendInteraction _ _ inc i).transcript = i.transcript := rfl

end SFT.Computation.ProofKnowledge
