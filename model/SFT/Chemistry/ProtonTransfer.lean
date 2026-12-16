import SFT.Chemistry.ConjugatePair
import SFT.Physics.MatterConservedLabels
namespace SFT.Chemistry.ProtonTransfer
open SFT.Foundation.Count.TraceDerivation
open SFT.Physics.MatterConservedLabels
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Raw where
 carrier : HeldLabel
 donor : String
 acceptor : String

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


def admit (raw : Raw) : Except String Raw :=
 if !SourceText.nonblank raw.donor || !SourceText.nonblank raw.acceptor || decide (raw.donor=raw.acceptor) then
  .error "a transfer requires distinct named endpoint occurrences"
 else .ok raw
set_option genInjectivity false in
structure Transfer where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Transfer.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Transfer.mk raw accepted = Transfer.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Transfer.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Transfer.mk raw accepted = Transfer.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Transfer.mk.inj
  · rintro h0
    cases h0
    rfl


def flow (raw : Raw) : Flow HeldLabel String := ⟨raw.carrier,raw.donor,.output raw.acceptor⟩
def input (raw : Raw) := (raw.carrier,raw.donor)
def output (raw : Raw) := (raw.carrier,raw.acceptor)
def flows (rows : List Raw) := rows.map flow

theorem carrierConserved (raw : Raw) : (input raw).1=(output raw).1 := rfl
theorem donorRecorded (raw : Raw) : (flow raw).input=raw.donor := rfl
theorem acceptorRecorded (raw : Raw) : (flow raw).destination=.output raw.acceptor := rfl
theorem endpointsDistinct (event : Transfer) : event.raw.donor≠event.raw.acceptor := by
 intro equal
 have success := event.accepted
 unfold admit at success
 rw [equal,decide_eq_true rfl] at success
 cases a : SourceText.nonblank event.raw.acceptor <;> rw [a] at success <;> cases success

theorem exactContinuity (test : HeldLabel → Bool) (rows : List Raw) :
 inputCount test (flows rows)=outputCount test (flows rows)+boundaryCount test (flows rows) :=
 exactCompleteLabelContinuity test (flows rows)

theorem closedBoundary (test : HeldLabel → Bool) (rows : List Raw) : boundaryCount test (flows rows)=0 := by
 induction rows with
 | nil => rfl
 | cons first rest ih => exact ih

theorem pairedDonorLossAcceptorGain (test : HeldLabel → Bool) (rows : List Raw) :
 inputCount test (flows rows)=outputCount test (flows rows) := by
 have conserved := exactContinuity test rows
 rw [closedBoundary,Nat.add_zero] at conserved
 exact conserved

theorem fullCarrierSequence (rows : List Raw) :
 (inputs (flows rows)).map Prod.fst=(destinations (flows rows)).map Prod.fst :=
 fullLabelSequenceRetained (flows rows)

def append (rows : List Raw) (event : Raw) := rows++[event]
theorem priorTransferRetained (rows : List Raw) (event prior : Raw) (held : prior∈rows) :
 prior∈append rows event := memAppendLeft _ _ _ held
theorem successorFlow (rows : List Raw) (event : Raw) : flows (append rows event)=flows rows++[flow event] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend flow rows [event]
theorem successorConserved (rows : List Raw) (event : Raw) (test : HeldLabel → Bool) :
 inputCount test (flows (append rows event))=outputCount test (flows (append rows event)) :=
 pairedDonorLossAcceptorGain test (append rows event)

def original : Raw := ⟨ConjugatePair.originalProton,"donor-occurrence","acceptor-occurrence"⟩
theorem originalAdmitted : admit original=.ok original := rfl
theorem originalProtonRetained : original.carrier=ConjugatePair.originalProton := rfl
theorem baseOneTransfer : (flows [original]).length=1 := rfl
end SFT.Chemistry.ProtonTransfer
