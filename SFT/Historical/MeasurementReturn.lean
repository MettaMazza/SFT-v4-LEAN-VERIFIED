import SFT.Foundation.FoldUniform
import SFT.Historical.Collapse
import SFT.Historical.DemonReturn
import SFT.Historical.Derivation
import SFT.QuantumComputation.Superposition
import SFT.QuantumComputation.Measurement

namespace HistoricalMeasurement
open HistoricalFidelity HistoricalCollapse SFT.Foundation.ExactPartCarrier
open SFT.QuantumComputation SFT.QuantumComputation.ReversibleModel
open SFT.QuantumComputation.ReversibleObservation SFT.InformationScience.EncodingMaps
local notation "R(" a "," b ")" => state a b (by decide) (by decide)
set_option maxRecDepth 20000
set_option maxHeartbeats 3000000

-- Chronological bits. The V1 tree traverses the most recent inverse choice first.
def alphabet := ["lower","upper"]
def symbol : Bool → String
 | false => "lower"
 | true => "upper"
def encode : List Bool → Word
 | [] => []
 | b::bs => symbol b :: encode bs
def decode : Word → List Bool
 | [] => []
 | a::w => decide (a = "upper") :: decode w

theorem decodeEncode (bs : List Bool) : decode (encode bs) = bs := by
 induction bs with
 | nil => rfl
 | cons b bs ih =>
   change (decide (symbol b = "upper") :: decode (encode bs)) = b::bs
   rw [ih]
   cases b <;> rfl

theorem encodeDecode (w : Word) (valid : ∀ a, a ∈ w → a ∈ alphabet) :
 encode (decode w) = w := by
 induction w with
 | nil => rfl
 | cons a w ih =>
   have head := valid a (List.Mem.head w)
   have tail := ih (fun b h => valid b (List.Mem.tail a h))
   change (symbol (decide (a = "upper")) :: encode (decode w)) = a::w
   rw [tail]
   change a ∈ ["lower","upper"] at head
   cases head with
   | head => rfl
   | tail _ rest =>
     cases rest with
     | head => rfl
     | tail _ impossible => cases impossible

theorem decodedLength (w : Word) : (decode w).length = w.length := by
 induction w with
 | nil => rfl
 | cons a w ih => exact congrArg Nat.succ ih

theorem emitted (n : Nat) (x : Part) :
 (encode (bits n x)).length = n ∧ ∀ a, a ∈ encode (bits n x) → a ∈ alphabet := by
 induction n generalizing x with
 | zero => exact ⟨rfl,fun _ h => by cases h⟩
 | succ n ih =>
   obtain ⟨len,valid⟩ := ih (SFT.Foundation.ExactOperations.foldPart x)
   refine ⟨congrArg Nat.succ len,?_⟩
   intro a h
   change a ∈ symbol (bit x) :: encode (bits n (SFT.Foundation.ExactOperations.foldPart x)) at h
   cases h with
   | head =>
     cases bit x with
     | false => exact List.Mem.head ["upper"]
     | true => exact List.Mem.tail "lower" (List.Mem.head [])
   | tail _ h => exact valid _ h

-- The endpoint is an explicit parameter. V3 does not supply it.
def predecessor (y : Part) (w : Word) := rewind (decode w) y

theorem uniqueSource (x : Part) (n : Nat) :
 predecessor (walk n x) (encode (bits n x)) = x := by
 unfold predecessor
 rw [decodeEncode,recovery]

theorem atMostOne (n : Nat) (x z : Part) (endpoints : walk n x = walk n z)
 (words : encode (bits n x) = encode (bits n z)) : x = z := by
 have h := uniqueSource x n
 rw [endpoints,words] at h
 exact h.symm.trans (uniqueSource z n)

theorem binarySupport (positions : List String) (phase : String) (rest : List String)
 (s : State) (ok : completeSupport alphabet positions (phase::rest) = .ok s)
 (y : Part) (w : Word) (p : String) :
 (w,p) ∈ s.branches ↔ p = phase ∧
   ∃ x, walk positions.length x = y ∧ encode (bits positions.length x) = w := by
 have member := Superposition.completeRowMembership alphabet positions phase rest s ok w p
 constructor
 · intro h
   obtain ⟨len,valid,hp⟩ := member.mp h
   have r := everyHistory (decode w) y
   rw [decodedLength,len] at r
   exact ⟨hp,predecessor y w,r.2,(congrArg encode r.1).trans (encodeDecode w valid)⟩
 · rintro ⟨hp,x,_,rfl⟩
   exact member.mpr ⟨(emitted _ x).1,(emitted _ x).2,hp⟩

theorem selectedHistory (positions : List String) (phase : String) (rest : List String)
 (s chosen : State) (ok : completeSupport alphabet positions (phase::rest) = .ok s)
 (mapping : Classification) (label : String) (log : List Record)
 (picked : observe s mapping label = .ok (chosen,log)) (y : Part) (w : Word) (p : String) :
 (w,p) ∈ chosen.branches ↔
 (p = phase ∧ ∃ x, walk positions.length x = y ∧ encode (bits positions.length x) = w) ∧
 lookupFirst mapping w = some label := by
 have h := observationMembership s chosen mapping label log picked (w,p)
 have b := binarySupport positions phase rest s ok y w p
 exact ⟨fun m => ⟨b.mp (h.mp m).1,(h.mp m).2⟩,
        fun m => h.mpr ⟨b.mpr m.1,m.2⟩⟩

-- Two distinct states give the same image. With the original bit they remain distinguishable.
open SFT.Foundation.FoldUniform SFT.Foundation.FoldFibres
open SFT.Foundation.ExactValueIdentity SFT.Foundation.FoldDynamics

def represents (d i : Nat) (x : Part) :=
 ∃ hp : 0<i, ∃ bound : i≤d, x = divisionPoint d i hp bound

theorem splitGrid (d i : Nat) (x : Part) (h : represents d i x) :
 represents (d+d) i (undo x false) ∧ represents (d+d) (i+d) (undo x true) := by
 obtain ⟨hp,bound,rfl⟩ := h
 have low : undo (divisionPoint d i hp bound) false =
     divisionPoint (d+d) i hp (Nat.le_trans bound (Nat.le_add_right d d)) :=
   lowerNormalized i d hp bound
 refine ⟨⟨hp,Nat.le_trans bound (Nat.le_add_right d d),low⟩,Nat.add_pos_left hp d,Nat.add_le_add_right bound d,?_⟩
 have pair := preimageExhaustion _ _ (upperIndexImage d i hp bound)
 cases pair with
 | inr high => exact high.symm
 | inl same =>
   have clash := Eq.trans same low
   have bad := divisionPointInjective _ _ _ _ _ _ _ clash
   exact False.elim (Nat.ne_of_gt (Nat.lt_add_of_pos_right (Nat.lt_of_lt_of_le hp bound)) bad)

def rank : List Bool → Nat
 | [] => 0
 | false::bs => rank bs
 | true::bs => rank bs + 2^bs.length

-- For endpoint i/d and chronological word of rank j the numerator
-- on the unreduced grid of size 2^n d is i + j d.
private theorem distribute (a b c : Nat) : (a+b)*c=a*c+b*c := by
 rw [Nat.mul_comm (a+b),Nat.mul_add,Nat.mul_comm c a,Nat.mul_comm c b]

theorem exactGrid (bs : List Bool) (y : Part) :
 represents (2^bs.length * y.denominator) (y.numerator + rank bs * y.denominator)
   (rewind bs y) := by
 induction bs with
 | nil =>
   change represents (2^0 * y.denominator) (y.numerator + 0*y.denominator) y
   rw [Nat.pow_zero,Nat.one_mul,Nat.zero_mul,Nat.add_zero]
   exact ⟨y.positive,y.throughOne,(normalizedRepresents _ _ _ _ y rfl).symm⟩
 | cons b bs ih =>
   have h := splitGrid _ _ _ ih
   have scale : 2^(bs.length+1)*y.denominator =
       2^bs.length*y.denominator + 2^bs.length*y.denominator := by
     rw [Nat.pow_succ,Nat.mul_two,distribute]
   cases b with
   | false =>
     change represents (2^(bs.length+1)*y.denominator) _ _
     rw [scale]
     exact h.1
   | true =>
     change represents (2^(bs.length+1)*y.denominator)
       (y.numerator+(rank bs+2^bs.length)*y.denominator) _
     rw [scale,distribute (rank bs),← Nat.add_assoc]
     exact h.2

theorem sameImage :
 walk 1 R(3,8) = R(3,4) ∧ walk 1 R(7,8) = R(3,4) ∧
 encode (bits 1 R(3,8)) = ["lower"] ∧ encode (bits 1 R(7,8)) = ["upper"] :=
 ⟨rfl,rfl,rfl,rfl⟩

theorem checkedHypothesis :
 HistoricalDerivation.summary R(3,8) 4 = some (3,1,4) ∧
 HistoricalDerivation.verify 4 (.hypothesis R(3,8)) = some R(3,8) ∧
 ¬ HistoricalDerivation.Pure R(3,8) := by
 refine ⟨rfl,rfl,fun h => ?_⟩
 exact (by decide : (8 : Nat) ≠ 1) (congrArg Part.denominator (HistoricalDerivation.onlyOne h))

-- The V2 fold_bit inequality includes equality. Preserve it as written.
theorem boundary :
 bit R(1,2) = false ∧ bit R(1,1) = true ∧
 HistoricalDemon.recorded R(1,2) = true ∧ HistoricalDemon.recorded R(1,1) = true ∧
 walk 1 R(1,2) = walk 1 R(1,1) := ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem inclusiveLoss (n : Nat) (f : List Bool × Part → Part)
 (h : ∀ x, f (HistoricalDemon.observation HistoricalDemon.recorded (n+1) x) = x) : False :=
 HistoricalDemon.noOriginalDecoder n f h

-- D6 on the fibre ending at One. Every prefix occurs with a final
-- true bit, and no prefix occurs with a final false bit.
open SFT.Foundation.ExactOperations
def inclusive := HistoricalDemon.observation HistoricalDemon.recorded

theorem everyPrefix (bs : List Bool) :
 ∃ x, x ≠ R(1,1) ∧ inclusive (bs.length+1) x = (bs ++ [true],R(1,1)) := by
 induction bs with
 | nil =>
   refine ⟨R(1,2),fun h => ?_,rfl⟩
   exact (by decide : (2 : Nat) ≠ 1) (congrArg Part.denominator h)
 | cons b bs ih =>
   obtain ⟨y,ne,e⟩ := ih
   have step := forwardUndo y b
   have away : HistoricalDemon.doubled (undo y b) ≠ (undo y b).denominator := by
     intro tie
     rw [HistoricalDemon.atHalf _ tie] at step
     exact ne step.symm
   have high : HistoricalDemon.recorded (undo y b) = b :=
     (HistoricalDemon.originalBitAwayFromTie _ away).trans (storedUndo y b)
   refine ⟨undo y b,fun h => ?_,?_⟩
   · rw [h] at step
     exact ne step.symm
   · change (HistoricalDemon.recorded (undo y b) ::
       (inclusive (bs.length+1) (foldPart (undo y b))).1,
       (inclusive (bs.length+1) (foldPart (undo y b))).2) = _
     rw [high,step,e] <;> rfl

theorem lastRequired (bs : List Bool) (b : Bool) (x : Part)
 (h : inclusive (bs.length+1) x = (bs ++ [b],R(1,1))) : b = true := by
 induction bs generalizing x with
 | nil =>
   have image : foldPart x = R(1,1) := congrArg Prod.snd h
   have label : HistoricalDemon.recorded x = b :=
     congrArg (fun p : List Bool × Part => p.1.headD false) h
   rcases (SFT.Foundation.FoldFibres.exactTwoPreimages x _).mp image with rfl|rfl
   · exact label.symm
   · exact label.symm
 | cons a bs ih =>
   apply ih (foldPart x)
   exact congrArg (fun p : List Bool × Part => (p.1.tail,p.2)) h

theorem inclusiveRange (bs : List Bool) (b : Bool) :
 (∃ x, inclusive (bs.length+1) x = (bs ++ [b],R(1,1))) ↔ b = true := by
 constructor
 · rintro ⟨x,h⟩
   exact lastRequired bs b x h
 · intro h
   obtain ⟨x,_,e⟩ := everyPrefix bs
   rw [h]
   exact ⟨x,e⟩

theorem terminatingExample :
 inclusive 4 R(11,16) = ([true,false,true,true],R(1,1)) ∧
 bits 4 R(11,16) = [true,false,true,false] ∧
 rewind [true,false,true,false] R(1,1) = R(11,16) := ⟨rfl,rfl,rfl⟩

-- G1 supplies these two Fold evaluations and chooses N by squaring s.
theorem g1 :
 walk 1 R(1,2) = R(1,1) ∧ strictlyLarger R(1,1) (walk 1 R(1,4)) ∧
 (let s : Nat := 4; let n := s*s; s=s ∧ s*s=n ∧ n=16) := by
 refine ⟨rfl,?_,rfl,rfl,rfl⟩
 change 1*1 < 1*2
 decide
end HistoricalMeasurement

namespace HistoricalWalsh
-- Same signed Sylvester ordering as the V2 reference. Each recursion
-- takes the transform of the two halves and combines sums and differences.
def transform : Nat → List Int → List Int
 | 0,x => x
 | k+1,x =>
   let a := transform k (x.take (2^k))
   let b := transform k (x.drop (2^k))
   List.zipWith (· + ·) a b ++ List.zipWith (· - ·) a b

def weight (x : List Int) := (x.filter (fun z => z.natAbs != 0)).length
def sizes (k : Nat) (x : List Int) := (weight x,weight (transform k x))
def block (n : Nat) : List Int := List.replicate n 1 ++ List.replicate (16-n) 0

theorem saturated :
 sizes 4 (block 1) = (1,16) ∧ sizes 4 (block 2) = (2,8) ∧
 sizes 4 (block 4) = (4,4) ∧ sizes 4 (block 8) = (8,2) ∧
 sizes 4 (block 16) = (16,1) := ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem strictExample : sizes 4 (block 3) = (3,16) := rfl
end HistoricalWalsh
