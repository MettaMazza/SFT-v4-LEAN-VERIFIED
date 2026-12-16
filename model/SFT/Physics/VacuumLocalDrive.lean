import SFT.Physics.TeslaResonantTransfer
import SFT.Physics.VacuumOddLoop
namespace SFT.Physics.VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Mathematics.FoldScalar
open GeneratorOperations (CountInput)
set_option genInjectivity false in
inductive PartInput where
 | fraction (value : Rat)
 | other

theorem PartInput.fraction.inj {x y} (h : PartInput.fraction x = PartInput.fraction y) : x = y := by
  cases h
  rfl

theorem PartInput.fraction.inj_iff {x y} : PartInput.fraction x = PartInput.fraction y ↔ x = y :=
  ⟨PartInput.fraction.inj, congrArg PartInput.fraction⟩

def positivePart : PartInput → Except String Part
 | .fraction value => match admitFraction value with
   | some part => .ok part
   | none => .error "vacuum/inertia carriers must be exact positive parts of the One"
 | .other => .error "vacuum/inertia carriers must be exact positive parts of the One"
def positiveCount : CountInput → Except String Nat
 | .boolean _ => .error "a depth or act count must be positive"
 | .integer (.negSucc _) => .error "a depth or act count must be positive"
 | .integer (.ofNat 0) => .error "a depth or act count must be positive"
 | .integer (.ofNat (n+1)) => .ok (n+1)
def magnitude (part : Part) : PositiveFraction :=
 ⟨part.numerator,part.denominator,part.denominatorNonzero,part.reduced,part.positive⟩
set_option genInjectivity false in
structure Drive where
 source : Part
 retained : Part
 transferred : PositiveFraction
 reconstructed : PositiveFraction

theorem Drive.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Drive.mk x0 x1 x2 x3 = Drive.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Drive.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Drive.mk x0 x1 x2 x3 = Drive.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Drive.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def drive (source retained : Part) : Except String Drive :=
 if h : rightCross (magnitude source) (magnitude retained) < leftCross (magnitude source) (magnitude retained) then
  let transfer := leftRemainder (magnitude source) (magnitude retained) h
  .ok ⟨source,retained,transfer,sumMagnitude (magnitude retained) transfer⟩
 else .error "this oriented drive record requires a smaller retained local carrier"
def localResonantDrive (source retained : PartInput) : Except String Drive := do
 let a ← positivePart source
 let b ← positivePart retained
 drive a b
def phaseTrace (seed : Part) : Nat → List Part
 | 0 => []
 | n+1 => foldPart seed :: phaseTrace (foldPart seed) n
def livePhaseTrace (seed : PartInput) (acts : CountInput) : Except String (List Part) := do
 let current ← positivePart seed
 let count ← positiveCount acts
 pure (phaseTrace current count)
theorem positivePartAccepted (p : Part) : positivePart (.fraction (asFraction p))=.ok p := by
 dsimp only [positivePart]
 rw [admittedPartRoundTrip]
theorem otherPartRejected : positivePart .other=.error "vacuum/inertia carriers must be exact positive parts of the One" := rfl
theorem positiveCountAccepted (n : Nat) : positiveCount (.integer (.ofNat (n+1)))=.ok (n+1) := rfl
theorem zeroCountRejected : positiveCount (.integer 0)=.error "a depth or act count must be positive" := rfl
theorem booleanCountRejected (b : Bool) : positiveCount (.boolean b)=.error "a depth or act count must be positive" := rfl
theorem driveAccepted (a b : Part) (h : strictlyLarger a b) : drive a b =
 .ok ⟨a,b,leftRemainder (magnitude a) (magnitude b) h,
 sumMagnitude (magnitude b) (leftRemainder (magnitude a) (magnitude b) h)⟩ := by
 unfold drive
 change rightCross (magnitude a) (magnitude b) < leftCross (magnitude a) (magnitude b) at h
 rw [dite_eq_left h]
theorem driveRejected (a b : Part) (h : ¬ strictlyLarger a b) : drive a b=
 .error "this oriented drive record requires a smaller retained local carrier" := by
 unfold drive
 change ¬ (rightCross (magnitude a) (magnitude b) < leftCross (magnitude a) (magnitude b)) at h
 rw [dite_eq_right h]
theorem equalDriveRejected (a : Part) : drive a a=
 .error "this oriented drive record requires a smaller retained local carrier" := driveRejected a a (Nat.lt_irrefl _)
theorem transferredPositive (a b : Part) (h : strictlyLarger a b) :
 0<(leftRemainder (magnitude a) (magnitude b) h).numerator :=
 (leftRemainder (magnitude a) (magnitude b) h).positive
theorem exactTransfer (a b : Part) (h : strictlyLarger a b) :
 (leftCross (magnitude a) (magnitude b)-rightCross (magnitude a) (magnitude b))*
 (leftRemainder (magnitude a) (magnitude b) h).denominator =
 (leftRemainder (magnitude a) (magnitude b) h).numerator * denominator (magnitude a) (magnitude b) :=
 leftRemainderExact (magnitude a) (magnitude b) h
theorem transferReconstructsSource (a b : Part) (h : strictlyLarger a b) :
 rightCross (magnitude a) (magnitude b)*(leftRemainder (magnitude a) (magnitude b) h).denominator+
 (leftRemainder (magnitude a) (magnitude b) h).numerator*denominator (magnitude a) (magnitude b)=
 leftCross (magnitude a) (magnitude b)*(leftRemainder (magnitude a) (magnitude b) h).denominator :=
 leftRemainderReconstructs (magnitude a) (magnitude b) h
theorem traceLength (seed : Part) (n : Nat) : (phaseTrace seed n).length=n := by
 induction n generalizing seed with
 | zero => rfl
 | succ n ih => exact congrArg Nat.succ (ih (foldPart seed))
def phaseAfter (seed : Part) : Nat → Part
 | 0 => seed
 | n+1 => phaseAfter (foldPart seed) n
theorem traceSuccessor (seed : Part) (n : Nat) :
 phaseTrace seed (n+1)=phaseTrace seed n ++ [phaseAfter seed (n+1)] := by
 induction n generalizing seed with
 | zero => rfl
 | succ n ih =>
  change foldPart seed :: phaseTrace (foldPart seed) (n+1)=_
  rw [ih]
  rfl
theorem everyTraceCarrierPositive (seed : Part) (n : Nat) (p : Part) (_held : p∈phaseTrace seed n) :
 0<p.numerator ∧ p.numerator≤p.denominator := ⟨p.positive,p.throughOne⟩
theorem oddCarrierFiniteReturn (q : Nat) (above : 1<q) (odd : q%2=1) :
 ∃ period, 0<period ∧ period≤q ∧ VacuumOddTrace.state q above period=VacuumOddTrace.state q above 0 :=
 VacuumOddTrace.fractionCycleExists q above odd
def third : Part := normalizePart 1 3 (by decide) (by decide)
def quarter : Part := normalizePart 1 4 (by decide) (by decide)
def twoFifths : Part := normalizePart 2 5 (by decide) (by decide)
def fifth : Part := normalizePart 1 5 (by decide) (by decide)
theorem originalThirdTrace : phaseTrace third 2=[normalizePart 2 3 (by decide) (by decide),third] := rfl
theorem originalThirdTransfer : (drive third quarter).map (fun d => (d.transferred.numerator,d.transferred.denominator))=.ok (1,12) := rfl
theorem originalReconstruction : (drive twoFifths fifth).map (fun d => (d.reconstructed.numerator,d.reconstructed.denominator))=.ok (2,5) := rfl
end SFT.Physics.VacuumLocalDrive
