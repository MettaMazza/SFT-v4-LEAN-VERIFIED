import SFT.Chemistry.UncertaintyRecord
import SFT.Physics.ReferenceRealization
namespace SFT.Chemistry.TraceabilityChain
open SFT.Physics.DimensionReferenceTransport

-- V3 measurement_identity_batch_2.py SPECS[4]. All data are retained
-- source records. No property value is computed from certificate typography.
set_option genInjectivity false in
structure Record (Alternative : Type) where
 materialIdentity : String
 sampleIdentity : String
 propertyIdentity : String
 value : SFT.Host.Canonical.Value
 uncertainty : UncertaintyRecord.Record Alternative
 reference : Reference

theorem Record.mk.inj {Alternative : Type} {materialIdentity sampleIdentity propertyIdentity : String} {value : SFT.Host.Canonical.Value} {uncertainty : SFT.Chemistry.UncertaintyRecord.Record Alternative} {reference : SFT.Physics.DimensionReferenceTransport.Reference} {materialIdentity_1 sampleIdentity_1 propertyIdentity_1 : String} {value_1 : SFT.Host.Canonical.Value} {uncertainty_1 : SFT.Chemistry.UncertaintyRecord.Record Alternative} {reference_1 : SFT.Physics.DimensionReferenceTransport.Reference} (h : Record.mk materialIdentity sampleIdentity propertyIdentity value uncertainty reference = Record.mk materialIdentity_1 sampleIdentity_1 propertyIdentity_1 value_1 uncertainty_1 reference_1) :
    materialIdentity = materialIdentity_1 ∧ sampleIdentity = sampleIdentity_1 ∧ propertyIdentity = propertyIdentity_1 ∧ value = value_1 ∧ uncertainty = uncertainty_1 ∧ reference = reference_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Alternative : Type} {materialIdentity sampleIdentity propertyIdentity : String} {value : SFT.Host.Canonical.Value} {uncertainty : SFT.Chemistry.UncertaintyRecord.Record Alternative} {reference : SFT.Physics.DimensionReferenceTransport.Reference} {materialIdentity_1 sampleIdentity_1 propertyIdentity_1 : String} {value_1 : SFT.Host.Canonical.Value} {uncertainty_1 : SFT.Chemistry.UncertaintyRecord.Record Alternative} {reference_1 : SFT.Physics.DimensionReferenceTransport.Reference} :
    Record.mk materialIdentity sampleIdentity propertyIdentity value uncertainty reference = Record.mk materialIdentity_1 sampleIdentity_1 propertyIdentity_1 value_1 uncertainty_1 reference_1 ↔ materialIdentity = materialIdentity_1 ∧ sampleIdentity = sampleIdentity_1 ∧ propertyIdentity = propertyIdentity_1 ∧ value = value_1 ∧ uncertainty = uncertainty_1 ∧ reference = reference_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


set_option genInjectivity false in
structure Certificate (Alternative : Type) where
 identity : String
 subject : Record Alternative
 predecessor : Option (Record Alternative)
 sourceRecord : SFT.Host.Canonical.Value

theorem Certificate.mk.inj {Alternative : Type} {identity : String} {subject : Record Alternative} {predecessor : Option (Record Alternative)} {sourceRecord : SFT.Host.Canonical.Value} {identity_1 : String} {subject_1 : Record Alternative} {predecessor_1 : Option (Record Alternative)} {sourceRecord_1 : SFT.Host.Canonical.Value} (h : Certificate.mk identity subject predecessor sourceRecord = Certificate.mk identity_1 subject_1 predecessor_1 sourceRecord_1) :
    identity = identity_1 ∧ subject = subject_1 ∧ predecessor = predecessor_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {Alternative : Type} {identity : String} {subject : Record Alternative} {predecessor : Option (Record Alternative)} {sourceRecord : SFT.Host.Canonical.Value} {identity_1 : String} {subject_1 : Record Alternative} {predecessor_1 : Option (Record Alternative)} {sourceRecord_1 : SFT.Host.Canonical.Value} :
    Certificate.mk identity subject predecessor sourceRecord = Certificate.mk identity_1 subject_1 predecessor_1 sourceRecord_1 ↔ identity = identity_1 ∧ subject = subject_1 ∧ predecessor = predecessor_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


variable {A : Type}
set_option genInjectivity false in
structure Anchor (Alternative : Type) where
 record : Record Alternative
 certificate : Certificate Alternative
 subjectBound : certificate.subject = record
 initial : certificate.predecessor = none
 reference : Reference
 realization : SFT.Physics.ReferenceRealization.Process record.reference reference

theorem Anchor.mk.inj {Alternative : Type} {record : Record Alternative} {certificate : Certificate Alternative} {subjectBound : Certificate.subject certificate = record} {initial : Certificate.predecessor certificate = Option.none} {reference : SFT.Physics.DimensionReferenceTransport.Reference} {realization : SFT.Physics.ReferenceRealization.Process (Record.reference record) reference} {record_1 : Record Alternative} {certificate_1 : Certificate Alternative} {subjectBound_1 : Certificate.subject certificate_1 = record_1} {initial_1 : Certificate.predecessor certificate_1 = Option.none} {reference_1 : SFT.Physics.DimensionReferenceTransport.Reference} {realization_1 : SFT.Physics.ReferenceRealization.Process (Record.reference record_1) reference_1} (h : Anchor.mk record certificate subjectBound initial reference realization = Anchor.mk record_1 certificate_1 subjectBound_1 initial_1 reference_1 realization_1) :
    record = record_1 ∧ certificate = certificate_1 ∧ reference = reference_1 ∧ realization ≍ realization_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl⟩

theorem Anchor.mk.inj_iff {Alternative : Type} {record : Record Alternative} {certificate : Certificate Alternative} {subjectBound : Certificate.subject certificate = record} {initial : Certificate.predecessor certificate = Option.none} {reference : SFT.Physics.DimensionReferenceTransport.Reference} {realization : SFT.Physics.ReferenceRealization.Process (Record.reference record) reference} {record_1 : Record Alternative} {certificate_1 : Certificate Alternative} {subjectBound_1 : Certificate.subject certificate_1 = record_1} {initial_1 : Certificate.predecessor certificate_1 = Option.none} {reference_1 : SFT.Physics.DimensionReferenceTransport.Reference} {realization_1 : SFT.Physics.ReferenceRealization.Process (Record.reference record_1) reference_1} :
    Anchor.mk record certificate subjectBound initial reference realization = Anchor.mk record_1 certificate_1 subjectBound_1 initial_1 reference_1 realization_1 ↔ record = record_1 ∧ certificate = certificate_1 ∧ reference = reference_1 ∧ realization ≍ realization_1 := by
  constructor
  · exact Anchor.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Link (registry : List (Certificate A)) (prior next : Record A) where
 certificate : Certificate A
 registered : certificate ∈ registry
 subjectBound : certificate.subject = next
 predecessorBound : certificate.predecessor = some prior
 sameProperty : next.propertyIdentity = prior.propertyIdentity

theorem Link.mk.inj {A : Type} {registry : List (Certificate A)} {prior next : Record A} {certificate : Certificate A} {registered : certificate ∈ registry} {subjectBound : Certificate.subject certificate = next} {predecessorBound : Certificate.predecessor certificate = Option.some prior} {sameProperty : Record.propertyIdentity next = Record.propertyIdentity prior} {certificate_1 : Certificate A} {registered_1 : certificate_1 ∈ registry} {subjectBound_1 : Certificate.subject certificate_1 = next} {predecessorBound_1 : Certificate.predecessor certificate_1 = Option.some prior} {sameProperty_1 : Record.propertyIdentity next = Record.propertyIdentity prior} (h : Link.mk certificate registered subjectBound predecessorBound sameProperty = Link.mk certificate_1 registered_1 subjectBound_1 predecessorBound_1 sameProperty_1) :
    certificate = certificate_1 := by
  cases h
  exact rfl

theorem Link.mk.inj_iff {A : Type} {registry : List (Certificate A)} {prior next : Record A} {certificate : Certificate A} {registered : certificate ∈ registry} {subjectBound : Certificate.subject certificate = next} {predecessorBound : Certificate.predecessor certificate = Option.some prior} {sameProperty : Record.propertyIdentity next = Record.propertyIdentity prior} {certificate_1 : Certificate A} {registered_1 : certificate_1 ∈ registry} {subjectBound_1 : Certificate.subject certificate_1 = next} {predecessorBound_1 : Certificate.predecessor certificate_1 = Option.some prior} {sameProperty_1 : Record.propertyIdentity next = Record.propertyIdentity prior} :
    Link.mk certificate registered subjectBound predecessorBound sameProperty = Link.mk certificate_1 registered_1 subjectBound_1 predecessorBound_1 sameProperty_1 ↔ certificate = certificate_1 := by
  constructor
  · exact Link.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
inductive Chain (anchor : Anchor A) (registry : List (Certificate A)) : Record A → Type where
 | base : Chain anchor registry anchor.record
 | next {prior next : Record A} (history : Chain anchor registry prior)
   (link : Link registry prior next) : Chain anchor registry next

theorem Chain.next.inj {A : Type} {anchor : Anchor A} {registry : List (Certificate A)} {prior next : Record A} {history : Chain anchor registry prior} {link : Link registry prior next} {prior_1 : Record A} {history_1 : Chain anchor registry prior_1} {link_1 : Link registry prior_1 next} (h : Chain.next history link = Chain.next history_1 link_1) :
    prior = prior_1 ∧ history ≍ history_1 ∧ link ≍ link_1 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl⟩

theorem Chain.next.inj_iff {A : Type} {anchor : Anchor A} {registry : List (Certificate A)} {prior next : Record A} {history : Chain anchor registry prior} {link : Link registry prior next} {prior_1 : Record A} {history_1 : Chain anchor registry prior_1} {link_1 : Link registry prior_1 next} :
    Chain.next history link = Chain.next history_1 link_1 ↔ prior = prior_1 ∧ history ≍ history_1 ∧ link ≍ link_1 := by
  constructor
  · exact Chain.next.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def certificates {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A} :
 Chain anchor registry last → List (Certificate A)
 | .base => [anchor.certificate]
 | .next history link => certificates history ++ [link.certificate]

def records {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A} :
 Chain anchor registry last → List (Record A)
 | .base => [anchor.record]
 | .next history _ => records history ++ [last]

def length {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A} :
 Chain anchor registry last → Nat
 | .base => 1
 | .next history _ => length history + 1

theorem completeCertificateBinding {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) : (certificates history).map Certificate.subject = records history := by
 induction history with
 | base => exact congrArg (fun x => [x]) anchor.subjectBound
 | next history link ih =>
   change (certificates history ++ [link.certificate]).map _ = records history ++ [_]
   rw [SFT.Physics.ReferenceRealization.mapAppendOne,ih,link.subjectBound]

theorem chainPositive {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) : 0 < length history := by
 cases history with
 | base => exact Nat.zero_lt_succ _
 | next history link => exact Nat.zero_lt_succ _

theorem completeLength {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) : (records history).length = length history := by
 induction history with
 | base => rfl
 | next history link ih =>
   change (records history ++ [_]).length = length history + 1
   rw [SFT.Physics.ReferenceRealization.lengthAppendOne,ih]

theorem propertyPreserved {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) : last.propertyIdentity = anchor.record.propertyIdentity := by
 induction history with
 | base => rfl
 | next history link ih => exact link.sameProperty.trans ih

theorem predecessorExact {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) : link.certificate.predecessor = some prior := link.predecessorBound

theorem uncertaintyBound {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) : link.certificate.subject.uncertainty = next.uncertainty :=
 congrArg Record.uncertainty link.subjectBound

theorem materialBound {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) : link.certificate.subject.materialIdentity = next.materialIdentity ∧
 link.certificate.subject.sampleIdentity = next.sampleIdentity :=
 ⟨congrArg Record.materialIdentity link.subjectBound,congrArg Record.sampleIdentity link.subjectBound⟩

theorem valueBound {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) : link.certificate.subject.value = next.value :=
 congrArg Record.value link.subjectBound

theorem unregisteredLinkRejected {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) (absent : ¬link.certificate ∈ registry) : False := absent link.registered

theorem substitutionRejected {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next)
 (changed : link.certificate.subject.materialIdentity ≠ next.materialIdentity) : False :=
 changed (materialBound link).1

theorem brokenPredecessorRejected {registry : List (Certificate A)} {prior next : Record A}
 (link : Link registry prior next) (changed : link.certificate.predecessor ≠ some prior) : False :=
 changed link.predecessorBound

theorem allPriorRecordsRetained {anchor : Anchor A} {registry : List (Certificate A)} {prior next : Record A}
 (history : Chain anchor registry prior) (link : Link registry prior next) (row : Record A)
 (held : row ∈ records history) : row ∈ records (.next history link) :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft row (records history) [next] held

theorem allPriorCertificatesRetained {anchor : Anchor A} {registry : List (Certificate A)} {prior next : Record A}
 (history : Chain anchor registry prior) (link : Link registry prior next) (row : Certificate A)
 (held : row ∈ certificates history) : row ∈ certificates (.next history link) :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft row (certificates history) [link.certificate] held

theorem referenceRecordRetained {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) : anchor.record ∈ records history := by
 induction history with
 | base => exact List.Mem.head _
 | next history link ih => exact allPriorRecordsRetained history link anchor.record ih

theorem everyCertificateRegistered {anchor : Anchor A} {registry : List (Certificate A)} {last : Record A}
 (history : Chain anchor registry last) (row : Certificate A) (held : row ∈ certificates history) :
 row = anchor.certificate ∨ row ∈ registry := by
 induction history with
 | base =>
   cases held with
   | head => exact .inl rfl
   | tail _ impossible => cases impossible
 | next history link ih =>
   cases SFT.Foundation.Count.TraceDerivation.memAppendCases row (certificates history) [link.certificate] held with
   | inl old => exact ih old
   | inr new =>
     cases new with
     | head => exact .inr link.registered
     | tail _ impossible => cases impossible

theorem admittedReferenceTrace (anchor : Anchor A) :
 SFT.Physics.ReferenceRealization.trace anchor.realization ≠ [] :=
 SFT.Physics.ReferenceRealization.noNameOnlyRealization anchor.realization

theorem referenceRealizationRecords (anchor : Anchor A) :
 (SFT.Physics.ReferenceRealization.trace anchor.realization).map (fun r => (r.sourceIdentity,r.record)) =
 SFT.Physics.ReferenceRealization.records anchor.realization :=
 SFT.Physics.ReferenceRealization.allRecordsRetained anchor.realization
end SFT.Chemistry.TraceabilityChain
