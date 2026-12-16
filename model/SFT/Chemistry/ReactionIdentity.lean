import SFT.Chemistry.RedoxTransfer
namespace SFT.Chemistry.ReactionIdentity
open SFT.Foundation.Count.TraceDerivation SFT.Physics.MatterConservedLabels
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Raw where
 reactants : List String
 products : List String
 conservedCarriers : List HeldLabel
 changedRelations : List HeldLabel

theorem Raw.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def admit (r : Raw) : Except String Raw :=
 if r.reactants.isEmpty || r.products.isEmpty || r.conservedCarriers.isEmpty || r.changedRelations.isEmpty ||
 !(r.reactants++r.products).all SourceText.nonblank ||
 !(r.conservedCarriers.all fun row => SFT.Host.Text.equal row.family "chemical-carrier") ||
 !(r.changedRelations.all fun row => SFT.Host.Text.equal row.family "chemical-relation-change") then
 .error "reaction trace requires endpoints, conserved carriers and changed relations"
 else .ok r
set_option genInjectivity false in
structure Trace where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Trace.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Trace.mk raw accepted = Trace.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Trace.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Trace.mk raw accepted = Trace.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Trace.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure Placement where
 carrier : HeldLabel
 reactant : String
 product : String

theorem Placement.mk.inj {x0 x1 x2 y0 y1 y2} (h : Placement.mk x0 x1 x2 = Placement.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Placement.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Placement.mk x0 x1 x2 = Placement.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Placement.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def flow (p : Placement) : Flow HeldLabel String := ⟨p.carrier,p.reactant,.output p.product⟩
def flows (rows : List Placement) := rows.map flow

set_option genInjectivity false in
structure RelationChange where
 label : HeldLabel
 before : String
 after : String
 changed : before ≠ after

theorem RelationChange.mk.inj {label : HeldLabel} {before after : String} {changed : before ≠ after} {label_1 : HeldLabel} {before_1 after_1 : String} {changed_1 : before_1 ≠ after_1} (h : RelationChange.mk label before after changed = RelationChange.mk label_1 before_1 after_1 changed_1) :
    label = label_1 ∧ before = before_1 ∧ after = after_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem RelationChange.mk.inj_iff {label : HeldLabel} {before after : String} {changed : before ≠ after} {label_1 : HeldLabel} {before_1 after_1 : String} {changed_1 : before_1 ≠ after_1} :
    RelationChange.mk label before after changed = RelationChange.mk label_1 before_1 after_1 changed_1 ↔ label = label_1 ∧ before = before_1 ∧ after = after_1 := by
  constructor
  · exact RelationChange.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


-- Source correspondence binds the complete occurrence and relation ledgers
-- to the original four fields; it does not strengthen the raw constructor.
set_option genInjectivity false in
structure Reaction where
 trace : Trace
 placements : List Placement
 allCarriers : placements.map Placement.carrier=trace.raw.conservedCarriers
 inputBound : ∀ row ∈ placements, row.reactant∈trace.raw.reactants
 outputBound : ∀ row ∈ placements, row.product∈trace.raw.products
 firstChange : RelationChange
 furtherChanges : List RelationChange
 allChanges : (firstChange::furtherChanges).map RelationChange.label=trace.raw.changedRelations

theorem Reaction.mk.inj {trace : Trace} {placements : List Placement} {allCarriers : List.map Placement.carrier placements = Raw.conservedCarriers (Trace.raw trace)} {inputBound : ∀ (row : Placement), row ∈ placements → Placement.reactant row ∈ Raw.reactants (Trace.raw trace)} {outputBound : ∀ (row : Placement), row ∈ placements → Placement.product row ∈ Raw.products (Trace.raw trace)} {firstChange : RelationChange} {furtherChanges : List RelationChange} {allChanges : List.map RelationChange.label (firstChange :: furtherChanges) = Raw.changedRelations (Trace.raw trace)} {trace_1 : Trace} {placements_1 : List Placement} {allCarriers_1 : List.map Placement.carrier placements_1 = Raw.conservedCarriers (Trace.raw trace_1)} {inputBound_1 : ∀ (row : Placement), row ∈ placements_1 → Placement.reactant row ∈ Raw.reactants (Trace.raw trace_1)} {outputBound_1 : ∀ (row : Placement), row ∈ placements_1 → Placement.product row ∈ Raw.products (Trace.raw trace_1)} {firstChange_1 : RelationChange} {furtherChanges_1 : List RelationChange} {allChanges_1 : List.map RelationChange.label (firstChange_1 :: furtherChanges_1) = Raw.changedRelations (Trace.raw trace_1)} (h : Reaction.mk trace placements allCarriers inputBound outputBound firstChange furtherChanges allChanges = Reaction.mk trace_1 placements_1 allCarriers_1 inputBound_1 outputBound_1 firstChange_1 furtherChanges_1 allChanges_1) :
    trace = trace_1 ∧ placements = placements_1 ∧ firstChange = firstChange_1 ∧ furtherChanges = furtherChanges_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Reaction.mk.inj_iff {trace : Trace} {placements : List Placement} {allCarriers : List.map Placement.carrier placements = Raw.conservedCarriers (Trace.raw trace)} {inputBound : ∀ (row : Placement), row ∈ placements → Placement.reactant row ∈ Raw.reactants (Trace.raw trace)} {outputBound : ∀ (row : Placement), row ∈ placements → Placement.product row ∈ Raw.products (Trace.raw trace)} {firstChange : RelationChange} {furtherChanges : List RelationChange} {allChanges : List.map RelationChange.label (firstChange :: furtherChanges) = Raw.changedRelations (Trace.raw trace)} {trace_1 : Trace} {placements_1 : List Placement} {allCarriers_1 : List.map Placement.carrier placements_1 = Raw.conservedCarriers (Trace.raw trace_1)} {inputBound_1 : ∀ (row : Placement), row ∈ placements_1 → Placement.reactant row ∈ Raw.reactants (Trace.raw trace_1)} {outputBound_1 : ∀ (row : Placement), row ∈ placements_1 → Placement.product row ∈ Raw.products (Trace.raw trace_1)} {firstChange_1 : RelationChange} {furtherChanges_1 : List RelationChange} {allChanges_1 : List.map RelationChange.label (firstChange_1 :: furtherChanges_1) = Raw.changedRelations (Trace.raw trace_1)} :
    Reaction.mk trace placements allCarriers inputBound outputBound firstChange furtherChanges allChanges = Reaction.mk trace_1 placements_1 allCarriers_1 inputBound_1 outputBound_1 firstChange_1 furtherChanges_1 allChanges_1 ↔ trace = trace_1 ∧ placements = placements_1 ∧ firstChange = firstChange_1 ∧ furtherChanges = furtherChanges_1 := by
  constructor
  · exact Reaction.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


theorem sourceCarrierSequence (r : Reaction) :
 (inputs (flows r.placements)).map Prod.fst=r.trace.raw.conservedCarriers := by
 have project : ∀ rows : List Placement, (inputs (flows rows)).map Prod.fst=rows.map Placement.carrier := by
  intro rows
  induction rows with
  | nil => rfl
  | cons p rest ih => exact congrArg (List.cons p.carrier) ih
 exact (project r.placements).trans r.allCarriers

theorem everyCarrierReachesOutput (r : Reaction) :
 (destinations (flows r.placements)).map Prod.fst=r.trace.raw.conservedCarriers :=
 (fullLabelSequenceRetained (flows r.placements)).symm.trans (sourceCarrierSequence r)

theorem noCarrierLoss (rows : List Placement) (test : HeldLabel → Bool) :
 inputCount test (flows rows)=outputCount test (flows rows) := by
 induction rows with
 | nil => rfl
 | cons p rest ih =>
   change (if test p.carrier then _+1 else _)=(if test p.carrier then _+1 else _)
   cases h : test p.carrier
   · exact ih
   · exact congrArg (fun n => n+1) ih

theorem someRelationActuallyChanges (r : Reaction) :
 ∃ c, c∈r.firstChange::r.furtherChanges ∧ c.before≠c.after := ⟨r.firstChange,.head _,r.firstChange.changed⟩

theorem noIdentityAtChangedRelation (r : Reaction)
 (identity : r.firstChange.before=r.firstChange.after) : False := r.firstChange.changed identity

theorem completeChangeLabels (r : Reaction) :
 (r.firstChange::r.furtherChanges).map RelationChange.label=r.trace.raw.changedRelations := r.allChanges

def appendRaw (before next : Raw) : Raw :=
 ⟨before.reactants++next.reactants,before.products++next.products,
 before.conservedCarriers++next.conservedCarriers,before.changedRelations++next.changedRelations⟩

theorem appendRetainsReactant (before next : Raw) (name : String) (held : name∈before.reactants) :
 name∈(appendRaw before next).reactants := memAppendLeft _ _ _ held

theorem appendRetainsProduct (before next : Raw) (name : String) (held : name∈before.products) :
 name∈(appendRaw before next).products := memAppendLeft _ _ _ held

theorem appendRetainsCarrier (before next : Raw) (label : HeldLabel) (held : label∈before.conservedCarriers) :
 label∈(appendRaw before next).conservedCarriers := memAppendLeft _ _ _ held

theorem appendOnlyRegisteredChanges (before next : Raw) :
 (appendRaw before next).changedRelations=before.changedRelations++next.changedRelations := rfl

theorem extendedPlacementLedger (before next : Reaction) :
 (before.placements++next.placements).map Placement.carrier=(appendRaw before.trace.raw next.trace.raw).conservedCarriers := by
 rw [SFT.Mathematics.ExactTraceArithmetic.mapAppend,before.allCarriers,next.allCarriers]; rfl

theorem extendedConservation (before next : Reaction) (test : HeldLabel → Bool) :
 inputCount test (flows (before.placements++next.placements))=outputCount test (flows (before.placements++next.placements)) := noCarrierLoss _ _
def extend (before next : Reaction)
 (accepted : admit (appendRaw before.trace.raw next.trace.raw)=.ok (appendRaw before.trace.raw next.trace.raw)) : Reaction where
 trace := ⟨appendRaw before.trace.raw next.trace.raw,accepted⟩
 placements := before.placements++next.placements
 allCarriers := extendedPlacementLedger before next
 inputBound := by
  intro row held
  cases memAppendCases row before.placements next.placements held with
  | inl prior => exact memAppendLeft _ _ _ (before.inputBound row prior)
  | inr fresh => exact memAppendRight _ _ _ (next.inputBound row fresh)
 outputBound := by
  intro row held
  cases memAppendCases row before.placements next.placements held with
  | inl prior => exact memAppendLeft _ _ _ (before.outputBound row prior)
  | inr fresh => exact memAppendRight _ _ _ (next.outputBound row fresh)
 firstChange := before.firstChange
 furtherChanges := before.furtherChanges++(next.firstChange::next.furtherChanges)
 allChanges := by
  change ((before.firstChange::before.furtherChanges)++(next.firstChange::next.furtherChanges)).map RelationChange.label = _
  rw [SFT.Mathematics.ExactTraceArithmetic.mapAppend,before.allChanges,next.allChanges]
  rfl

theorem extensionRetainsChangedRelation (before next : Reaction)
 (accepted : admit (appendRaw before.trace.raw next.trace.raw)=.ok (appendRaw before.trace.raw next.trace.raw)) :
 (extend before next accepted).firstChange=before.firstChange := rfl

def originalRaw : Raw := ⟨["reactant-a","reactant-b"],["product-c"],
 [⟨"chemical-carrier","atom-one",rfl,rfl⟩,⟨"chemical-carrier","atom-two",rfl,rfl⟩],
 [⟨"chemical-relation-change","bond-a-b-to-a-c",rfl,rfl⟩]⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl

def history (reactions : List Reaction) := reactions.map Reaction.trace

theorem base (reaction : Reaction) : history [reaction]=[reaction.trace] := rfl

theorem completeSourceHistory (reactions : List Reaction) (next : Reaction) :
 history (reactions++[next])=history reactions++[next.trace] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _
end SFT.Chemistry.ReactionIdentity
