import SFT.Physics.GrandLockCertificate
import verification.fixtures.GrandLockOriginalVector
open SFT.Host.Canonical SFT.Physics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
-- Original 21-field values and accepted/rejected argument behavior are unchanged.
theorem originalGeneratorThree : GrandLockVector.generatorValueVector (.integer 3) = ReviewOriginalVector.generatorValueVector (.integer 3) := rfl
theorem originalGeneratorFour : GrandLockVector.generatorValueVector (.integer 4) = ReviewOriginalVector.generatorValueVector (.integer 4) := rfl
theorem rejectedBoolean : GrandLockVector.generatorValueVector (.boolean true) = ReviewOriginalVector.generatorValueVector (.boolean true) := rfl
theorem rejectedNegative : GrandLockVector.generatorValueVector (.integer (-1)) = ReviewOriginalVector.generatorValueVector (.integer (-1)) := rfl
theorem rejectedSmall : GrandLockVector.generatorValueVector (.integer 2) = ReviewOriginalVector.generatorValueVector (.integer 2) := rfl
-- A perturbed held value is rejected by exactly the comparison used in the certificate.
theorem changedHeldRejected : GrandLockProbe.sourceProbeWithHeld.map (fun (_, (left,right)) => GrandLockProbe.heldValuesEqual left (right.map fun (k,v) => (k,if k == "space_rank" then .count 4 else v))) = .ok false := rfl
theorem lastDuplicateWins : render (.object [("x",.integer 1),("x",.integer 2)]) = "{\"x\":2}" := rfl
theorem sortedDuplicates : render (.object [("z",.integer 0),("a",.integer 1),("z",.integer 2)]) = "{\"a\":1,\"z\":2}" := rfl
theorem nestedDuplicates : render (.object [("x",.object [("a",.integer 1),("a",.integer 2)])]) = "{\"x\":{\"a\":2}}" := rfl
#print axioms originalGeneratorThree
#print axioms originalGeneratorFour
#print axioms rejectedBoolean
#print axioms rejectedNegative
#print axioms rejectedSmall
#print axioms changedHeldRejected
#print axioms lastDuplicateWins
#print axioms sortedDuplicates
#print axioms nestedDuplicates
