import SFT.Physics.LeptonLedger
namespace SFT.Physics.LeptonWitnesses
open LeptonInvariants FoldFirstReturn
set_option maxRecDepth 20000
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def pairCheck (result : Except String (Nat × Nat)) (expected : Nat × Nat) : Bool := match result with
 | .error _ => false
 | .ok value => value == expected

def invariantsCheck : Bool := match invariantPairs with
 | .error _ => false
 | .ok value => value == ((1,1),(1,6),(1,485),(3,1454))

def channelsCheck : Bool := pairCheck (sharpenedPair (.integer 2)) (2,969) &&
 pairCheck (sharpenedPair (.integer 3)) (3,1454) && pairCheck (sharpenedPair (.integer 4)) (4,1939)

def identityCheck : Bool := match generatorPeriod with
 | .error _ => false
 | .ok colour => colour == 3 && pairCheck (sharpenedPair (.integer (.ofNat colour))) (3,1454)

def witnesses : List Witness := [⟨"exact-invariants","The four independently constructed invariants equal 1, 1/6, 1/485 and 3/1454.",invariantsCheck⟩,⟨"channel-census","The complete channels two, three and four produce distinct exact sharpenings.",channelsCheck⟩,⟨"colour-identity","The unique retained sharpening channel equals the independently forced generator.",identityCheck⟩]

theorem invariantsCheckPassed : invariantsCheck = true := by
 unfold invariantsCheck
 rw [exactInvariants]
 rfl

theorem channelsCheckPassed : channelsCheck = true := by
 unfold channelsCheck
 rw [binaryChannel,colourChannel,successorChannel]
 rfl

theorem identityCheckPassed : identityCheck = true := by
 unfold identityCheck
 rw [generatorPeriodThree]
 rfl

theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (invariantsCheck && (channelsCheck && (identityCheck && true))) = true
 rw [invariantsCheckPassed,channelsCheckPassed,identityCheckPassed]
 rfl
end SFT.Physics.LeptonWitnesses
