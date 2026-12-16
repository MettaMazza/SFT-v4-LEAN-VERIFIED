import SFT.Chemistry.BondClosure
import SFT.Physics.MechanicalLocation
namespace SFT.Chemistry.BondLengthStrength
open SFT.Physics SFT.Host.Canonical SFT.Foundation.ExactOperations

set_option genInjectivity false in
structure Distance (bond : BondClosure.Record) where
 displacement : MechanicalLocation.Displacement String
 leftBinding : displacement.first.referenceIdentity=bond.support.raw.left
 rightBinding : displacement.second.referenceIdentity=bond.support.raw.right
 method : Value
 state : Value
 uncertainty : Value
 source : Value
 observedValue : Value

theorem Distance.mk.inj {bond : SFT.Chemistry.BondClosure.Record} {displacement : SFT.Physics.MechanicalLocation.Displacement String} {leftBinding : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first displacement) = SFT.Chemistry.BondClosure.Raw.left (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {rightBinding : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second displacement) = SFT.Chemistry.BondClosure.Raw.right (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {method state uncertainty source observedValue : SFT.Host.Canonical.Value} {displacement_1 : SFT.Physics.MechanicalLocation.Displacement String} {leftBinding_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first displacement_1) = SFT.Chemistry.BondClosure.Raw.left (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {rightBinding_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second displacement_1) = SFT.Chemistry.BondClosure.Raw.right (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {method_1 state_1 uncertainty_1 source_1 observedValue_1 : SFT.Host.Canonical.Value} (h : Distance.mk displacement leftBinding rightBinding method state uncertainty source observedValue = Distance.mk displacement_1 leftBinding_1 rightBinding_1 method_1 state_1 uncertainty_1 source_1 observedValue_1) :
    displacement = displacement_1 ∧ method = method_1 ∧ state = state_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ observedValue = observedValue_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Distance.mk.inj_iff {bond : SFT.Chemistry.BondClosure.Record} {displacement : SFT.Physics.MechanicalLocation.Displacement String} {leftBinding : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first displacement) = SFT.Chemistry.BondClosure.Raw.left (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {rightBinding : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second displacement) = SFT.Chemistry.BondClosure.Raw.right (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {method state uncertainty source observedValue : SFT.Host.Canonical.Value} {displacement_1 : SFT.Physics.MechanicalLocation.Displacement String} {leftBinding_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first displacement_1) = SFT.Chemistry.BondClosure.Raw.left (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {rightBinding_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second displacement_1) = SFT.Chemistry.BondClosure.Raw.right (SFT.Chemistry.BondClosure.Support.raw (SFT.Chemistry.BondClosure.Record.support bond))} {method_1 state_1 uncertainty_1 source_1 observedValue_1 : SFT.Host.Canonical.Value} :
    Distance.mk displacement leftBinding rightBinding method state uncertainty source observedValue = Distance.mk displacement_1 leftBinding_1 rightBinding_1 method_1 state_1 uncertainty_1 source_1 observedValue_1 ↔ displacement = displacement_1 ∧ method = method_1 ∧ state = state_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ observedValue = observedValue_1 := by
  constructor
  · exact Distance.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


set_option genInjectivity false in
structure Dissociation (bond : BondClosure.Record) where
 transfer : PositiveFraction
 phase : Value
 state : Value
 cleavagePath : Value
 method : Value
 uncertainty : Value
 source : Value
 observedValue : Value
 transferRecords : List Value
 completeTransfers : transferRecords=bond.transfers

theorem Dissociation.mk.inj {bond : SFT.Chemistry.BondClosure.Record} {transfer : SFT.Foundation.ExactOperations.PositiveFraction} {phase state cleavagePath method uncertainty source observedValue : SFT.Host.Canonical.Value} {transferRecords : List SFT.Host.Canonical.Value} {completeTransfers : transferRecords = SFT.Chemistry.BondClosure.Record.transfers bond} {transfer_1 : SFT.Foundation.ExactOperations.PositiveFraction} {phase_1 state_1 cleavagePath_1 method_1 uncertainty_1 source_1 observedValue_1 : SFT.Host.Canonical.Value} {transferRecords_1 : List SFT.Host.Canonical.Value} {completeTransfers_1 : transferRecords_1 = SFT.Chemistry.BondClosure.Record.transfers bond} (h : Dissociation.mk transfer phase state cleavagePath method uncertainty source observedValue transferRecords completeTransfers = Dissociation.mk transfer_1 phase_1 state_1 cleavagePath_1 method_1 uncertainty_1 source_1 observedValue_1 transferRecords_1 completeTransfers_1) :
    transfer = transfer_1 ∧ phase = phase_1 ∧ state = state_1 ∧ cleavagePath = cleavagePath_1 ∧ method = method_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ observedValue = observedValue_1 ∧ transferRecords = transferRecords_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Dissociation.mk.inj_iff {bond : SFT.Chemistry.BondClosure.Record} {transfer : SFT.Foundation.ExactOperations.PositiveFraction} {phase state cleavagePath method uncertainty source observedValue : SFT.Host.Canonical.Value} {transferRecords : List SFT.Host.Canonical.Value} {completeTransfers : transferRecords = SFT.Chemistry.BondClosure.Record.transfers bond} {transfer_1 : SFT.Foundation.ExactOperations.PositiveFraction} {phase_1 state_1 cleavagePath_1 method_1 uncertainty_1 source_1 observedValue_1 : SFT.Host.Canonical.Value} {transferRecords_1 : List SFT.Host.Canonical.Value} {completeTransfers_1 : transferRecords_1 = SFT.Chemistry.BondClosure.Record.transfers bond} :
    Dissociation.mk transfer phase state cleavagePath method uncertainty source observedValue transferRecords completeTransfers = Dissociation.mk transfer_1 phase_1 state_1 cleavagePath_1 method_1 uncertainty_1 source_1 observedValue_1 transferRecords_1 completeTransfers_1 ↔ transfer = transfer_1 ∧ phase = phase_1 ∧ state = state_1 ∧ cleavagePath = cleavagePath_1 ∧ method = method_1 ∧ uncertainty = uncertainty_1 ∧ source = source_1 ∧ observedValue = observedValue_1 ∧ transferRecords = transferRecords_1 := by
  constructor
  · exact Dissociation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


set_option genInjectivity false in
structure Pair (bond : BondClosure.Record) where
 distance : Distance bond
 strength : Dissociation bond

theorem Pair.mk.inj {bond : SFT.Chemistry.BondClosure.Record} {distance : Distance bond} {strength : Dissociation bond} {distance_1 : Distance bond} {strength_1 : Dissociation bond} (h : Pair.mk distance strength = Pair.mk distance_1 strength_1) :
    distance = distance_1 ∧ strength = strength_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Pair.mk.inj_iff {bond : SFT.Chemistry.BondClosure.Record} {distance : Distance bond} {strength : Dissociation bond} {distance_1 : Distance bond} {strength_1 : Dissociation bond} :
    Pair.mk distance strength = Pair.mk distance_1 strength_1 ↔ distance = distance_1 ∧ strength = strength_1 := by
  constructor
  · exact Pair.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def distanceRecord {bond : BondClosure.Record} (distance : Distance bond) :=
 (bond.entity,distance.displacement,distance.method,distance.state,distance.uncertainty,distance.source,distance.observedValue)

def strengthRecord {bond : BondClosure.Record} (strength : Dissociation bond) :=
 (bond.entity,strength.transfer,strength.phase,strength.state,strength.cleavagePath,strength.method,strength.uncertainty,strength.source,strength.observedValue,strength.transferRecords)

theorem commonBondIdentity {bond : BondClosure.Record} (pair : Pair bond) :
 (distanceRecord pair.distance).1=(strengthRecord pair.strength).1 := rfl

theorem distanceCentresRetained {bond : BondClosure.Record} (pair : Pair bond) :
 pair.distance.displacement.first.referenceIdentity=bond.support.raw.left ∧
 pair.distance.displacement.second.referenceIdentity=bond.support.raw.right :=
 ⟨pair.distance.leftBinding,pair.distance.rightBinding⟩

theorem positiveDistance {bond : BondClosure.Record} (pair : Pair bond) :
 0<pair.distance.displacement.separation.numerator := MechanicalLocation.separationPositive _

theorem positiveDissociation {bond : BondClosure.Record} (pair : Pair bond) :
 0<pair.strength.transfer.numerator := pair.strength.transfer.positive

theorem openingRetainsDissociationTrace {bond : BondClosure.Record} (pair : Pair bond) :
 (BondClosure.openedRecord bond).2.2.1=pair.strength.transferRecords := pair.strength.completeTransfers.symm

def pairedRecord {bond : BondClosure.Record} (pair : Pair bond) :=
 (distanceRecord pair.distance,strengthRecord pair.strength,BondClosure.openedRecord bond)

theorem sourceAndMethodsRetained {bond : BondClosure.Record} (pair : Pair bond) :
 (distanceRecord pair.distance).2.2.1=pair.distance.method ∧
 (distanceRecord pair.distance).2.2.2.2.2.1=pair.distance.source ∧
 (strengthRecord pair.strength).2.2.2.2.2.1=pair.strength.method := ⟨rfl,rfl,rfl⟩

set_option genInjectivity false in
structure History (bond : BondClosure.Record) where
 first : Pair bond
 rest : List (Pair bond)

theorem History.mk.inj {bond : SFT.Chemistry.BondClosure.Record} {first : Pair bond} {rest : List (Pair bond)} {first_1 : Pair bond} {rest_1 : List (Pair bond)} (h : History.mk first rest = History.mk first_1 rest_1) :
    first = first_1 ∧ rest = rest_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem History.mk.inj_iff {bond : SFT.Chemistry.BondClosure.Record} {first : Pair bond} {rest : List (Pair bond)} {first_1 : Pair bond} {rest_1 : List (Pair bond)} :
    History.mk first rest = History.mk first_1 rest_1 ↔ first = first_1 ∧ rest = rest_1 := by
  constructor
  · exact History.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def observations {bond : BondClosure.Record} (history : History bond) := history.first::history.rest

def append {bond : BondClosure.Record} (history : History bond) (next : Pair bond) : History bond :=
 ⟨history.first,history.rest++[next]⟩

theorem everyPriorObservationRetained {bond : BondClosure.Record} (history : History bond)
 (next prior : Pair bond) (held : prior ∈ observations history) :
 prior ∈ observations (append history next) :=
 SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem newObservationRetained {bond : BondClosure.Record} (history : History bond) (next : Pair bond) :
 next ∈ observations (append history next) :=
 SFT.Foundation.Count.TraceDerivation.memAppendRight next (observations history) [next] (.head [])

def completeRecords {bond : BondClosure.Record} (history : History bond) := (observations history).map pairedRecord

theorem completeRecordAppend {bond : BondClosure.Record} (history : History bond) (next : Pair bond) :
 completeRecords (append history next)=completeRecords history++[pairedRecord next] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend pairedRecord (observations history) [next]

def structuralLaw {bond : BondClosure.Record} (_history : History bond) := BondClosure.structuralClass bond

theorem measurementAppendPreservesLaw {bond : BondClosure.Record} (history : History bond) (next : Pair bond) :
 structuralLaw (append history next)=structuralLaw history := rfl

-- Both measured payloads stay external to the source structural classifier.
theorem observationPayloadsDoNotSelect {bond : BondClosure.Record} (first second : History bond) :
 structuralLaw first=structuralLaw second := rfl

end SFT.Chemistry.BondLengthStrength
