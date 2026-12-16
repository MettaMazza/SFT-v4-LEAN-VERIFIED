import SFT.Chemistry.ReactionMechanism
namespace SFT.Chemistry.ReactionIntermediate
open SFT.Foundation.Count.TraceDerivation
set_option genInjectivity false in
structure Raw where
 species : String
 producedBy : String
 consumedBy : String

theorem Raw.mk.inj {x0 x1 x2 y0 y1 y2} (h : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def admit (r : Raw) : Except String Raw :=
 if !SourceText.nonblank r.species || !SourceText.nonblank r.producedBy ||
 !SourceText.nonblank r.consumedBy || decide (r.producedBy=r.consumedBy) then
 .error "intermediate requires distinct producing and consuming steps"
 else .ok r
set_option genInjectivity false in
structure Witness where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Witness.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Witness.mk raw accepted = Witness.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Witness.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Witness.mk raw accepted = Witness.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Witness.mk.inj
  · rintro h0
    cases h0
    rfl


-- The ordered decomposition records actual positions, including repeated step names.
set_option genInjectivity false in
structure Occurrence where
 witness : Witness
 before : List ReactionMechanism.BoundStep
 producing : ReactionMechanism.BoundStep
 between : List ReactionMechanism.BoundStep
 consuming : ReactionMechanism.BoundStep
 after : List ReactionMechanism.BoundStep
 producerName : producing.step.raw.identity=witness.raw.producedBy
 consumerName : consuming.step.raw.identity=witness.raw.consumedBy
 produced : witness.raw.species∈producing.reaction.trace.raw.products
 consumed : witness.raw.species∈consuming.reaction.trace.raw.reactants

theorem Occurrence.mk.inj {witness : Witness} {before : List SFT.Chemistry.ReactionMechanism.BoundStep} {producing : SFT.Chemistry.ReactionMechanism.BoundStep} {between : List SFT.Chemistry.ReactionMechanism.BoundStep} {consuming : SFT.Chemistry.ReactionMechanism.BoundStep} {after : List SFT.Chemistry.ReactionMechanism.BoundStep} {producerName : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step producing)) = Raw.producedBy (Witness.raw witness)} {consumerName : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step consuming)) = Raw.consumedBy (Witness.raw witness)} {produced : Raw.species (Witness.raw witness) ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction producing)))} {consumed : Raw.species (Witness.raw witness) ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction consuming)))} {witness_1 : Witness} {before_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {producing_1 : SFT.Chemistry.ReactionMechanism.BoundStep} {between_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {consuming_1 : SFT.Chemistry.ReactionMechanism.BoundStep} {after_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {producerName_1 : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step producing_1)) = Raw.producedBy (Witness.raw witness_1)} {consumerName_1 : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step consuming_1)) = Raw.consumedBy (Witness.raw witness_1)} {produced_1 : Raw.species (Witness.raw witness_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction producing_1)))} {consumed_1 : Raw.species (Witness.raw witness_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction consuming_1)))} (h : Occurrence.mk witness before producing between consuming after producerName consumerName produced consumed = Occurrence.mk witness_1 before_1 producing_1 between_1 consuming_1 after_1 producerName_1 consumerName_1 produced_1 consumed_1) :
    witness = witness_1 ∧ before = before_1 ∧ producing = producing_1 ∧ between = between_1 ∧ consuming = consuming_1 ∧ after = after_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Occurrence.mk.inj_iff {witness : Witness} {before : List SFT.Chemistry.ReactionMechanism.BoundStep} {producing : SFT.Chemistry.ReactionMechanism.BoundStep} {between : List SFT.Chemistry.ReactionMechanism.BoundStep} {consuming : SFT.Chemistry.ReactionMechanism.BoundStep} {after : List SFT.Chemistry.ReactionMechanism.BoundStep} {producerName : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step producing)) = Raw.producedBy (Witness.raw witness)} {consumerName : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step consuming)) = Raw.consumedBy (Witness.raw witness)} {produced : Raw.species (Witness.raw witness) ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction producing)))} {consumed : Raw.species (Witness.raw witness) ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction consuming)))} {witness_1 : Witness} {before_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {producing_1 : SFT.Chemistry.ReactionMechanism.BoundStep} {between_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {consuming_1 : SFT.Chemistry.ReactionMechanism.BoundStep} {after_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {producerName_1 : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step producing_1)) = Raw.producedBy (Witness.raw witness_1)} {consumerName_1 : SFT.Chemistry.ReactionMechanism.RawStep.identity (SFT.Chemistry.ReactionMechanism.Step.raw (SFT.Chemistry.ReactionMechanism.BoundStep.step consuming_1)) = Raw.consumedBy (Witness.raw witness_1)} {produced_1 : Raw.species (Witness.raw witness_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction producing_1)))} {consumed_1 : Raw.species (Witness.raw witness_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundStep.reaction consuming_1)))} :
    Occurrence.mk witness before producing between consuming after producerName consumerName produced consumed = Occurrence.mk witness_1 before_1 producing_1 between_1 consuming_1 after_1 producerName_1 consumerName_1 produced_1 consumed_1 ↔ witness = witness_1 ∧ before = before_1 ∧ producing = producing_1 ∧ between = between_1 ∧ consuming = consuming_1 ∧ after = after_1 := by
  constructor
  · exact Occurrence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def word (o : Occurrence) := o.before++(o.producing::(o.between++(o.consuming::o.after)))

theorem productionRetained (o : Occurrence) : o.producing∈word o :=
 memAppendRight _ _ _ (.head _)
theorem consumptionRetained (o : Occurrence) : o.consuming∈word o :=
 memAppendRight _ _ _ (.tail _ (memAppendRight _ _ _ (.head _)))

def producerPosition (o : Occurrence) := o.before.length
def consumerPosition (o : Occurrence) := o.before.length+1+o.between.length

theorem productionPrecedesConsumption (o : Occurrence) : producerPosition o < consumerPosition o :=
 Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (Nat.le_add_right _ _)

def pairTrace (o : Occurrence) :=
 [(o.witness.raw.species,o.producing.step.raw.identity),(o.witness.raw.species,o.consuming.step.raw.identity)]
theorem completePairIdentity (o : Occurrence) :
 pairTrace o=[(o.witness.raw.species,o.witness.raw.producedBy),(o.witness.raw.species,o.witness.raw.consumedBy)] := by
 unfold pairTrace
 rw [o.producerName,o.consumerName]

-- The internal occurrence contributes the same species to production and consumption.
def pairedProducts (o : Occurrence) := [o.witness.raw.species]
def pairedReactants (o : Occurrence) := [o.witness.raw.species]
theorem pairedContributionCancels (o : Occurrence) : pairedProducts o=pairedReactants o := rfl

theorem cancellingPairPreservesResidual (o : Occurrence) (remainingProducts remainingReactants : List String)
 (balanced : remainingProducts=remainingReactants) :
 pairedProducts o++remainingProducts=pairedReactants o++remainingReactants :=
 congrArg (List.cons o.witness.raw.species) balanced

def occurrences (species : String) (rows : List String) :=
 (rows.filter fun row => SFT.Host.Text.equal species row).length

set_option genInjectivity false in
structure Bound where
 occurrence : Occurrence
 mechanism : ReactionMechanism.BoundMechanism
 fullWord : word occurrence=mechanism.steps
 netBalance : occurrences occurrence.witness.raw.species mechanism.overall.trace.raw.reactants=
  occurrences occurrence.witness.raw.species mechanism.overall.trace.raw.products

theorem Bound.mk.inj {occurrence : Occurrence} {mechanism : SFT.Chemistry.ReactionMechanism.BoundMechanism} {fullWord : word occurrence = SFT.Chemistry.ReactionMechanism.BoundMechanism.steps mechanism} {netBalance : occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence))) (SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism)))) = occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence))) (SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism))))} {occurrence_1 : Occurrence} {mechanism_1 : SFT.Chemistry.ReactionMechanism.BoundMechanism} {fullWord_1 : word occurrence_1 = SFT.Chemistry.ReactionMechanism.BoundMechanism.steps mechanism_1} {netBalance_1 : occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence_1))) (SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism_1)))) = occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence_1))) (SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism_1))))} (h : Bound.mk occurrence mechanism fullWord netBalance = Bound.mk occurrence_1 mechanism_1 fullWord_1 netBalance_1) :
    occurrence = occurrence_1 ∧ mechanism = mechanism_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Bound.mk.inj_iff {occurrence : Occurrence} {mechanism : SFT.Chemistry.ReactionMechanism.BoundMechanism} {fullWord : word occurrence = SFT.Chemistry.ReactionMechanism.BoundMechanism.steps mechanism} {netBalance : occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence))) (SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism)))) = occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence))) (SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism))))} {occurrence_1 : Occurrence} {mechanism_1 : SFT.Chemistry.ReactionMechanism.BoundMechanism} {fullWord_1 : word occurrence_1 = SFT.Chemistry.ReactionMechanism.BoundMechanism.steps mechanism_1} {netBalance_1 : occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence_1))) (SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism_1)))) = occurrences (Raw.species (Witness.raw (Occurrence.witness occurrence_1))) (SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall mechanism_1))))} :
    Bound.mk occurrence mechanism fullWord netBalance = Bound.mk occurrence_1 mechanism_1 fullWord_1 netBalance_1 ↔ occurrence = occurrence_1 ∧ mechanism = mechanism_1 := by
  constructor
  · exact Bound.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


theorem allInternalStatesRetained (b : Bound) :
 b.mechanism.firstState::ReactionMechanism.outputs b.mechanism.mechanism.raw.steps =
 ReactionMechanism.inputs b.mechanism.mechanism.raw.steps++[b.mechanism.finalState] :=
 ReactionMechanism.internalStatesCancel b.mechanism

theorem producerInCompleteMechanism (b : Bound) : b.occurrence.producing∈b.mechanism.steps := by
 rw [← b.fullWord]; exact productionRetained b.occurrence

theorem consumerInCompleteMechanism (b : Bound) : b.occurrence.consuming∈b.mechanism.steps := by
 rw [← b.fullWord]; exact consumptionRetained b.occurrence

theorem absentNetEndpointChange (b : Bound) :
 occurrences b.occurrence.witness.raw.species b.mechanism.overall.trace.raw.reactants=
 occurrences b.occurrence.witness.raw.species b.mechanism.overall.trace.raw.products := b.netBalance

def extend (o : Occurrence) (next : ReactionMechanism.BoundStep) : Occurrence :=
 {o with after := o.after++[next]}
theorem successorKeepsIdentity (o : Occurrence) (next : ReactionMechanism.BoundStep) :
 (extend o next).witness=o.witness := rfl
theorem successorKeepsOrder (o : Occurrence) (next : ReactionMechanism.BoundStep) :
 producerPosition (extend o next)<consumerPosition (extend o next) := productionPrecedesConsumption o

theorem successorKeepsPair (o : Occurrence) (next : ReactionMechanism.BoundStep) :
 pairTrace (extend o next)=pairTrace o := rfl

theorem successorWord (o : Occurrence) (next : ReactionMechanism.BoundStep) :
 word (extend o next)=word o++[next] := by
 change o.before++(o.producing::(o.between++(o.consuming::(o.after++[next])))) =
  (o.before++(o.producing::(o.between++(o.consuming::o.after))))++[next]
 rw [SFT.Mathematics.ExactTraceArithmetic.appendAssociative]
 apply congrArg (fun xs => o.before++xs)
 apply congrArg (List.cons o.producing)
 exact (SFT.Mathematics.ExactTraceArithmetic.appendAssociative o.between (o.consuming::o.after) [next]).symm

def base (w : Witness) (p c : ReactionMechanism.BoundStep)
 (hp : p.step.raw.identity=w.raw.producedBy) (hc : c.step.raw.identity=w.raw.consumedBy)
 (produced : w.raw.species∈p.reaction.trace.raw.products)
 (consumed : w.raw.species∈c.reaction.trace.raw.reactants) : Occurrence :=
 ⟨w,[],p,[],c,[],hp,hc,produced,consumed⟩

theorem baseWord (w : Witness) (p c : ReactionMechanism.BoundStep)
 (hp : p.step.raw.identity=w.raw.producedBy) (hc : c.step.raw.identity=w.raw.consumedBy)
 (produced : w.raw.species∈p.reaction.trace.raw.products)
 (consumed : w.raw.species∈c.reaction.trace.raw.reactants) :
 word (base w p c hp hc produced consumed)=[p,c] := rfl

theorem cancelMatchedContribution (products reactants : Nat)
 (paired : products+1=reactants+1) : products=reactants := Nat.succ.inj paired

end SFT.Chemistry.ReactionIntermediate
