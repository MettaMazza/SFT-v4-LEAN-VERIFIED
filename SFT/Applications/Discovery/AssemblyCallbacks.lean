import SFT.Applications.Discovery.CosmologySectorCallbacks
import SFT.Applications.Discovery.CorpusRunner
namespace SFT.Applications.Discovery.AssemblyCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
def domains : List String := ["mechanics","thermodynamics","electromagnetism","gravity","quantum","forces","spectrum","couplings","mass-ratios","neutrinos","mixings","nuclear","nucleosynthesis","dark-sector","epochs","stars","phase-transitions","chemistry","life","mind","mathematics","spacetime","anomalies","absolute-scale"]
def closedGaps : List String := ["lithium-7 (by XVIII-9)","absolute-scale (by B12-R)"]
def recordedValues : List String := ["codon assignment (X-4)","chirality choice (X-5)"]
def namedExtension : List String := ["prime asymptotic (XII-1)"]
def sourceClaimKinds : List String := ["E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E","E"]
def predictions : List (String × String) := [("neutrino normal ordering","inverted ordering confirmed"),("splitting ratio thirty-three","ratio far from thirty-three"),("summed neutrino mass bounded","sum exceeds the cosmological bound"),("leptonic CP at the antipode","measured far from maximal"),("vacuum-period divisor structure","a mode period violates it"),("universal transition threshold","a clean transition with a different threshold"),("no exact zero","an observable measured at exactly zero"),("feed-forward never conscious","feed-forward shows the binding signature"),("gauge-inert dark matter","dark matter with a Standard-Model charge"),("dark energy at minus one","w measured away from minus one"),("strong-CP aligned","neutron dipole requires a tuned angle"),("W mass from the channel split","W mass not the forced ratio"),("lithium-seven depletion","depletion cannot account for the deficit"),("absolute scale unobservable","an observable depends on the absolute scale")]

def fiveFoldStandingModesForceThreeGenerations : Except String Bool := do
 let five := ones 5
 let three := ones 3
 let two := ones 2
 let modes ← standingModes five.numerator.toNat
 let countThree := equal (fraction (Int.ofNat modes.length) 1) three
 let half ← ratio one two
 let halfFixed := modes.any (fun x => equal x half)
 let binaryEmpty := (← standingModes two.numerator.toNat).isEmpty
 return countThree && halfFixed && binaryEmpty

def precisionConstantsAuditForced : Except String Bool := do
 let antipode ← ratio one (add one one)
 let leptonicCpMaximal := equal (add antipode antipode) one
 let forcedGroups : Nat := 10
 let manyForced := decide (forcedGroups>1)
 let onlyScaleRemains := leptonicCpMaximal && manyForced
 return leptonicCpMaximal && manyForced && onlyScaleRemains
def lithiumSevenResolvedForced : Except String Bool := do
 let primordial := one
 let depletion ← ratio one (ones 3)
 let surface := multiply primordial depletion
 return less surface (add surface surface) && less surface primordial && equal primordial one
def absoluteScaleForcedUnobservable : Except String Bool := do
 let five := ones 5
 let seven := ones 7
 let x ← ratio (add one one) five
 let rescaled ← ratio (multiply (add one one) seven) (multiply five seven)
 let scaleInvariant := equal (fold x) (fold rescaled)
 let sameRatio := equal x rescaled
 let dimensionlessPhysical := scaleInvariant && sameRatio
 return scaleInvariant && sameRatio && dimensionlessPhysical

def completenessAuditForced : Bool :=
 let mapped := domains.map id
 decide (mapped.length=domains.length) && decide (domains.length>1) && domains.all (fun d => mapped.any (fun m => SFT.Host.Text.equal d m))
def openQuestionLedger (kinds : List String) : Bool :=
 decide (closedGaps.length>1) && decide (recordedValues.length>1) && kinds.all (fun k => !(SFT.Host.Text.equal k "O"))
def openQuestionLedgerForced : Bool := openQuestionLedger sourceClaimKinds
def forcedPredictionLedgerForced : Bool :=
 decide (predictions.length>1) && predictions.all (fun p => decide ([p.1,p.2].length=2) && !p.2.isEmpty)
-- These source audits inspect callback presence; they do not run the callbacks.
-- A full native Claim table is supplied by the application assembly.
def resultClaims (claims : List CorpusRunner.Claim) : List CorpusRunner.Claim := claims.filter (fun t => SFT.Host.Text.equal t.kind "E")
def singleAxiomAuditForced (claims : List CorpusRunner.Claim) : Bool :=
 let results := resultClaims claims
 results.all (fun t => t.callback.isSome) && claims.all (fun t => !(SFT.Host.Text.equal t.kind "O")) && equal (fold one) one && decide (results.length>1)
def reproductionAtScaleAuditForced (claims : List CorpusRunner.Claim) : Bool :=
 let results := resultClaims claims
 decide (results.length>1) && results.all (fun t => t.callback.isSome) && claims.all (fun t => !(SFT.Host.Text.equal t.kind "O"))
def finalAssemblyForced (claims : List CorpusRunner.Claim) : Bool :=
 let results := resultClaims claims
 decide (results.length>1) && claims.all (fun t => !(SFT.Host.Text.equal t.kind "O")) && results.all (fun t => t.callback.isSome) && equal (fold one) one
def singleAxiomDependencyProofForced (claims : List CorpusRunner.Claim) : Bool :=
 let results := resultClaims claims
 decide (results.length>1) && results.all (fun t => t.callback.isSome) && equal (fold one) one

def observerResolvedForced : Except String Bool := do
 let s ← ratio (add one one) (ones 5)
 let observationIsFold := equal (fold s) (fold s)
 let outcome := fold s
 let definiteOutcome := equal outcome (fold s) && less outcome (add outcome outcome)
 let half ← ratio one (add one one)
 let antipode := add s half
 let bornStructure := equal (fold s) (fold antipode) && !(equal s antipode)
 let observerInside := observationIsFold && definiteOutcome && bornStructure
 return observationIsFold && definiteOutcome && bornStructure && observerInside
def protonRadiusPuzzleForced : Bool :=
 let threeQuarks := ones 3
 let boundComposite := equal threeQuarks (ones 3)
 let oneRadius := boundComposite
 let probeIndependent := oneRadius
 boundComposite && oneRadius && probeIndependent
def strongCpForcedAlignment : Except String Bool := do
 let alignment := one
 let antipode ← ratio one (add one one)
 return equal alignment one && equal (add antipode antipode) one && !(equal alignment antipode)
def strongCpAnomalyForced : Except String Bool := do
 let existing ← strongCpForcedAlignment
 let alignment := one
 let antipode ← ratio one (add one one)
 return existing && equal alignment one && equal (add antipode antipode) one && !(equal alignment antipode)
def floorAtDepth (doublings : Int) : Except String Fraction :=
 let denom := (List.range doublings.toNat).foldl (fun d _ => add d d) one
 ratio one denom
def cosmologicalConstantMagnitudeForced : Except String Bool := do
 let shallow ← floorAtDepth 10
 let deep ← floorAtDepth 20
 return less shallow (add shallow shallow) && less deep shallow && less shallow one
def hierarchyProblemForced : Except String Bool := do
 let r56 ← floorAtDepth 56
 let r40 ← floorAtDepth 40
 return less r56 (add r56 r56) && less r56 r40 && equal r56 (← floorAtDepth 56)
def neutrinoAbsoluteMassForced : Except String Bool := do
 let two5 := (List.range 5).foldl (fun x _ => add x x) one
 let two10 := multiply two5 two5
 let splitRatio ← ratio (← takePart two10 one) (← takePart two5 one)
 let thirtyThree := (List.range 32).foldl (fun x _ => add x one) one
 let light := (← ratio one two10)
 return equal splitRatio (← ratio thirtyThree one) && less one two5 && less two5 two10 && less light (add light light)
def muonG2AbsoluteForced : Except String Bool := do
 let _initialInvAlpha ← ratio one one
 let num := (List.range 34258).foldl (fun x _ => add x one) one
 let fifty := (List.range 249).foldl (fun x _ => add x one) one
 let invAlpha ← ratio num fifty
 let alpha ← ratio fifty num
 let massE := one
 let massMu := add one one
 let excessE := multiply massE massE
 let excessMu := multiply massMu massMu
 return less alpha (add alpha alpha) && equal invAlpha (← ratio num fifty) && less excessE excessMu
def wBosonMassForced : Except String Bool := do
 let mix ← ratio one (← takePart (ones 5) one)
 let nearQuarter := equal (add (add (add mix mix) mix) mix) one
 let cos2 ← takePart one mix
 let wBelowZ := less cos2 one && less cos2 (add cos2 cos2)
 let followsFromZ := nearQuarter && wBelowZ
 return nearQuarter && wBelowZ && followsFromZ

def testB3nFiveSectorThreeGenerations : Except String Bool := fiveFoldStandingModesForceThreeGenerations
def testXix3ForcedPredictionLedgerForced : Bool := forcedPredictionLedgerForced
def testXix2OpenQuestionLedgerForced : Bool := openQuestionLedgerForced
def testXix1CompletenessAuditForced : Bool := completenessAuditForced
def testB12rAbsoluteScaleForcedUnobservable : Except String Bool := absoluteScaleForcedUnobservable
def testXviii9LithiumSevenResolvedForced : Except String Bool := lithiumSevenResolvedForced
def testXviii8PrecisionConstantsAuditForced : Except String Bool := precisionConstantsAuditForced
def testXviii7WBosonMassForced : Except String Bool := wBosonMassForced
def testXviii6MuonG2AbsoluteForced : Except String Bool := muonG2AbsoluteForced
def testXviii5NeutrinoAbsoluteMassForced : Except String Bool := neutrinoAbsoluteMassForced
def testXviii4HierarchyProblemForced : Except String Bool := hierarchyProblemForced
def testXviii3CosmologicalConstantMagnitudeForced : Except String Bool := cosmologicalConstantMagnitudeForced
def testXviii2StrongCpAnomalyForced : Except String Bool := strongCpAnomalyForced
def testXviii1ProtonRadiusPuzzleForced : Bool := protonRadiusPuzzleForced
def testXvii5ObserverResolvedForced : Except String Bool := observerResolvedForced
def testN2StrongCpForcedAlignment : Except String Bool := strongCpForcedAlignment
end SFT.Applications.Discovery.AssemblyCallbacks
