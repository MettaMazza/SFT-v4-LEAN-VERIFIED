import SFT.Chemistry.SequentialMechanism
namespace SFT.Chemistry.DiffusionLimitedReaction
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
open SequentialMechanism
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure ExactPositiveCompletionRatio where
 value : Rat

theorem ExactPositiveCompletionRatio.mk.inj {x0 y0} (h : ExactPositiveCompletionRatio.mk x0 = ExactPositiveCompletionRatio.mk y0) : x0 = y0 := by
  cases h
  exact rfl

theorem ExactPositiveCompletionRatio.mk.inj_iff {x0 y0} : ExactPositiveCompletionRatio.mk x0 = ExactPositiveCompletionRatio.mk y0 ↔ x0 = y0 := by
  constructor
  · exact ExactPositiveCompletionRatio.mk.inj
  · intro h0
    cases h0
    rfl

set_option genInjectivity false in
inductive RatioInput where
 | fraction (value : Rat)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction.inj : ∀ {value value_1 : Rat},
  SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction value =
      SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction.inj_iff : ∀ (value value_1 : Rat),
  SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction value =
      SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.RatioInput.fraction.inj
  · rintro rfl
    rfl
def makeExactPositiveCompletionRatio (input : RatioInput) : Except String ExactPositiveCompletionRatio := do
 let value ← match input with
  | .fraction r=>pure r
  | .other=>throw "completion relation must be exact and positive"
 if value.num ≤ 0 then throw "completion relation must be exact and positive"
 pure ⟨value⟩
def ratioFromCounts (cycles interval : SequentialMechanism.CountInput) : Except String ExactPositiveCompletionRatio := do
 let cycles ← match cycles with
  | .count n=>pure n
  | .other=>throw "diffusion-limited completion relation requires exact positive counts"
 let interval ← match interval with
  | .count n=>pure n
  | .other=>throw "diffusion-limited completion relation requires exact positive counts"
 makeExactPositiveCompletionRatio (.fraction (LeptonIntervals.normalize (.ofNat cycles.value) interval.value interval.positive))
set_option genInjectivity false in
structure RetainedTransportState where
 stateIdentity : HeldLabel
 transportedIdentity : HeldLabel
 pathPosition : PositiveCount
 stateStatus : HeldLabel

theorem RetainedTransportState.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : RetainedTransportState.mk x0 x1 x2 x3 = RetainedTransportState.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem RetainedTransportState.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : RetainedTransportState.mk x0 x1 x2 x3 = RetainedTransportState.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact RetainedTransportState.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def makeState (identity transported : LabelInput) (position : SequentialMechanism.CountInput) (status : LabelInput) : Except String RetainedTransportState := do
 let identity ← match identity with
  | .held l=>if Text.equal l.family "registered-transport-reaction-state" then pure l else throw "transport state identity must remain registered"
  | .other=>throw "transport state identity must remain registered"
 let transported ← match transported with
  | .held l=>if Text.equal l.family "held-transported-reactant" then pure l else throw "transported reactant identity must remain held"
  | .other=>throw "transported reactant identity must remain held"
 let position ← match position with
  | .count v=>pure v
  | .other=>throw "transport path position must be positive"
 let status ← match status with
  | .held l=>if Text.equal l.family "held-transport-state-status" then pure l else throw "transport state status must remain held"
  | .other=>throw "transport state status must remain held"
 pure ⟨identity,transported,position,status⟩
set_option genInjectivity false in
structure RetainedTransportTransition where
 transitionIdentity : HeldLabel
 entryState : HeldLabel
 exitState : HeldLabel
 conditionBoundary : HeldLabel
 evidenceStatus : HeldLabel

theorem RetainedTransportTransition.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : RetainedTransportTransition.mk x0 x1 x2 x3 x4 = RetainedTransportTransition.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem RetainedTransportTransition.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : RetainedTransportTransition.mk x0 x1 x2 x3 x4 = RetainedTransportTransition.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact RetainedTransportTransition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def makeTransition (identity entry exit condition status : LabelInput) : Except String RetainedTransportTransition := do
 let identity ← match identity with
  | .held l=>if Text.equal l.family "registered-transport-transition" then pure l else throw "transport transition identity must remain registered"
  | .other=>throw "transport transition identity must remain registered"
 let entry ← match entry with
  | .held l=>if Text.equal l.family "registered-transport-reaction-state" then pure l else throw "transport transition requires distinct registered states"
  | .other=>throw "transport transition requires distinct registered states"
 let exit ← match exit with
  | .held l=>if Text.equal l.family "registered-transport-reaction-state" then pure l else throw "transport transition requires distinct registered states"
  | .other=>throw "transport transition requires distinct registered states"
 if equalLabel entry exit then throw "transport transition requires distinct registered states"
 let condition ← match condition with
  | .held l=>if Text.equal l.family "held-transport-reaction-condition" then pure l else throw "transport condition boundary must remain held"
  | .other=>throw "transport condition boundary must remain held"
 let status ← match status with
  | .held l=>if Text.equal l.family "held-transport-transition-status" then pure l else throw "transport evidence status must remain held"
  | .other=>throw "transport evidence status must remain held"
 pure ⟨identity,entry,exit,condition,status⟩
set_option genInjectivity false in
inductive TransportStateInput where
 | state (value : RetainedTransportState)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state.inj : ∀ {value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedTransportState},
  SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state value =
      SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state.inj_iff : ∀ (value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedTransportState),
  SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state value =
      SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.TransportStateInput.state.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive TransportTransitionInput where
 | transition (value : RetainedTransportTransition)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition.inj : ∀ {value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedTransportTransition},
  SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition value =
      SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition.inj_iff : ∀ (value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedTransportTransition),
  SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition value =
      SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.TransportTransitionInput.transition.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure CompleteFiniteTransportPath where
 pathIdentity : HeldLabel
 orderedStates : List RetainedTransportState
 orderedTransitions : List RetainedTransportTransition

theorem CompleteFiniteTransportPath.mk.inj {x0 x1 x2 y0 y1 y2} (h : CompleteFiniteTransportPath.mk x0 x1 x2 = CompleteFiniteTransportPath.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem CompleteFiniteTransportPath.mk.inj_iff {x0 x1 x2 y0 y1 y2} : CompleteFiniteTransportPath.mk x0 x1 x2 = CompleteFiniteTransportPath.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact CompleteFiniteTransportPath.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def makePath (identity : LabelInput) (states : List TransportStateInput) (transitions : List TransportTransitionInput) : Except String CompleteFiniteTransportPath := do
 let identity ← match identity with
  | .held l=>if Text.equal l.family "registered-finite-transport-path" then pure l else throw "finite transport path identity must remain registered"
  | .other=>throw "finite transport path identity must remain registered"
 if states.length<2 || transitions.length != states.length-1 then throw "finite transport path requires every state and adjacent transition"
 let states ← states.mapM fun s=>match s with
  | .state s=>pure s
  | .other=>throw "transport path contains an unregistered state"
 let transitions ← transitions.mapM fun t=>match t with
  | .transition t=>pure t
  | .other=>throw "transport path contains an unregistered transition"
 if !(states.zipIdx.all fun (s,i)=>s.pathPosition.value==i+1) then throw "transport path positions must be complete and gap-free"
 let first ← match states.head? with | some s=>pure s | none=>throw "tuple index out of range"
 if states.any (fun s=> !equalLabel s.transportedIdentity first.transportedIdentity) then throw "the same reactant identity must be retained through transport"
 let firstEdge ← match transitions.head? with | some t=>pure t | none=>throw "tuple index out of range"
 let _ ← transitions.zipIdx.mapM fun (edge,i)=>do
  let entry ← match (states.drop i).head? with | some s=>pure s | none=>throw "tuple index out of range"
  let exit ← match (states.drop (i+1)).head? with | some s=>pure s | none=>throw "tuple index out of range"
  if !equalLabel edge.entryState entry.stateIdentity || !equalLabel edge.exitState exit.stateIdentity then
   throw "each transport transition must join its adjacent retained states"
  if !equalLabel edge.conditionBoundary firstEdge.conditionBoundary then throw "one transport path requires one exact held condition boundary"
  pure ()
 pure ⟨identity,states,transitions⟩
def exitState (path : CompleteFiniteTransportPath) : Except String HeldLabel :=
 match path.orderedStates.getLast? with | some s=>pure s.stateIdentity | none=>throw "tuple index out of range"
set_option genInjectivity false in
structure RetainedReactionOccurrence where
 reactionIdentity : HeldLabel
 encounterEntryState : HeldLabel
 productState : HeldLabel
 conditionBoundary : HeldLabel
 evidenceStatus : HeldLabel

theorem RetainedReactionOccurrence.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : RetainedReactionOccurrence.mk x0 x1 x2 x3 x4 = RetainedReactionOccurrence.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem RetainedReactionOccurrence.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : RetainedReactionOccurrence.mk x0 x1 x2 x3 x4 = RetainedReactionOccurrence.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact RetainedReactionOccurrence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def makeReaction (identity encounter product condition status : LabelInput) : Except String RetainedReactionOccurrence := do
 let identity ← match identity with
  | .held l=>if Text.equal l.family "registered-reaction-occurrence" then pure l else throw "reaction occurrence must remain registered"
  | .other=>throw "reaction occurrence must remain registered"
 let encounter ← match encounter with
  | .held l=>if Text.equal l.family "registered-transport-reaction-state" then pure l else throw "reaction occurrence requires distinct encounter and product states"
  | .other=>throw "reaction occurrence requires distinct encounter and product states"
 let product ← match product with
  | .held l=>if Text.equal l.family "registered-transport-reaction-state" then pure l else throw "reaction occurrence requires distinct encounter and product states"
  | .other=>throw "reaction occurrence requires distinct encounter and product states"
 if equalLabel encounter product then throw "reaction occurrence requires distinct encounter and product states"
 let condition ← match condition with
  | .held l=>if Text.equal l.family "held-transport-reaction-condition" then pure l else throw "reaction condition boundary must remain held"
  | .other=>throw "reaction condition boundary must remain held"
 let status ← match status with
  | .held l=>if Text.equal l.family "held-reaction-status" then pure l else throw "reaction evidence status must remain held"
  | .other=>throw "reaction evidence status must remain held"
 pure ⟨identity,encounter,product,condition,status⟩
set_option genInjectivity false in
inductive PathInput where
 | path (value : CompleteFiniteTransportPath)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.PathInput.path.inj : ∀ {value value_1 : SFT.Chemistry.DiffusionLimitedReaction.CompleteFiniteTransportPath},
  SFT.Chemistry.DiffusionLimitedReaction.PathInput.path value =
      SFT.Chemistry.DiffusionLimitedReaction.PathInput.path value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.PathInput.path.inj_iff : ∀ (value value_1 : SFT.Chemistry.DiffusionLimitedReaction.CompleteFiniteTransportPath),
  SFT.Chemistry.DiffusionLimitedReaction.PathInput.path value =
      SFT.Chemistry.DiffusionLimitedReaction.PathInput.path value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.PathInput.path.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive ReactionInput where
 | reaction (value : RetainedReactionOccurrence)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction.inj : ∀ {value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedReactionOccurrence},
  SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction value =
      SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction.inj_iff : ∀ (value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RetainedReactionOccurrence),
  SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction value =
      SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.ReactionInput.reaction.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure ExactDiffusionLimitedReactionBoundary where
 transportPathIdentity : HeldLabel
 transportedIdentity : HeldLabel
 completeTransportWord : List RetainedTransportTransition
 encounterState : HeldLabel
 reactionOccurrence : RetainedReactionOccurrence
 completedReactionCount : PositiveCount
 boundaryIdentity : HeldLabel

theorem ExactDiffusionLimitedReactionBoundary.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : ExactDiffusionLimitedReactionBoundary.mk x0 x1 x2 x3 x4 x5 x6 = ExactDiffusionLimitedReactionBoundary.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ExactDiffusionLimitedReactionBoundary.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : ExactDiffusionLimitedReactionBoundary.mk x0 x1 x2 x3 x4 x5 x6 = ExactDiffusionLimitedReactionBoundary.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact ExactDiffusionLimitedReactionBoundary.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def forcedDiffusionLimitedReactionBoundary (path : PathInput) (reaction : ReactionInput) : Except String ExactDiffusionLimitedReactionBoundary := do
 let path ← match path with
  | .path p=>pure p
  | .other=>throw "diffusion-limited boundary requires complete transport and reaction objects"
 let reaction ← match reaction with
  | .reaction q=>pure q
  | .other=>throw "diffusion-limited boundary requires complete transport and reaction objects"
 let exit ← exitState path
 if !equalLabel exit reaction.encounterEntryState then throw "transport exit must be the exact reaction encounter entry"
 let last ← match path.orderedTransitions.getLast? with | some e=>pure e | none=>throw "tuple index out of range"
 if !equalLabel last.conditionBoundary reaction.conditionBoundary then throw "transport and reaction must share the exact held condition boundary"
 let first ← match path.orderedStates.head? with | some s=>pure s | none=>throw "tuple index out of range"
 pure ⟨path.pathIdentity,first.transportedIdentity,path.orderedTransitions,exit,reaction,⟨1,by decide⟩,
  ⟨"exact-diffusion-limited-reaction-boundary","reaction-occurrence-is-admissible-only-after-complete-finite-transport-word-closes-on-encounter",rfl,rfl⟩⟩
set_option genInjectivity false in
structure RegisteredTransportReactionOccurrence where
 sourceOccurrence : PositiveCount
 transportPath : CompleteFiniteTransportPath
 reaction : RetainedReactionOccurrence
 observationParts : PositiveCount

theorem RegisteredTransportReactionOccurrence.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : RegisteredTransportReactionOccurrence.mk x0 x1 x2 x3 = RegisteredTransportReactionOccurrence.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem RegisteredTransportReactionOccurrence.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : RegisteredTransportReactionOccurrence.mk x0 x1 x2 x3 = RegisteredTransportReactionOccurrence.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact RegisteredTransportReactionOccurrence.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def makeOccurrence (source : SequentialMechanism.CountInput) (path : PathInput) (reaction : ReactionInput) (parts : SequentialMechanism.CountInput) : Except String RegisteredTransportReactionOccurrence := do
 let source ← match source with
  | .count v=>pure v
  | .other=>throw "transport-reaction source occurrence must be positive"
 let _ ← forcedDiffusionLimitedReactionBoundary path reaction
 let parts ← match parts with
  | .count v=>pure v
  | .other=>throw "transport-reaction observation interval must be positive"
 let path ← match path with | .path p=>pure p | .other=>throw "diffusion-limited boundary requires complete transport and reaction objects"
 let reaction ← match reaction with | .reaction q=>pure q | .other=>throw "diffusion-limited boundary requires complete transport and reaction objects"
 pure ⟨source,path,reaction,parts⟩
set_option genInjectivity false in
inductive OccurrenceInput where
 | occurrence (value : RegisteredTransportReactionOccurrence)
 | other

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence.inj : ∀ {value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RegisteredTransportReactionOccurrence},
  SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence value =
      SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence.inj_iff : ∀ (value value_1 : SFT.Chemistry.DiffusionLimitedReaction.RegisteredTransportReactionOccurrence),
  SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence value =
      SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DiffusionLimitedReaction.OccurrenceInput.occurrence.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure CompleteTransportReactionFamily where
 orderedOccurrences : List RegisteredTransportReactionOccurrence

theorem CompleteTransportReactionFamily.mk.inj {x0 y0} (h : CompleteTransportReactionFamily.mk x0 = CompleteTransportReactionFamily.mk y0) : x0 = y0 := by
  cases h
  exact rfl

theorem CompleteTransportReactionFamily.mk.inj_iff {x0 y0} : CompleteTransportReactionFamily.mk x0 = CompleteTransportReactionFamily.mk y0 ↔ x0 = y0 := by
  constructor
  · exact CompleteTransportReactionFamily.mk.inj
  · intro h0
    cases h0
    rfl

def makeFamily (occurrences : List OccurrenceInput) : Except String CompleteTransportReactionFamily := do
 if occurrences.isEmpty then throw "transport-reaction family requires at least one complete occurrence"
 let occurrences ← occurrences.mapM fun row=>match row with
  | .occurrence o=>pure o
  | .other=>throw "transport-reaction family requires at least one complete occurrence"
 if !(occurrences.zipIdx.all fun (o,i)=>o.sourceOccurrence.value==i+1) then throw "transport-reaction occurrences must be complete and gap-free"
 pure ⟨occurrences⟩
def equalTransition (a b : RetainedTransportTransition) : Bool :=
 equalLabel a.transitionIdentity b.transitionIdentity && equalLabel a.entryState b.entryState && equalLabel a.exitState b.exitState && equalLabel a.conditionBoundary b.conditionBoundary && equalLabel a.evidenceStatus b.evidenceStatus
def equalReaction (a b : RetainedReactionOccurrence) : Bool :=
 equalLabel a.reactionIdentity b.reactionIdentity && equalLabel a.encounterEntryState b.encounterEntryState && equalLabel a.productState b.productState && equalLabel a.conditionBoundary b.conditionBoundary && equalLabel a.evidenceStatus b.evidenceStatus
def equalBoundary (a b : ExactDiffusionLimitedReactionBoundary) : Bool :=
 equalLabel a.transportPathIdentity b.transportPathIdentity && equalLabel a.transportedIdentity b.transportedIdentity &&
 a.completeTransportWord.length==b.completeTransportWord.length && (a.completeTransportWord.zip b.completeTransportWord).all (fun (x,y)=>equalTransition x y) &&
 equalLabel a.encounterState b.encounterState && equalReaction a.reactionOccurrence b.reactionOccurrence &&
 a.completedReactionCount.value==b.completedReactionCount.value && equalLabel a.boundaryIdentity b.boundaryIdentity
def appendTransportReactionPreservesCompleteFamily (family : CompleteTransportReactionFamily) (successor : RegisteredTransportReactionOccurrence) : Except String Bool := do
 if successor.sourceOccurrence.value != family.orderedOccurrences.length+1 then throw "transport-reaction successor must be the next positive occurrence"
 let prior ← family.orderedOccurrences.mapM fun row=>forcedDiffusionLimitedReactionBoundary (.path row.transportPath) (.reaction row.reaction)
 let extended ← makeFamily ((family.orderedOccurrences++[successor]).map OccurrenceInput.occurrence)
 let results ← extended.orderedOccurrences.mapM fun row=>forcedDiffusionLimitedReactionBoundary (.path row.transportPath) (.reaction row.reaction)
 let n ← count extended.orderedOccurrences.length
 let parts ← count (extended.orderedOccurrences.foldl (fun n row=>n+row.observationParts.value) 0)
 let _ ← ratioFromCounts (.count n) (.count parts)
 let retained := results.take prior.length
 pure (retained.length==prior.length && (retained.zip prior).all (fun (a,b)=>equalBoundary a b) && results.length==prior.length+1)
def witnessPath (label : String) (transported : String := "reactant-a") : Except String CompleteFiniteTransportPath := do
 let states ← (List.range 4).mapM fun i=>do
  makeState (.held (← heldLabel "registered-transport-reaction-state" (Text.intercalate "" [label,"-state-",toString (i+1)])))
   (.held (← heldLabel "held-transported-reactant" transported)) (.count (← count (i+1))) (.held ⟨"held-transport-state-status","retained",rfl,rfl⟩)
 let edges ← (states.zip (states.drop 1)).zipIdx.mapM fun ((entry,exit),i)=>do
  makeTransition (.held (← heldLabel "registered-transport-transition" (Text.intercalate "" [label,"-edge-",toString (i+1)])))
   (.held entry.stateIdentity) (.held exit.stateIdentity) (.held ⟨"held-transport-reaction-condition","held-condition",rfl,rfl⟩)
   (.held ⟨"held-transport-transition-status","retained",rfl,rfl⟩)
 makePath (.held (← heldLabel "registered-finite-transport-path" label)) (states.map TransportStateInput.state) (edges.map TransportTransitionInput.transition)
def witnessReaction (path : CompleteFiniteTransportPath) (label : String := "reaction-a") : Except String RetainedReactionOccurrence := do
 let last ← match path.orderedTransitions.getLast? with | some e=>pure e | none=>throw "tuple index out of range"
 makeReaction (.held (← heldLabel "registered-reaction-occurrence" label)) (.held (← exitState path))
  (.held (← heldLabel "registered-transport-reaction-state" (Text.append label "-product"))) (.held last.conditionBoundary) (.held ⟨"held-reaction-status","retained",rfl,rfl⟩)
def base : Except String CompleteFiniteTransportPath := witnessPath "path-a"
def completePathWitness : Except String Bool := do
 let path ← base
 let result ← forcedDiffusionLimitedReactionBoundary (.path path) (.reaction (← witnessReaction path))
 pure (result.completeTransportWord.length==path.orderedStates.length-1)
def exactBoundaryWitness : Except String Bool := do
 let path ← base
 let reaction ← witnessReaction path
 let result ← forcedDiffusionLimitedReactionBoundary (.path path) (.reaction reaction)
 pure (equalLabel result.encounterState reaction.encounterEntryState)
def completionRelationWitness : Except String Bool := do
 let r ← ratioFromCounts (.count ⟨3,by decide⟩) (.count ⟨2,by decide⟩)
 pure (@decide (r.value.num=3) (Int.decEq _ _) && r.value.den==2)
def successorWitness : Except String Bool := do
 let path ← base
 let prior ← makeOccurrence (.count ⟨1,by decide⟩) (.path path) (.reaction (← witnessReaction path)) (.count ⟨7,by decide⟩)
 let family ← makeFamily [.occurrence prior]
 let next ← witnessPath "path-b" "reactant-b"
 let successor ← makeOccurrence (.count ⟨2,by decide⟩) (.path next) (.reaction (← witnessReaction next "reaction-b")) (.count ⟨5,by decide⟩)
 appendTransportReactionPreservesCompleteFamily family successor
theorem completePath : completePathWitness=.ok true := rfl
theorem exactBoundary : exactBoundaryWitness=.ok true := rfl
theorem completionRelation : completionRelationWitness=.ok true := rfl
theorem completeSuccessorFamily : successorWitness=.ok true := rfl
end SFT.Chemistry.DiffusionLimitedReaction
