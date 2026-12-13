import SFT.Physics.GrandLockCensus0
import SFT.Physics.GrandLockCensus1
import SFT.Physics.GrandLockCensus10
import SFT.Physics.GrandLockCensus11
import SFT.Physics.GrandLockCensus12
import SFT.Physics.GrandLockCensus13
import SFT.Physics.GrandLockCensus14
import SFT.Physics.GrandLockCensus15
import SFT.Physics.GrandLockCensus16
import SFT.Physics.GrandLockCensus17
import SFT.Physics.GrandLockCensus18
import SFT.Physics.GrandLockCensus19
import SFT.Physics.GrandLockCensus2
import SFT.Physics.GrandLockCensus20
import SFT.Physics.GrandLockCensus21
import SFT.Physics.GrandLockCensus22
import SFT.Physics.GrandLockCensus23
import SFT.Physics.GrandLockCensus24
import SFT.Physics.GrandLockCensus25
import SFT.Physics.GrandLockCensus26
import SFT.Physics.GrandLockCensus27
import SFT.Physics.GrandLockCensus28
import SFT.Physics.GrandLockCensus29
import SFT.Physics.GrandLockCensus3
import SFT.Physics.GrandLockCensus30
import SFT.Physics.GrandLockCensus31
import SFT.Physics.GrandLockCensus32
import SFT.Physics.GrandLockCensus33
import SFT.Physics.GrandLockCensus34
import SFT.Physics.GrandLockCensus35
import SFT.Physics.GrandLockCensus36
import SFT.Physics.GrandLockCensus37
import SFT.Physics.GrandLockCensus38
import SFT.Physics.GrandLockCensus39
import SFT.Physics.GrandLockCensus4
import SFT.Physics.GrandLockCensus40
import SFT.Physics.GrandLockCensus41
import SFT.Physics.GrandLockCensus42
import SFT.Physics.GrandLockCensus43
import SFT.Physics.GrandLockCensus44
import SFT.Physics.GrandLockCensus45
import SFT.Physics.GrandLockCensus46
import SFT.Physics.GrandLockCensus47
import SFT.Physics.GrandLockCensus48
import SFT.Physics.GrandLockCensus49
import SFT.Physics.GrandLockCensus5
import SFT.Physics.GrandLockCensus50
import SFT.Physics.GrandLockCensus51
import SFT.Physics.GrandLockCensus52
import SFT.Physics.GrandLockCensus53
import SFT.Physics.GrandLockCensus54
import SFT.Physics.GrandLockCensus55
import SFT.Physics.GrandLockCensus56
import SFT.Physics.GrandLockCensus57
import SFT.Physics.GrandLockCensus58
import SFT.Physics.GrandLockCensus59
import SFT.Physics.GrandLockCensus6
import SFT.Physics.GrandLockCensus60
import SFT.Physics.GrandLockCensus61
import SFT.Physics.GrandLockCensus62
import SFT.Physics.GrandLockCensus63
import SFT.Physics.GrandLockCensus7
import SFT.Physics.GrandLockCensus8
import SFT.Physics.GrandLockCensus9
import SFT.Physics.GrandLockCertificate
import SFT.Physics.GrandLockCertificateAssembly
import SFT.Physics.GrandLockCertificateEquality
import SFT.Physics.GrandLockCertificateProof
import SFT.Physics.GrandLockDependency
import SFT.Physics.GrandLockDependencyProofs
import SFT.Physics.GrandLockEntryEvidence
import SFT.Physics.GrandLockGrammar
import SFT.Physics.GrandLockGrammarBase
import SFT.Physics.GrandLockHeadline
import SFT.Physics.GrandLockObservationAnalysis
import SFT.Physics.GrandLockObservationAnalysisProofs
import SFT.Physics.GrandLockObservationBaseValidation
import SFT.Physics.GrandLockObservationEvidence
import SFT.Physics.GrandLockObservationExperiment
import SFT.Physics.GrandLockObservationFalseLegacyComponents
import SFT.Physics.GrandLockObservationGrammar
import SFT.Physics.GrandLockObservationInputProofs
import SFT.Physics.GrandLockObservationLegacyProjection
import SFT.Physics.GrandLockObservationMissingRowComponents
import SFT.Physics.GrandLockObservationProofFalseLegacy
import SFT.Physics.GrandLockObservationProofMissingAdverse
import SFT.Physics.GrandLockObservationProofMissingRow
import SFT.Physics.GrandLockObservationProofOriginal
import SFT.Physics.GrandLockObservationProofSelector
import SFT.Physics.GrandLockObservationRecordAssembly
import SFT.Physics.GrandLockObservationTail
import SFT.Physics.GrandLockObservationValidation
import SFT.Physics.GrandLockObservationWitnesses
import SFT.Physics.GrandLockProbe
import SFT.Physics.GrandLockProbePair
import SFT.Physics.GrandLockVector
import SFT.Physics.GrandLockVectorProofs
import SFT.Physics.GrandLockWitnesses
namespace SFT.Physics.ReviewOriginalVector
open UnifiedConstantsFoundation UnifiedConstantsHelpers LeptonIntervals
open SFT.Host.Canonical
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def leastBinaryCover (carrier binary : CountInput) : Except String Nat :=
 (minimalBinaryCover carrier binary).mapError (fun _=>"cover requires positive carrier and generated fibre count")
def positiveTake (whole part : Rat) : Except String Rat :=
 if part.blt whole && zero.blt part then .ok (subtract whole part)
 else .error "positive take requires an ordered positive part"
def power (a : Rat) : Nat → Rat
 | 0=>normalize 1 1 (by decide)
 | n+1=>multiply (power a n) a
-- Source reversed(rungs[1:-1]); the last rung is the initial continuation.
def continuation (rungs : List Nat) (chain : Rat) : Except String Rat := do
 match rungs with
 | []=>pure chain
 | rung::rest=>
  let reciprocal ← LeptonRatios.divide (normalize 1 1 (by decide)) chain
  continuation rest (add (normalize (.ofNat rung) 1 (by decide)) reciprocal)
def generatorValueVector : CountInput → Except String Fields
 | .boolean _=>.error "the perturbation census requires generator or successor"
 | .integer (.negSucc _) =>.error "the perturbation census requires generator or successor"
 | .integer (.ofNat g)=>do
  if g<3 then throw "the perturbation census requires generator or successor"
  let one := normalize 1 1 (by decide)
  let down ← leastBinaryCover (count (g^3)) (count 2)
  let up ← leastBinaryCover (count (g^4)) (count 2)
  let tower := 2^up
  let boundary := g^2
  let cover := 2*(down^g)
  let rungs := (List.range (g+1)).map (fun p=>down^(g-p)*up^p)
  let last ← match rungs.reverse with | []=>.error "IndexError" | n::_=>fraction n 1
  let chain ← continuation ((rungs.drop 1).take (g-1)).reverse last
  let reciprocal ← LeptonRatios.divide one chain
  let effective := add (normalize (.ofNat cover) 1 (by decide)) reciprocal
  let numerator := multiply (normalize (.ofNat boundary) 1 (by decide)) (add effective one)
  let alphaPart ← LeptonRatios.divide numerator effective
  let inverseAlpha := add (normalize (.ofNat tower) 1 (by decide)) alphaPart
  let alpha ← LeptonRatios.divide one inverseAlpha
  let denominator := 2*g^(g+2)-1
  let part ← fraction 1 g
  let sharpenedDenominator ← positiveTake (normalize (.ofNat denominator) 1 (by decide)) part
  let sharpened ← LeptonRatios.divide one sharpenedDenominator
  let upShare ← fraction up g
  let correctionNumerator := multiply (power alpha g) (add (normalize (.ofNat down) 1 (by decide)) (multiply upShare alpha))
  let correction ← LeptonRatios.divide correctionNumerator (normalize (.ofNat (g^g)) 1 (by decide))
  let terminal ← positiveTake sharpened correction
  let volume := g^3
  let support := 2^down
  let orbitTerm ← fraction 1 (support-1)
  let darkRefined ← LeptonRatios.divide (normalize (.ofNat volume) 1 (by decide)) (add (normalize (.ofNat down) 1 (by decide)) orbitTerm)
  let vacuum ← fraction (g-1) g
  let spatial ← fraction 8 1
  let hubblePart ← LeptonRatios.divide vacuum spatial
  let deepTerm ← fraction 1 (tower-1)
  let hubbleRefinedPart ← LeptonRatios.divide (add vacuum deepTerm) spatial
  let factor ← fraction 2 g
  let planckFactor ← positiveTake one (multiply factor alpha)
  let planck := multiply (normalize (.ofNat (2^(tower-1))) 1 (by decide)) planckFactor
  let amplitude ← fraction 1 (2^(2*down))
  pure [("generator",.count g),("down_cover_depth",.count down),("up_cover_depth",.count up),
   ("inverse_fine_structure_terminal",.fraction inverseAlpha),
   ("charged_lepton_pair_invariant",.fraction (← fraction 1 (2*g))),
   ("charged_lepton_leading_product",.fraction (← fraction 1 denominator)),
   ("charged_lepton_sharpened_product",.fraction sharpened),("charged_lepton_terminal_product",.fraction terminal),
   ("quark_down_pair_invariant",.fraction (← fraction 1 (2*(g+1)))),
   ("quark_up_pair_invariant",.fraction (← fraction 1 (2*(g+g)))),
   ("quark_down_product_invariant",.fraction (← fraction 1 (g*2^up-1))),
   ("quark_up_product_invariant",.fraction (← fraction 1 (g*2^(up+g)-1))),
   ("dark_baryon_leading_ratio",.fraction (← fraction volume down)),("dark_baryon_refined_ratio",.fraction darkRefined),
   ("dark_share",.fraction (← fraction volume support)),("baryon_share",.fraction (← fraction down support)),
   ("hubble_leading_ratio",.fraction (add one hubblePart)),("hubble_refined_ratio",.fraction (add one hubbleRefinedPart)),
   ("planck_proton_terminal_squared_hierarchy",.fraction planck),
   ("local_vacuum_amplitude_floor",.fraction amplitude),("local_vacuum_energy_floor",.fraction (multiply amplitude amplitude))]
end SFT.Physics.ReviewOriginalVector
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
namespace SFT.Physics.GrandReview
open UnifiedConstantsFoundation UnifiedConstantsCertificate
-- The historical predicate below is copied from the hash-matched certificate.
def archivedCheck (_left _right : Fields) : Bool :=
  RunningConvergenceMeasurement.sameValue (fieldsValue GrandLockCertificate.held) (fieldsValue [("binary_fibre",.fraction LeptonIntervals.half),("space_rank",.count 3),("boundary_rank",.count 2)])
def shift (xs : Fields) : Fields :=
  xs.map fun (k,v) => (k,if k == "space_rank" then .count 4 else v)
def anchored (l r : Fields) : Bool :=
  GrandLockProbe.heldValuesEqual l GrandLockCertificate.held &&
  GrandLockProbe.heldValuesEqual r GrandLockCertificate.held
def compareChecks (l r : Fields) : Bool × Bool × Bool :=
  (archivedCheck l r, GrandLockProbe.heldValuesEqual l r, anchored l r)
theorem actual : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks l r) = .ok (true,true,true) := rfl
theorem successorOnly : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks l (shift r)) = .ok (true,false,false) := rfl
theorem originalOnly : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks (shift l) r) = .ok (true,false,false) := rfl
theorem bothShifted : GrandLockProbe.sourceProbeWithHeld.map
    (fun (_, (l,r)) => compareChecks (shift l) (shift r)) = .ok (true,true,false) := rfl
end SFT.Physics.GrandReview
#print axioms SFT.Physics.GrandReview.actual
#print axioms SFT.Physics.GrandReview.successorOnly
#print axioms SFT.Physics.GrandReview.originalOnly
#print axioms SFT.Physics.GrandReview.bothShifted

#print axioms SFT.Physics.GrandLockVector.leastBinaryCover
#print axioms SFT.Physics.GrandLockVector.positiveTake
#print axioms SFT.Physics.GrandLockVector.power
#print axioms SFT.Physics.GrandLockVector.continuation
#print axioms SFT.Physics.GrandLockVector.generatorValueVector
#print axioms SFT.Physics.GrandLockVectorProofs.generator3Complete
#print axioms SFT.Physics.GrandLockVectorProofs.generator4Complete
#print axioms SFT.Physics.GrandLockHeadline.currentHeadlineVector
#print axioms SFT.Physics.GrandLockHeadline.originalCurrentCrossLock
#print axioms SFT.Physics.GrandLockProbe.changedNames
#print axioms SFT.Physics.GrandLockProbe.sourceProbe
#print axioms SFT.Physics.GrandLockProbe.originalCompletePerturbation
#print axioms SFT.Physics.GrandLockProbe.originalPair
#print axioms SFT.Physics.GrandLockDependency.inputHash
#print axioms SFT.Physics.GrandLockDependency.foundationalRoot
#print axioms SFT.Physics.GrandLockDependency.frozenInput
#print axioms SFT.Physics.GrandLockDependency.recordMapImpl
#print axioms SFT.Physics.GrandLockDependency.recordMap
#print axioms SFT.Physics.GrandLockDependency.recordFoldImpl
#print axioms SFT.Physics.GrandLockDependency.recordFold
#print axioms SFT.Physics.GrandLockDependency.recordFoldPureImpl
#print axioms SFT.Physics.GrandLockDependency.recordFoldPure
#print axioms SFT.Physics.GrandLockDependency.recordAllImpl
#print axioms SFT.Physics.GrandLockDependency.recordAll
#print axioms SFT.Physics.GrandLockDependency.recordFilterImpl
#print axioms SFT.Physics.GrandLockDependency.recordFilter
#print axioms SFT.Physics.GrandLockDependency.memberImpl
#print axioms SFT.Physics.GrandLockDependency.member
#print axioms SFT.Physics.GrandLockDependency.emptyDictionary
#print axioms SFT.Physics.GrandLockDependency.child
#print axioms SFT.Physics.GrandLockDependency.keyBytes
#print axioms SFT.Physics.GrandLockDependency.dictionaryGet
#print axioms SFT.Physics.GrandLockDependency.dictionaryPut
#print axioms SFT.Physics.GrandLockDependency.get
#print axioms SFT.Physics.GrandLockDependency.put
#print axioms SFT.Physics.GrandLockDependency.contains
#print axioms SFT.Physics.GrandLockDependency.nameSet
#print axioms SFT.Physics.GrandLockDependency.uniqueImpl
#print axioms SFT.Physics.GrandLockDependency.unique
#print axioms SFT.Physics.GrandLockDependency.rowDictionary
#print axioms SFT.Physics.GrandLockDependency.rowLookup
#print axioms SFT.Physics.GrandLockDependency.visit
#print axioms SFT.Physics.GrandLockDependency.reachesOne
#print axioms SFT.Physics.GrandLockDependency.stringList
#print axioms SFT.Physics.GrandLockDependency.traversalCount
#print axioms SFT.Physics.GrandLockDependency.allRooted
#print axioms SFT.Physics.GrandLockDependency.dependencyCertificate
#print axioms SFT.Physics.GrandLockDependencyProofs.field_dictionary
#print axioms SFT.Physics.GrandLockDependencyProofs.field_physics
#print axioms SFT.Physics.GrandLockDependencyProofs.field_declared
#print axioms SFT.Physics.GrandLockDependencyProofs.field_claims
#print axioms SFT.Physics.GrandLockDependencyProofs.parse_physics
#print axioms SFT.Physics.GrandLockDependencyProofs.field_transitive
#print axioms SFT.Physics.GrandLockDependencyProofs.field_empirical
#print axioms SFT.Physics.GrandLockDependencyProofs.field_adverse
#print axioms SFT.Physics.GrandLockDependencyProofs.originalComplete
#print axioms SFT.Physics.GrandLockCertificate.crossDomainIdentityGraph
#print axioms SFT.Physics.GrandLockCertificate.graphValue
#print axioms SFT.Physics.GrandLockCertificate.held
#print axioms SFT.Physics.GrandLockCertificate.theoremCertificate
#print axioms SFT.Physics.GrandLockCertificate.originalGraphComplete
#print axioms SFT.Physics.GrandLockCertificate.originalHeld
#print axioms SFT.Physics.GrandLockCertificateAssembly.assemble
#print axioms SFT.Physics.GrandLockCertificateEquality.sameValueSelf
#print axioms SFT.Physics.GrandLockCertificateProof.originalCertificate
#print axioms SFT.Physics.GrandLockCertificateProof.originalComplete
#print axioms SFT.Physics.GrandLockWitnesses.sourceProjection
#print axioms SFT.Physics.GrandLockWitnesses.sourceWitnessProjection
#print axioms SFT.Physics.GrandLockWitnesses.Witness
#print axioms SFT.Physics.GrandLockWitnesses.positiveField
#print axioms SFT.Physics.GrandLockWitnesses.witness0
#print axioms SFT.Physics.GrandLockWitnesses.witness0Passed
#print axioms SFT.Physics.GrandLockWitnesses.witness1
#print axioms SFT.Physics.GrandLockWitnesses.witness1Passed
#print axioms SFT.Physics.GrandLockWitnesses.witness2
#print axioms SFT.Physics.GrandLockWitnesses.witness2Passed
#print axioms SFT.Physics.GrandLockWitnesses.witness3
#print axioms SFT.Physics.GrandLockWitnesses.witness3Passed
#print axioms SFT.Physics.GrandLockWitnesses.witness4
#print axioms SFT.Physics.GrandLockWitnesses.witness4Passed
#print axioms SFT.Physics.GrandLockWitnesses.witness5
#print axioms SFT.Physics.GrandLockWitnesses.witness5Passed
#print axioms SFT.Physics.GrandLockWitnesses.witnesses
#print axioms SFT.Physics.GrandLockGrammar.ownershipName
#print axioms SFT.Physics.GrandLockGrammar.receiptName
#print axioms SFT.Physics.GrandLockGrammar.registrationName
#print axioms SFT.Physics.GrandLockGrammar.dependencyName
#print axioms SFT.Physics.GrandLockGrammar.rootName
#print axioms SFT.Physics.GrandLockGrammar.valuesName
#print axioms SFT.Physics.GrandLockGrammar.perturbationName
#print axioms SFT.Physics.GrandLockGrammar.invariantsName
#print axioms SFT.Physics.GrandLockGrammar.identityName
#print axioms SFT.Physics.GrandLockGrammar.empiricalName
#print axioms SFT.Physics.GrandLockGrammar.extensionName
#print axioms SFT.Physics.GrandLockGrammar.ruleName
#print axioms SFT.Physics.GrandLockGrammar.Candidate
#print axioms SFT.Physics.GrandLockGrammar.sourceFields
#print axioms SFT.Physics.GrandLockGrammar.candidateId
#print axioms SFT.Physics.GrandLockGrammar.exactForm
#print axioms SFT.Physics.GrandLockGrammar.survivorId
#print axioms SFT.Physics.GrandLockGrammar.survives
#print axioms SFT.Physics.GrandLockGrammar.criteriaDecision
#print axioms SFT.Physics.GrandLockGrammar.decisionReason
#print axioms SFT.Physics.GrandLockGrammar.generationRule
#print axioms SFT.Physics.GrandLockGrammar.grammarBoundary
#print axioms SFT.Physics.GrandLockGrammar.candidates
#print axioms SFT.Physics.GrandLockGrammar.survivor
#print axioms SFT.Physics.GrandLockGrammar.generatedCardinality
#print axioms SFT.Physics.GrandLockGrammar.candidatesComplete
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk0
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk0
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk1
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk1
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk2
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk2
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk3
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk3
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk4
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk4
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk5
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk5
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk6
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk6
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk7
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk7
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk8
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk8
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk9
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk9
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk10
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk10
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk11
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk11
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk12
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk12
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk13
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk13
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk14
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk14
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk15
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk15
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk16
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk16
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk17
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk17
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk18
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk18
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk19
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk19
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk20
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk20
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk21
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk21
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk22
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk22
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk23
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk23
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk24
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk24
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk25
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk25
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk26
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk26
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk27
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk27
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk28
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk28
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk29
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk29
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk30
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk30
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk31
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk31
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk32
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk32
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk33
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk33
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk34
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk34
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk35
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk35
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk36
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk36
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk37
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk37
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk38
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk38
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk39
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk39
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk40
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk40
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk41
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk41
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk42
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk42
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk43
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk43
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk44
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk44
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk45
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk45
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk46
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk46
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk47
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk47
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk48
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk48
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk49
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk49
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk50
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk50
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk51
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk51
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk52
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk52
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk53
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk53
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk54
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk54
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk55
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk55
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk56
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk56
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk57
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk57
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk58
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk58
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk59
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk59
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk60
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk60
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk61
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk61
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk62
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk62
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionChunk63
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaChunk63
#print axioms SFT.Physics.GrandLockGrammar.sourceDecisionMatchesCriteria
#print axioms SFT.Physics.GrandLockGrammar.uniqueCriteriaSurvivor
#print axioms SFT.Physics.GrandLockGrammar.uniqueSurvivor
#print axioms SFT.Physics.GrandLockGrammar.survivorAccepted
#print axioms SFT.Physics.GrandLockGrammar.ExactCriteria
#print axioms SFT.Physics.GrandLockGrammar.acceptanceIffExactCriteria
#print axioms SFT.Physics.GrandLockGrammar.ownership_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.receipt_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.registration_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.dependency_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.root_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.values_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.perturbation_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.invariants_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.identity_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.empirical_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.extension_rejected_rejected
#print axioms SFT.Physics.GrandLockGrammar.rule_rejected_rejected
#print axioms SFT.Physics.GrandLockEntryEvidence.witnessRecords
#print axioms SFT.Physics.GrandLockEntryEvidence.claimId
#print axioms SFT.Physics.GrandLockEntryEvidence.dependencies
#print axioms SFT.Physics.GrandLockEntryEvidence.candidateRecord
#print axioms SFT.Physics.GrandLockEntryEvidence.completenessRecord
#print axioms SFT.Physics.GrandLockEntryEvidence.registrationData
#print axioms SFT.Physics.GrandLockEntryEvidence.registration
#print axioms SFT.Physics.GrandLockEntryEvidence.generatedCandidateData
#print axioms SFT.Physics.GrandLockEntryEvidence.censusData
#print axioms SFT.Physics.GrandLockEntryEvidence.census
#print axioms SFT.Physics.GrandLockEntryEvidence.decisionData
#print axioms SFT.Physics.GrandLockEntryEvidence.decideCandidate
#print axioms SFT.Physics.GrandLockEntryEvidence.closureValue
#print axioms SFT.Physics.GrandLockEntryEvidence.closureData
#print axioms SFT.Physics.GrandLockEntryEvidence.closure
#print axioms SFT.Physics.GrandLockEntryEvidence.control
#print axioms SFT.Physics.GrandLockEntryEvidence.exclusions
#print axioms SFT.Physics.GrandLockEntryEvidence.controls
#print axioms SFT.Physics.GrandLockEntryEvidence.runControls
#print axioms SFT.Physics.GrandLockEntryEvidence.registrationNoAxioms
#print axioms SFT.Physics.GrandLockEntryEvidence.registrationNoFreeParameters
#print axioms SFT.Physics.GrandLockEntryEvidence.decisionPreservesSurvival
#print axioms SFT.Physics.GrandLockObservationWitnesses.sourceWitnessProjection
#print axioms SFT.Physics.GrandLockObservationWitnesses.Witness
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness0
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness0Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness1
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness1Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness2
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness2Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness3
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness3Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness4
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness4Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness5
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness5Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness6
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness6Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness7
#print axioms SFT.Physics.GrandLockObservationWitnesses.witness7Passed
#print axioms SFT.Physics.GrandLockObservationWitnesses.witnesses
#print axioms SFT.Physics.GrandLockObservationWitnesses.allWitnessesPass
#print axioms SFT.Physics.GrandLockObservationGrammar.carrierName
#print axioms SFT.Physics.GrandLockObservationGrammar.relationName
#print axioms SFT.Physics.GrandLockObservationGrammar.provenanceName
#print axioms SFT.Physics.GrandLockObservationGrammar.predictionName
#print axioms SFT.Physics.GrandLockObservationGrammar.recordName
#print axioms SFT.Physics.GrandLockObservationGrammar.rowsName
#print axioms SFT.Physics.GrandLockObservationGrammar.generalityName
#print axioms SFT.Physics.GrandLockObservationGrammar.extensionName
#print axioms SFT.Physics.GrandLockObservationGrammar.Candidate
#print axioms SFT.Physics.GrandLockObservationGrammar.sourceFields
#print axioms SFT.Physics.GrandLockObservationGrammar.candidateId
#print axioms SFT.Physics.GrandLockObservationGrammar.exactForm
#print axioms SFT.Physics.GrandLockObservationGrammar.survivorId
#print axioms SFT.Physics.GrandLockObservationGrammar.survives
#print axioms SFT.Physics.GrandLockObservationGrammar.criteriaDecision
#print axioms SFT.Physics.GrandLockObservationGrammar.decisionReason
#print axioms SFT.Physics.GrandLockObservationGrammar.generationRule
#print axioms SFT.Physics.GrandLockObservationGrammar.grammarBoundary
#print axioms SFT.Physics.GrandLockObservationGrammar.candidates
#print axioms SFT.Physics.GrandLockObservationGrammar.survivor
#print axioms SFT.Physics.GrandLockObservationGrammar.generatedCardinality
#print axioms SFT.Physics.GrandLockObservationGrammar.candidatesComplete
#print axioms SFT.Physics.GrandLockObservationGrammar.sourceDecisionMatchesCriteria
#print axioms SFT.Physics.GrandLockObservationGrammar.uniqueCriteriaSurvivor
#print axioms SFT.Physics.GrandLockObservationGrammar.uniqueSurvivor
#print axioms SFT.Physics.GrandLockObservationGrammar.survivorAccepted
#print axioms SFT.Physics.GrandLockObservationGrammar.ExactCriteria
#print axioms SFT.Physics.GrandLockObservationGrammar.acceptanceIffExactCriteria
#print axioms SFT.Physics.GrandLockObservationGrammar.carrier_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.relation_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.provenance_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.prediction_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.record_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.rows_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.generality_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationGrammar.extension_rejected_rejected
#print axioms SFT.Physics.GrandLockObservationEvidence.witnesses
#print axioms SFT.Physics.GrandLockObservationEvidence.claimId
#print axioms SFT.Physics.GrandLockObservationEvidence.dependencies
#print axioms SFT.Physics.GrandLockObservationEvidence.candidateRecord
#print axioms SFT.Physics.GrandLockObservationEvidence.completenessRecord
#print axioms SFT.Physics.GrandLockObservationEvidence.registrationData
#print axioms SFT.Physics.GrandLockObservationEvidence.registration
#print axioms SFT.Physics.GrandLockObservationEvidence.generatedCandidateData
#print axioms SFT.Physics.GrandLockObservationEvidence.censusData
#print axioms SFT.Physics.GrandLockObservationEvidence.census
#print axioms SFT.Physics.GrandLockObservationEvidence.decisionData
#print axioms SFT.Physics.GrandLockObservationEvidence.decideCandidate
#print axioms SFT.Physics.GrandLockObservationEvidence.closureValue
#print axioms SFT.Physics.GrandLockObservationEvidence.exclusions
#print axioms SFT.Physics.GrandLockObservationEvidence.closureData
#print axioms SFT.Physics.GrandLockObservationEvidence.closure
#print axioms SFT.Physics.GrandLockObservationEvidence.control
#print axioms SFT.Physics.GrandLockObservationEvidence.runControls
#print axioms SFT.Physics.GrandLockObservationEvidence.registrationNoAxioms
#print axioms SFT.Physics.GrandLockObservationEvidence.registrationNoFreeParameters
#print axioms SFT.Physics.GrandLockObservationEvidence.decisionSurvival
#print axioms SFT.Physics.GrandLockObservationExperiment.labelValue
#print axioms SFT.Physics.GrandLockObservationExperiment.nonblank
#print axioms SFT.Physics.GrandLockObservationExperiment.claimId
#print axioms SFT.Physics.GrandLockObservationExperiment.experimentId
#print axioms SFT.Physics.GrandLockObservationExperiment.expectedLabel
#print axioms SFT.Physics.GrandLockObservationExperiment.frozenRelation
#print axioms SFT.Physics.GrandLockObservationExperiment.sourcePath
#print axioms SFT.Physics.GrandLockObservationExperiment.snapshotHash
#print axioms SFT.Physics.GrandLockObservationExperiment.falsification
#print axioms SFT.Physics.GrandLockObservationExperiment.program
#print axioms SFT.Physics.GrandLockObservationExperiment.programValue
#print axioms SFT.Physics.GrandLockObservationExperiment.programDocument
#print axioms SFT.Physics.GrandLockObservationExperiment.targetRows
#print axioms SFT.Physics.GrandLockObservationExperiment.registration
#print axioms SFT.Physics.GrandLockObservationExperiment.registrationHash
#print axioms SFT.Physics.GrandLockObservationExperiment.sourceMatches
#print axioms SFT.Physics.GrandLockObservationExperiment.checkSource
#print axioms SFT.Physics.GrandLockObservationExperiment.envelope
#print axioms SFT.Physics.GrandLockObservationExperiment.targets
#print axioms SFT.Physics.GrandLockObservationExperiment.targetsValue
#print axioms SFT.Physics.GrandLockObservationExperiment.completeTargetCount
#print axioms SFT.Physics.GrandLockObservationExperiment.completeTargetLabels
#print axioms SFT.Physics.GrandLockObservationExperiment.changedSourceRejected
#print axioms SFT.Physics.GrandLockObservationExperiment.specDependencies
#print axioms SFT.Physics.GrandLockObservationExperiment.specDimensions
#print axioms SFT.Physics.GrandLockObservationExperiment.uniqueNames
#print axioms SFT.Physics.GrandLockObservationExperiment.specWitnesses
#print axioms SFT.Physics.GrandLockObservationExperiment.validateSpec
#print axioms SFT.Physics.GrandLockObservationExperiment.specWitnessesPassed
#print axioms SFT.Physics.GrandLockObservationExperiment.registeredSpecValid
#print axioms SFT.Physics.GrandLockObservationExperiment.sourceMatchesOriginal
#print axioms SFT.Physics.GrandLockObservationBaseValidation.inputValues
#print axioms SFT.Physics.GrandLockObservationBaseValidation.sealPrediction
#print axioms SFT.Physics.GrandLockObservationBaseValidation.programFields
#print axioms SFT.Physics.GrandLockObservationBaseValidation.observation
#print axioms SFT.Physics.GrandLockObservationBaseValidation.certificate
#print axioms SFT.Physics.GrandLockObservationBaseValidation.isolation
#print axioms SFT.Physics.GrandLockObservationBaseValidation.custodyCertificate
#print axioms SFT.Physics.GrandLockObservationBaseValidation.receipt
#print axioms SFT.Physics.GrandLockObservationBaseValidation.Validation
#print axioms SFT.Physics.GrandLockObservationBaseValidation.validate
#print axioms SFT.Physics.GrandLockObservationBaseValidation.resealRejected
#print axioms SFT.Physics.GrandLockObservationValidation.replaceField
#print axioms SFT.Physics.GrandLockObservationValidation.missingRow
#print axioms SFT.Physics.GrandLockObservationValidation.missingAdverse
#print axioms SFT.Physics.GrandLockObservationValidation.falseLegacy
#print axioms SFT.Physics.GrandLockObservationValidation.selector
#print axioms SFT.Physics.GrandLockObservationValidation.allChecks
#print axioms SFT.Physics.GrandLockObservationValidation.validate
#print axioms SFT.Physics.GrandLockObservationAnalysis.sourceHash
#print axioms SFT.Physics.GrandLockObservationAnalysis.sourceRecord
#print axioms SFT.Physics.GrandLockObservationAnalysis.setEqual
#print axioms SFT.Physics.GrandLockObservationAnalysis.uniqueVector
#print axioms SFT.Physics.GrandLockObservationAnalysis.hashesRetained
#print axioms SFT.Physics.GrandLockObservationAnalysis.measurementsRetained
#print axioms SFT.Physics.GrandLockObservationAnalysis.legacyExact
#print axioms SFT.Physics.GrandLockObservationAnalysis.adverseExact
#print axioms SFT.Physics.GrandLockObservationAnalysis.sourcesExact
#print axioms SFT.Physics.GrandLockObservationAnalysis.boundaryExact
#print axioms SFT.Physics.GrandLockObservationAnalysis.receiptBound
#print axioms SFT.Physics.GrandLockObservationAnalysis.certificateFields
#print axioms SFT.Physics.GrandLockObservationAnalysis.recordCertificate
#print axioms SFT.Physics.GrandLockObservationInputProofs.missingRowBound
#print axioms SFT.Physics.GrandLockObservationInputProofs.missingAdverseBound
#print axioms SFT.Physics.GrandLockObservationInputProofs.selectorBound
#print axioms SFT.Physics.GrandLockObservationInputProofs.falseLegacyBound
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.originalComplete
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRowExtraction
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_uniqueVector
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_hashesRetained
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_measurementsRetained
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRowComplete
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverseTarget
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_rows
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_legacy
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_adverse
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_physics
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_sources
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_boundary
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_empiricalCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_sourceCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_field_formal
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_parse_adverse
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverseExtraction
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverse_adverseExact
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingAdverseComplete
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacyExtraction
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_measurementsRetained
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_legacyExact
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacyComplete
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_boundary
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selectorTarget
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_rows
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_legacy
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_adverse
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_physics
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_sources
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_boundary
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_empiricalCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_sourceCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_field_formal
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selectorExtraction
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selector_boundaryExact
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.selectorComplete
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.sourceMapTail
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.originalRowsCons
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.originalIdsCons
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.originalMeasurementsCons
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.sourceMapIgnore
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.assembleRecord
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRowTarget
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_rows
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_legacy
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_adverse
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_physics
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_sources
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_boundary
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_empiricalCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_sourceCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_field_formal
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_parse_ids
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_parse_hashes
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_parse_measurements
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.missingRow_parse_legacyRows
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_measurements
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacyTarget
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_rows
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_legacy
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_adverse
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_physics
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_sources
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_boundary
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_empiricalCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_sourceCount
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_field_formal
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_parse_legacy
#print axioms SFT.Physics.GrandLockObservationAnalysisProofs.falseLegacy_parse_measurements
#print axioms SFT.Physics.GrandLockVector.generatorProbeVector
#print axioms SFT.Physics.GrandLockProbe.sourceProbeWithHeld
#print axioms SFT.Physics.GrandLockProbe.heldValuesEqual
#print axioms SFT.Physics.GrandLockProbe.heldProbe
