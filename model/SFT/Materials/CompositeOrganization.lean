import SFT.Materials.MaterialInterface
import SFT.Materials.MaterialCarrier
namespace SFT.Materials.CompositeOrganization
open SFT.Physics.MechanicalConservation
open SFT.Foundation.Count.TraceDerivation

-- MATERIALS_OBLIGATIONS[62]: retain constituent carriers and the declared
-- interface architecture. The original statement supplies no mixture fit.
set_option genInjectivity false in
structure Constituent (Composition : Type) where
 identity : String
 material : MaterialCarrier.Record Composition

theorem Constituent.mk.inj {Composition : Type} {identity : String} {material : SFT.Materials.MaterialCarrier.Record Composition} {identity_1 : String} {material_1 : SFT.Materials.MaterialCarrier.Record Composition} (h : Constituent.mk identity material = Constituent.mk identity_1 material_1) :
    identity = identity_1 ∧ material = material_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Constituent.mk.inj_iff {Composition : Type} {identity : String} {material : SFT.Materials.MaterialCarrier.Record Composition} {identity_1 : String} {material_1 : SFT.Materials.MaterialCarrier.Record Composition} :
    Constituent.mk identity material = Constituent.mk identity_1 material_1 ↔ identity = identity_1 ∧ material = material_1 := by
  constructor
  · exact Constituent.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Interface (Composition Content Traction : Type) where
 left : Constituent Composition
 right : Constituent Composition
 distinct : left.identity ≠ right.identity
 payload : MaterialInterface.Payload Content Traction
 contentBound : ∀ t ∈ payload.content,
  MaterialInterface.onBoundary (left.identity,right.identity) t
 tractionBound : ∀ t ∈ payload.traction,
  MaterialInterface.onBoundary (left.identity,right.identity) t
 barrier : SFT.Host.Canonical.Value

theorem Interface.mk.inj {Composition Content Traction : Type} {left right : Constituent Composition} {distinct : Constituent.identity left ≠ Constituent.identity right} {payload : SFT.Materials.MaterialInterface.Payload Content Traction} {contentBound : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Content), t ∈ SFT.Materials.MaterialInterface.Payload.content payload → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left, Constituent.identity right) t} {tractionBound : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Traction), t ∈ SFT.Materials.MaterialInterface.Payload.traction payload → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left, Constituent.identity right) t} {barrier : SFT.Host.Canonical.Value} {left_1 right_1 : Constituent Composition} {distinct_1 : Constituent.identity left_1 ≠ Constituent.identity right_1} {payload_1 : SFT.Materials.MaterialInterface.Payload Content Traction} {contentBound_1 : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Content), t ∈ SFT.Materials.MaterialInterface.Payload.content payload_1 → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left_1, Constituent.identity right_1) t} {tractionBound_1 : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Traction), t ∈ SFT.Materials.MaterialInterface.Payload.traction payload_1 → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left_1, Constituent.identity right_1) t} {barrier_1 : SFT.Host.Canonical.Value} (h : Interface.mk left right distinct payload contentBound tractionBound barrier = Interface.mk left_1 right_1 distinct_1 payload_1 contentBound_1 tractionBound_1 barrier_1) :
    left = left_1 ∧ right = right_1 ∧ payload = payload_1 ∧ barrier = barrier_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Interface.mk.inj_iff {Composition Content Traction : Type} {left right : Constituent Composition} {distinct : Constituent.identity left ≠ Constituent.identity right} {payload : SFT.Materials.MaterialInterface.Payload Content Traction} {contentBound : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Content), t ∈ SFT.Materials.MaterialInterface.Payload.content payload → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left, Constituent.identity right) t} {tractionBound : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Traction), t ∈ SFT.Materials.MaterialInterface.Payload.traction payload → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left, Constituent.identity right) t} {barrier : SFT.Host.Canonical.Value} {left_1 right_1 : Constituent Composition} {distinct_1 : Constituent.identity left_1 ≠ Constituent.identity right_1} {payload_1 : SFT.Materials.MaterialInterface.Payload Content Traction} {contentBound_1 : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Content), t ∈ SFT.Materials.MaterialInterface.Payload.content payload_1 → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left_1, Constituent.identity right_1) t} {tractionBound_1 : ∀ (t : SFT.Physics.MechanicalConservation.Transfer String Traction), t ∈ SFT.Materials.MaterialInterface.Payload.traction payload_1 → SFT.Materials.MaterialInterface.onBoundary (Constituent.identity left_1, Constituent.identity right_1) t} {barrier_1 : SFT.Host.Canonical.Value} :
    Interface.mk left right distinct payload contentBound tractionBound barrier = Interface.mk left_1 right_1 distinct_1 payload_1 contentBound_1 tractionBound_1 barrier_1 ↔ left = left_1 ∧ right = right_1 ∧ payload = payload_1 ∧ barrier = barrier_1 := by
  constructor
  · exact Interface.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Record (Composition Content Traction : Type) where
 first : Constituent Composition
 second : Constituent Composition
 distinct : first.identity ≠ second.identity
 rest : List (Constituent Composition)
 interfaces : List (Interface Composition Content Traction)
 endpoints : ∀ i ∈ interfaces, i.left ∈ first::second::rest ∧ i.right ∈ first::second::rest
 architecture : SFT.Host.Canonical.Value
 scale : SFT.Host.Canonical.Value
 provenance : SFT.Host.Canonical.Value

theorem Record.mk.inj {Composition Content Traction : Type} {first second : Constituent Composition} {distinct : Constituent.identity first ≠ Constituent.identity second} {rest : List (Constituent Composition)} {interfaces : List (Interface Composition Content Traction)} {endpoints : ∀ (i : Interface Composition Content Traction), i ∈ interfaces → Interface.left i ∈ first :: second :: rest ∧ Interface.right i ∈ first :: second :: rest} {architecture scale provenance : SFT.Host.Canonical.Value} {first_1 second_1 : Constituent Composition} {distinct_1 : Constituent.identity first_1 ≠ Constituent.identity second_1} {rest_1 : List (Constituent Composition)} {interfaces_1 : List (Interface Composition Content Traction)} {endpoints_1 : ∀ (i : Interface Composition Content Traction), i ∈ interfaces_1 → Interface.left i ∈ first_1 :: second_1 :: rest_1 ∧ Interface.right i ∈ first_1 :: second_1 :: rest_1} {architecture_1 scale_1 provenance_1 : SFT.Host.Canonical.Value} (h : Record.mk first second distinct rest interfaces endpoints architecture scale provenance = Record.mk first_1 second_1 distinct_1 rest_1 interfaces_1 endpoints_1 architecture_1 scale_1 provenance_1) :
    first = first_1 ∧ second = second_1 ∧ rest = rest_1 ∧ interfaces = interfaces_1 ∧ architecture = architecture_1 ∧ scale = scale_1 ∧ provenance = provenance_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Composition Content Traction : Type} {first second : Constituent Composition} {distinct : Constituent.identity first ≠ Constituent.identity second} {rest : List (Constituent Composition)} {interfaces : List (Interface Composition Content Traction)} {endpoints : ∀ (i : Interface Composition Content Traction), i ∈ interfaces → Interface.left i ∈ first :: second :: rest ∧ Interface.right i ∈ first :: second :: rest} {architecture scale provenance : SFT.Host.Canonical.Value} {first_1 second_1 : Constituent Composition} {distinct_1 : Constituent.identity first_1 ≠ Constituent.identity second_1} {rest_1 : List (Constituent Composition)} {interfaces_1 : List (Interface Composition Content Traction)} {endpoints_1 : ∀ (i : Interface Composition Content Traction), i ∈ interfaces_1 → Interface.left i ∈ first_1 :: second_1 :: rest_1 ∧ Interface.right i ∈ first_1 :: second_1 :: rest_1} {architecture_1 scale_1 provenance_1 : SFT.Host.Canonical.Value} :
    Record.mk first second distinct rest interfaces endpoints architecture scale provenance = Record.mk first_1 second_1 distinct_1 rest_1 interfaces_1 endpoints_1 architecture_1 scale_1 provenance_1 ↔ first = first_1 ∧ second = second_1 ∧ rest = rest_1 ∧ interfaces = interfaces_1 ∧ architecture = architecture_1 ∧ scale = scale_1 ∧ provenance = provenance_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


variable {Composition Content Traction : Type}

def constituents (r : Record Composition Content Traction) := r.first::r.second::r.rest

def content (r : Record Composition Content Traction) := r.interfaces.flatMap (fun i => i.payload.content)
def traction (r : Record Composition Content Traction) := r.interfaces.flatMap (fun i => i.payload.traction)

theorem distinguishableConstituents (r : Record Composition Content Traction) : r.first ≠ r.second :=
 fun h => r.distinct (congrArg Constituent.identity h)

theorem allContentConserved (r : Record Composition Content Traction) :
 outgoingSupport (content r) = incomingSupport (content r) := completeConservation _

theorem allTractionConserved (r : Record Composition Content Traction) :
 outgoingSupport (traction r) = incomingSupport (traction r) := completeConservation _

theorem eachContentFromInterface (r : Record Composition Content Traction) (t : Transfer String Content)
 (held : t ∈ content r) : ∃ i ∈ r.interfaces, t ∈ i.payload.content :=
 SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ held

theorem eachTractionFromInterface (r : Record Composition Content Traction) (t : Transfer String Traction)
 (held : t ∈ traction r) : ∃ i ∈ r.interfaces, t ∈ i.payload.traction :=
 SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ held

theorem contentUsesDeclaredInterface (r : Record Composition Content Traction) (t : Transfer String Content)
 (held : t ∈ content r) : ∃ i ∈ r.interfaces,
 MaterialInterface.onBoundary (i.left.identity,i.right.identity) t := by
 obtain ⟨i,hi,ht⟩ := eachContentFromInterface r t held
 exact ⟨i,hi,i.contentBound t ht⟩

theorem tractionUsesDeclaredInterface (r : Record Composition Content Traction) (t : Transfer String Traction)
 (held : t ∈ traction r) : ∃ i ∈ r.interfaces,
 MaterialInterface.onBoundary (i.left.identity,i.right.identity) t := by
 obtain ⟨i,hi,ht⟩ := eachTractionFromInterface r t held
 exact ⟨i,hi,i.tractionBound t ht⟩

def appendInterface (r : Record Composition Content Traction) (i : Interface Composition Content Traction)
 (bound : i.left ∈ constituents r ∧ i.right ∈ constituents r) : Record Composition Content Traction :=
 { r with
  interfaces := r.interfaces++[i]
  endpoints := by
   intro j held
   cases memAppendCases j r.interfaces [i] held with
   | inl prior => exact r.endpoints j prior
   | inr added => cases added with
     | head => exact bound
     | tail _ impossible => cases impossible }

theorem successorConstituents (r : Record Composition Content Traction) (i : Interface Composition Content Traction)
 (bound : i.left ∈ constituents r ∧ i.right ∈ constituents r) :
 constituents (appendInterface r i bound) = constituents r := rfl

theorem successorContent (r : Record Composition Content Traction) (i : Interface Composition Content Traction)
 (bound : i.left ∈ constituents r ∧ i.right ∈ constituents r) :
 content (appendInterface r i bound) = content r++i.payload.content := by
 change (r.interfaces++[i]).flatMap (fun j => j.payload.content) = r.interfaces.flatMap (fun j => j.payload.content)++i.payload.content
 generalize r.interfaces = is
 induction is with
 | nil =>
   change i.payload.content++[] = i.payload.content
   generalize i.payload.content = xs
   induction xs with
   | nil => rfl
   | cons x xs ih => exact congrArg (List.cons x) ih
 | cons first rest ih =>
   change first.payload.content ++ ((rest++[i]).flatMap _) = (first.payload.content++rest.flatMap _)++i.payload.content
   rw [ih, SFT.Mathematics.ExactTraceArithmetic.appendAssociative]

def record (r : Record Composition Content Traction) := (r,content r,traction r)

theorem wholeInputRetained (r : Record Composition Content Traction) : (record r).1 = r := rfl

def records (rs : List (Record Composition Content Traction)) := rs.map record

theorem base (r : Record Composition Content Traction) : records [r] = [record r] := rfl

theorem successor (rs : List (Record Composition Content Traction)) (r : Record Composition Content Traction) :
 records (rs++[r]) = records rs++[record r] := SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _
end SFT.Materials.CompositeOrganization
