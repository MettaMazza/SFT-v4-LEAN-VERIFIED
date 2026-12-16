import SFT.Chemistry.CatalyticPathway
import SFT.Mathematics.ProbabilityModes
namespace SFT.Chemistry.CatalyticSelectivity
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
open SFT.Mathematics.ProbabilityModes
set_option genInjectivity false in
structure Raw where
 species : List HeldLabel
 reactions : List (PositiveCount × PositiveCount)

theorem Raw.mk.inj {x0 x1 y0 y1} (h : Raw.mk x0 x1 = Raw.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 y0 y1} : Raw.mk x0 x1 = Raw.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def admit (r : Raw) : Except String Raw :=
 if r.species.isEmpty || r.reactions.isEmpty then .error "network requires species and reaction support" else .ok r

set_option genInjectivity false in
structure Event where
 product : String
 pathway : CatalyticPathway.Selected
 sourceRecord : SFT.Host.Canonical.Value
 productBinding : pathway.comparison.alternative.activation.mechanism.finalState=product

theorem Event.mk.inj {product : String} {pathway : SFT.Chemistry.CatalyticPathway.Selected} {sourceRecord : SFT.Host.Canonical.Value} {productBinding : SFT.Chemistry.ReactionMechanism.BoundMechanism.finalState (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison pathway)))) = product} {product_1 : String} {pathway_1 : SFT.Chemistry.CatalyticPathway.Selected} {sourceRecord_1 : SFT.Host.Canonical.Value} {productBinding_1 : SFT.Chemistry.ReactionMechanism.BoundMechanism.finalState (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison pathway_1)))) = product_1} (h : Event.mk product pathway sourceRecord productBinding = Event.mk product_1 pathway_1 sourceRecord_1 productBinding_1) :
    product = product_1 ∧ pathway = pathway_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Event.mk.inj_iff {product : String} {pathway : SFT.Chemistry.CatalyticPathway.Selected} {sourceRecord : SFT.Host.Canonical.Value} {productBinding : SFT.Chemistry.ReactionMechanism.BoundMechanism.finalState (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison pathway)))) = product} {product_1 : String} {pathway_1 : SFT.Chemistry.CatalyticPathway.Selected} {sourceRecord_1 : SFT.Host.Canonical.Value} {productBinding_1 : SFT.Chemistry.ReactionMechanism.BoundMechanism.finalState (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison pathway_1)))) = product_1} :
    Event.mk product pathway sourceRecord productBinding = Event.mk product_1 pathway_1 sourceRecord_1 productBinding_1 ↔ product = product_1 ∧ pathway = pathway_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact Event.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Observation where
 first : Event
 rest : List Event
 reactants : List String
 catalyst : HeldLabel
 conditions : HeldLabel
 method : HeldLabel
 boundary : HeldLabel
 consumed : List HeldLabel
 consumedCount : PositiveCount
 completeConsumption : consumed.length=consumedCount.value
 completeProducts : List String
 completeCensus : ∀ label, label∈completeProducts ↔ label∈((first::rest).map Event.product)
 sharedInput : ∀ event∈first::rest,
  event.pathway.comparison.alternative.activation.mechanism.overall.trace.raw.reactants=reactants
 sharedCatalyst : ∀ event∈first::rest, event.pathway.comparison.cycle.raw.entering=catalyst
 sharedConditions : ∀ event∈first::rest, event.pathway.comparison.alternative.conditions=conditions

theorem Observation.mk.inj {first : Event} {rest : List Event} {reactants : List String} {catalyst conditions method boundary : HeldLabel} {consumed : List HeldLabel} {consumedCount : PositiveCount} {completeConsumption : List.length consumed = SFT.Physics.CapabilityValues.PositiveCount.value consumedCount} {completeProducts : List String} {completeCensus : ∀ (label : String), label ∈ completeProducts ↔ label ∈ List.map Event.product (first :: rest)} {sharedInput : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))))))) = reactants} {sharedCatalyst : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.CatalystCycle.Raw.entering (SFT.Chemistry.CatalystCycle.Cycle.raw (SFT.Chemistry.CatalyticPathway.Comparison.cycle (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))) = catalyst} {sharedConditions : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.CatalyticPathway.Path.conditions (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event))) = conditions} {first_1 : Event} {rest_1 : List Event} {reactants_1 : List String} {catalyst_1 conditions_1 method_1 boundary_1 : HeldLabel} {consumed_1 : List HeldLabel} {consumedCount_1 : PositiveCount} {completeConsumption_1 : List.length consumed_1 = SFT.Physics.CapabilityValues.PositiveCount.value consumedCount_1} {completeProducts_1 : List String} {completeCensus_1 : ∀ (label : String), label ∈ completeProducts_1 ↔ label ∈ List.map Event.product (first_1 :: rest_1)} {sharedInput_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))))))) = reactants_1} {sharedCatalyst_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.CatalystCycle.Raw.entering (SFT.Chemistry.CatalystCycle.Cycle.raw (SFT.Chemistry.CatalyticPathway.Comparison.cycle (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))) = catalyst_1} {sharedConditions_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.CatalyticPathway.Path.conditions (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event))) = conditions_1} (h : Observation.mk first rest reactants catalyst conditions method boundary consumed consumedCount completeConsumption completeProducts completeCensus sharedInput sharedCatalyst sharedConditions = Observation.mk first_1 rest_1 reactants_1 catalyst_1 conditions_1 method_1 boundary_1 consumed_1 consumedCount_1 completeConsumption_1 completeProducts_1 completeCensus_1 sharedInput_1 sharedCatalyst_1 sharedConditions_1) :
    first = first_1 ∧ rest = rest_1 ∧ reactants = reactants_1 ∧ catalyst = catalyst_1 ∧ conditions = conditions_1 ∧ method = method_1 ∧ boundary = boundary_1 ∧ consumed = consumed_1 ∧ consumedCount = consumedCount_1 ∧ completeProducts = completeProducts_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Observation.mk.inj_iff {first : Event} {rest : List Event} {reactants : List String} {catalyst conditions method boundary : HeldLabel} {consumed : List HeldLabel} {consumedCount : PositiveCount} {completeConsumption : List.length consumed = SFT.Physics.CapabilityValues.PositiveCount.value consumedCount} {completeProducts : List String} {completeCensus : ∀ (label : String), label ∈ completeProducts ↔ label ∈ List.map Event.product (first :: rest)} {sharedInput : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))))))) = reactants} {sharedCatalyst : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.CatalystCycle.Raw.entering (SFT.Chemistry.CatalystCycle.Cycle.raw (SFT.Chemistry.CatalyticPathway.Comparison.cycle (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))) = catalyst} {sharedConditions : ∀ (event : Event), event ∈ first :: rest → SFT.Chemistry.CatalyticPathway.Path.conditions (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event))) = conditions} {first_1 : Event} {rest_1 : List Event} {reactants_1 : List String} {catalyst_1 conditions_1 method_1 boundary_1 : HeldLabel} {consumed_1 : List HeldLabel} {consumedCount_1 : PositiveCount} {completeConsumption_1 : List.length consumed_1 = SFT.Physics.CapabilityValues.PositiveCount.value consumedCount_1} {completeProducts_1 : List String} {completeCensus_1 : ∀ (label : String), label ∈ completeProducts_1 ↔ label ∈ List.map Event.product (first_1 :: rest_1)} {sharedInput_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionMechanism.BoundMechanism.overall (SFT.Chemistry.ReactionActivation.Path.mechanism (SFT.Chemistry.CatalyticPathway.Path.activation (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))))))) = reactants_1} {sharedCatalyst_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.CatalystCycle.Raw.entering (SFT.Chemistry.CatalystCycle.Cycle.raw (SFT.Chemistry.CatalyticPathway.Comparison.cycle (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event)))) = catalyst_1} {sharedConditions_1 : ∀ (event : Event), event ∈ first_1 :: rest_1 → SFT.Chemistry.CatalyticPathway.Path.conditions (SFT.Chemistry.CatalyticPathway.Comparison.alternative (SFT.Chemistry.CatalyticPathway.Selected.comparison (Event.pathway event))) = conditions_1} :
    Observation.mk first rest reactants catalyst conditions method boundary consumed consumedCount completeConsumption completeProducts completeCensus sharedInput sharedCatalyst sharedConditions = Observation.mk first_1 rest_1 reactants_1 catalyst_1 conditions_1 method_1 boundary_1 consumed_1 consumedCount_1 completeConsumption_1 completeProducts_1 completeCensus_1 sharedInput_1 sharedCatalyst_1 sharedConditions_1 ↔ first = first_1 ∧ rest = rest_1 ∧ reactants = reactants_1 ∧ catalyst = catalyst_1 ∧ conditions = conditions_1 ∧ method = method_1 ∧ boundary = boundary_1 ∧ consumed = consumed_1 ∧ consumedCount = consumedCount_1 ∧ completeProducts = completeProducts_1 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl


def trace (o : Observation) := (o.first::o.rest).map Event.product
def selected (o : Observation) := modeLabels (trace o)
def count (o : Observation) (product : String) := occurrences (trace o) product

theorem completeSelection (o : Observation) (product : String) :
 product∈selected o ↔ product∈o.completeProducts ∧ ∀ other, other∈o.completeProducts → count o other≤count o product := by
 constructor
 · intro h
   have m := (modeMembership _ _).mp h
   exact ⟨(o.completeCensus _).mpr m.1,fun other held => m.2 other ((o.completeCensus _).mp held)⟩
 · intro h
   apply (modeMembership _ _).mpr
   exact ⟨(o.completeCensus _).mp h.1,fun other held => h.2 other ((o.completeCensus _).mpr held)⟩

theorem selectedExists (o : Observation) : ∃ product, product∈selected o :=
 modeExists _ (fun h => by cases h)

theorem everyTieRetained (o : Observation) (product other : String)
 (chosen : product∈selected o) (held : other∈o.completeProducts)
 (tie : count o other=count o product) : other∈selected o :=
 modeRetainsEveryTie _ _ _ chosen ((o.completeCensus _).mp held) tie

theorem lowerProductExcluded (o : Observation) (product other : String)
 (otherHeld : other∈o.completeProducts) (lower : count o product<count o other) :
 ¬product∈selected o := by
 intro h
 exact Nat.not_lt_of_ge ((completeSelection o product).mp h |>.2 other otherHeld) lower

theorem strictWinnerUnique (o : Observation) (product : String)
 (held : product∈o.completeProducts)
 (strict : ∀ other, other∈o.completeProducts → other≠product → count o other<count o product) :
 product∈selected o ∧ ∀ other, other∈selected o → other=product := by
 constructor
 · apply (completeSelection _ _).mpr
   refine ⟨held,?_⟩
   intro other h
   by_cases same : other=product
   · rw [same]; exact Nat.le_refl _
   · exact Nat.le_of_lt (strict other h same)
 · intro other h
   have m := (completeSelection _ _).mp h
   by_cases same : other=product
   · exact same
   · exact False.elim (Nat.not_lt_of_ge (m.2 product held) (strict other m.1 same))

theorem noDuplicateChosenLabels (o : Observation) :
 SFT.Mathematics.DiscreteObjects.distinct (selected o)=true := modeDistinct _

theorem sharedConsumptionOrder (o : Observation) (a b : String) (less : count o a<count o b) :
 count o a*o.consumedCount.value<count o b*o.consumedCount.value :=
 Nat.mul_lt_mul_of_pos_right less o.consumedCount.positive

theorem tieAtSameConsumption (o : Observation) (a b : String) (same : count o a=count o b) :
 count o a*o.consumedCount.value=count o b*o.consumedCount.value :=
 congrArg (fun n => n*o.consumedCount.value) same

def sourceTrace (o : Observation) :=
 ((o.first::o.rest).map (fun e => (e.product,CatalyticPathway.sourceTrace e.pathway.comparison,e.sourceRecord)),
 o.reactants,o.catalyst,o.conditions,o.method,o.boundary,o.consumed,o.completeProducts)

theorem occurrenceAppend (left right : List String) (label : String) :
 occurrences (left++right) label=occurrences left label+occurrences right label := by
 induction left with
 | nil => exact (Nat.zero_add _).symm
 | cons head rest ih =>
   change occurrences (head::(rest++right)) label=occurrences (head::rest) label+occurrences right label
   rw [occurrencesCons,occurrencesCons,ih]
   by_cases same : head=label
   · rw [if_pos same,if_pos same]
     exact Nat.add_right_comm _ _ _
   · rw [if_neg same,if_neg same]

theorem absentOccurrence (word : List String) (label : String) (absent : label∉word) :
 occurrences word label=0 := by
 induction word with
 | nil => rfl
 | cons head rest ih =>
   have different : head≠label := fun same => absent (same ▸ List.Mem.head rest)
   rw [occurrencesCons,if_neg different,ih (fun h => absent (.tail _ h))]

theorem newProductPreservesPriorCounts (o : Observation) (freshEvents : List Event) (old : String)
 (fresh : old∉freshEvents.map Event.product) :
 occurrences (trace o++freshEvents.map Event.product) old=count o old := by
 rw [occurrenceAppend,absentOccurrence _ _ fresh,Nat.add_zero]
 rfl

theorem extendedSelectionExactly (o : Observation) (freshEvents : List Event) (product : String) :
 product∈modeLabels (trace o++freshEvents.map Event.product) ↔
 product∈trace o++freshEvents.map Event.product ∧
 ∀ other, other∈trace o++freshEvents.map Event.product →
 occurrences (trace o++freshEvents.map Event.product) other≤occurrences (trace o++freshEvents.map Event.product) product :=
 modeMembership _ _

theorem oldEventsRetained (o : Observation) (freshEvents : List Event) (event : Event)
 (held : event∈o.first::o.rest) : event∈(o.first::o.rest)++freshEvents :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem extendedProductHistory (o : Observation) (freshEvents : List Event) :
 ((o.first::o.rest)++freshEvents).map Event.product=trace o++freshEvents.map Event.product :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem extendedTieRetained (o : Observation) (freshEvents : List Event) (a b : String)
 (chosen : a∈modeLabels (trace o++freshEvents.map Event.product))
 (held : b∈trace o++freshEvents.map Event.product)
 (tie : occurrences (trace o++freshEvents.map Event.product) b=occurrences (trace o++freshEvents.map Event.product) a) :
 b∈modeLabels (trace o++freshEvents.map Event.product) := modeRetainsEveryTie _ _ _ chosen held tie
set_option genInjectivity false in
structure Extension where
 prior : Observation
 following : Observation
 fresh : List Event
 completeEvents : following.first::following.rest=(prior.first::prior.rest)++fresh
 sameReactants : following.reactants=prior.reactants
 sameCatalyst : following.catalyst=prior.catalyst
 sameConditions : following.conditions=prior.conditions
 sameMethod : following.method=prior.method
 sameBoundary : following.boundary=prior.boundary
 sameConsumption : following.consumed=prior.consumed

theorem Extension.mk.inj {prior following : Observation} {fresh : List Event} {completeEvents : Observation.first following :: Observation.rest following = Observation.first prior :: Observation.rest prior ++ fresh} {sameReactants : Observation.reactants following = Observation.reactants prior} {sameCatalyst : Observation.catalyst following = Observation.catalyst prior} {sameConditions : Observation.conditions following = Observation.conditions prior} {sameMethod : Observation.method following = Observation.method prior} {sameBoundary : Observation.boundary following = Observation.boundary prior} {sameConsumption : Observation.consumed following = Observation.consumed prior} {prior_1 following_1 : Observation} {fresh_1 : List Event} {completeEvents_1 : Observation.first following_1 :: Observation.rest following_1 = Observation.first prior_1 :: Observation.rest prior_1 ++ fresh_1} {sameReactants_1 : Observation.reactants following_1 = Observation.reactants prior_1} {sameCatalyst_1 : Observation.catalyst following_1 = Observation.catalyst prior_1} {sameConditions_1 : Observation.conditions following_1 = Observation.conditions prior_1} {sameMethod_1 : Observation.method following_1 = Observation.method prior_1} {sameBoundary_1 : Observation.boundary following_1 = Observation.boundary prior_1} {sameConsumption_1 : Observation.consumed following_1 = Observation.consumed prior_1} (h : Extension.mk prior following fresh completeEvents sameReactants sameCatalyst sameConditions sameMethod sameBoundary sameConsumption = Extension.mk prior_1 following_1 fresh_1 completeEvents_1 sameReactants_1 sameCatalyst_1 sameConditions_1 sameMethod_1 sameBoundary_1 sameConsumption_1) :
    prior = prior_1 ∧ following = following_1 ∧ fresh = fresh_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Extension.mk.inj_iff {prior following : Observation} {fresh : List Event} {completeEvents : Observation.first following :: Observation.rest following = Observation.first prior :: Observation.rest prior ++ fresh} {sameReactants : Observation.reactants following = Observation.reactants prior} {sameCatalyst : Observation.catalyst following = Observation.catalyst prior} {sameConditions : Observation.conditions following = Observation.conditions prior} {sameMethod : Observation.method following = Observation.method prior} {sameBoundary : Observation.boundary following = Observation.boundary prior} {sameConsumption : Observation.consumed following = Observation.consumed prior} {prior_1 following_1 : Observation} {fresh_1 : List Event} {completeEvents_1 : Observation.first following_1 :: Observation.rest following_1 = Observation.first prior_1 :: Observation.rest prior_1 ++ fresh_1} {sameReactants_1 : Observation.reactants following_1 = Observation.reactants prior_1} {sameCatalyst_1 : Observation.catalyst following_1 = Observation.catalyst prior_1} {sameConditions_1 : Observation.conditions following_1 = Observation.conditions prior_1} {sameMethod_1 : Observation.method following_1 = Observation.method prior_1} {sameBoundary_1 : Observation.boundary following_1 = Observation.boundary prior_1} {sameConsumption_1 : Observation.consumed following_1 = Observation.consumed prior_1} :
    Extension.mk prior following fresh completeEvents sameReactants sameCatalyst sameConditions sameMethod sameBoundary sameConsumption = Extension.mk prior_1 following_1 fresh_1 completeEvents_1 sameReactants_1 sameCatalyst_1 sameConditions_1 sameMethod_1 sameBoundary_1 sameConsumption_1 ↔ prior = prior_1 ∧ following = following_1 ∧ fresh = fresh_1 := by
  constructor
  · exact Extension.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


theorem actualExtendedTrace (e : Extension) : trace e.following=trace e.prior++e.fresh.map Event.product := by
 unfold trace
 rw [e.completeEvents,SFT.Mathematics.ExactTraceArithmetic.mapAppend]

theorem actualPriorCountPreserved (e : Extension) (old : String)
 (fresh : old∉e.fresh.map Event.product) : count e.following old=count e.prior old := by
 unfold count
 rw [actualExtendedTrace]
 exact newProductPreservesPriorCounts _ _ _ fresh

theorem actualUpdatedClass (e : Extension) :
 selected e.following=modeLabels (trace e.prior++e.fresh.map Event.product) := by
 unfold selected
 rw [actualExtendedTrace]

theorem actualConsumptionRetained (e : Extension) : e.following.consumedCount.value=e.prior.consumedCount.value := by
 rw [← e.following.completeConsumption,← e.prior.completeConsumption,e.sameConsumption]
end SFT.Chemistry.CatalyticSelectivity
