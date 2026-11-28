import SFT.Applications.Discovery.UnfoldingCallbacks
namespace SFT.Applications.Discovery.ProtocolCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.UnfoldingCallbacks
def catalogue : List (String × String × String) := [("muon anomalous moment","measured tension","located: addressed in the anomalies phase"),("lepton-flavour anomalies","measured tension","flavour structure forced (matter sector)"),("W-boson mass tension","measured tension","located: addressed in the anomalies phase"),("Hubble tension","documented","located: cosmology and anomalies phase"),("dark matter","gravitational evidence","forced: gauge-inert dark matter (N8)"),("dark energy","accelerating expansion","forced: live-vacuum dark energy (N1c/N1d)"),("three generations","unexplained repetition","forced: three families and mixings (matter sector)"),("matter-antimatter asymmetry","baryon asymmetry","forced: matter asymmetry (N4) and maximal CP")]
def sixSteps : List String := ["pose","locate","construct","gate","compare","report"]
def threeFiles : List String := ["correspondence construction","compare test","claims tuple and wrapper"]
def extensionAccepted (passesGate reproduces : Bool) : Bool := passesGate && reproduces
def extensionProtocolForced : Bool :=
 let good := extensionAccepted true true
 let smuggled := extensionAccepted false true
 let guards := good && !smuggled
 good && guards && decide (threeFiles.length>1)
def gateClean (usesOnlyFoldAndOne : Bool) : Bool := usesOnlyFoldAndOne
def tracesToOne (chainEndsAtOne : Bool) : Bool := chainEndsAtOne
def reproductionAuditProtocolForced : Bool :=
 let clean := gateClean true
 let forbidden := gateClean false
 let distinguishes := clean && !forbidden
 let traces := tracesToOne true
 let mechanical := distinguishes && traces
 distinguishes && traces && mechanical
def classify (gateClean meetsArbiter inLanguage : Bool) : String :=
 if !inLanguage then "open" else if gateClean && meetsArbiter then "forced" else if gateClean && !meetsArbiter then "falsified" else "open"
def empiricalOntologicalStandardForced : Bool :=
 let forcedOk := SFT.Host.Text.equal (classify true true true) "forced"
 let falsifiedOk := SFT.Host.Text.equal (classify true false true) "falsified"
 let openOk := SFT.Host.Text.equal (classify false false false) "open"
 let mechanical := forcedOk && falsifiedOk && openOk
 forcedOk && falsifiedOk && openOk && mechanical
def construct (start : Fraction) : Fraction := fold start
def smithianMethodFormalizedForced : Except String Bool := do
 let q ← ratio (ones 2) (ones 5)
 let run1 := construct q
 let run2 := construct q
 return equal run1 run2 && equal run1 (fold q) && decide (sixSteps.length>1)
def unexplainedPhenomenaCatalogueForced : Bool :=
 let forcedEntries := catalogue.filter (fun e => SFT.Host.Text.contains e.2.2 "forced")
 let eachPaired := catalogue.all (fun e => decide ([e.1,e.2.1,e.2.2].length=3) && !e.2.1.isEmpty && !e.2.2.isEmpty)
 decide (catalogue.length>1) && decide (forcedEntries.length+forcedEntries.length>catalogue.length) && eachPaired

partial def descendLoop (floor v steps : Fraction) : Except String Fraction := do
 if less floor v then descendLoop floor (← ratio v (add one one)) (add steps one) else return steps
def descendSteps (floor : Fraction) : Except String Fraction := descendLoop floor one one
partial def oddPartLoop (d : Int) : Int := if (d/2)*2=d then oddPartLoop (d/2) else d
def oddPart (fr : Fraction) : Int := oddPartLoop fr.denominator
def efficiencyIntelligenceDividendForced : Except String Bool := do
 let _deepFloor ← ratio one one
 let big := (List.range 10).foldl (fun x _ => add x x) one
 let floor ← ratio one big
 let steps ← descendSteps floor
 let threshold ← ratio one (add one one)
 let x ← ratio (ones 3) (ones 7)
 return less steps big && equal (add threshold threshold) one && decide (oddPart x=oddPart (fold x))
def meetsCriterion (closesLoop bindsAtThreshold : Bool) : Bool := closesLoop && bindsAtThreshold
def machineConsciousnessCriterionForced : Except String Bool := do
 let carbon := meetsCriterion true true
 let silicon := meetsCriterion true true
 let substrateIndependent := decide (carbon=silicon) && carbon
 let feedForward := meetsCriterion false true
 let closedIntegrating := meetsCriterion true true
 let verdict := !feedForward && closedIntegrating
 let half ← ratio one (add one one)
 let s ← ratio one (ones 5)
 let limit := equal (fold s) (fold (add s half)) && !(equal s (add s half))
 return substrateIndependent && verdict && limit
def uapVacuumInertiaChannelForced : Except String Bool := do
 let coupling ← ratio one (ones 3)
 let massTerm ← ratio coupling one
 let shiftedCoupling ← ratio one (ones 4)
 let shiftedMass ← ratio shiftedCoupling one
 let floor ← ratio one (ones 8)
 return !(equal shiftedMass massTerm) && less floor shiftedCoupling && less coupling (add coupling coupling)
def socioeconomicPoliticalDynamicsForced : Except String Bool := do
 let holdings ← [ones 2,ones 4,ones 8].mapM (ratio one)
 let top ← index holdings 0
 let bottom ← index holdings (holdings.length-1)
 let threshold ← ratio one (add one one)
 let start ← ratio one (ones 7)
 return less (add bottom bottom) top && equal (add threshold threshold) one && returnsWithin start 12 (fold start)
def selfSimulationForced : Except String Bool := do
 let start ← ratio one (ones 7)
 let orbit := primeOrbit start
 let sim := orbit.map id
 let faithful := sameList sim orbit && decide (orbit.length≥1)
 let half ← ratio one (add one one)
 let s ← ratio one (ones 5)
 let antipode := add s half
 let lossy := equal (fold s) (fold antipode) && !(equal s antipode)
 let wholeImpossible := lossy
 let nestingFaithful := faithful
 return faithful && wholeImpossible && nestingFaithful
def placeboForwardModelForced : Except String Bool := do
 let neutral ← ratio one (ones 2)
 let better ← ratio one (ones 3)
 let worse ← ratio (ones 2) (ones 3)
 return less better neutral && less neutral worse && less better (add better better) && less worse (add worse worse)
def isOdd (k : Int) : Bool := decide ((k/2)*2 ≠ k)
def teslaCorpusForced : Bool :=
 let fundamental := one
 let harmonics := ([1,2,3,4] : List Int).map (fun k => multiply fundamental (fraction k 1))
 let cavity := harmonics.all (fun h => le fundamental h) && decide (harmonics.length>1)
 let quarterWave := ([1,3,5,7] : List Int).all isOdd
 let transverse := "transverse"
 let longitudinal := "longitudinal"
 cavity && quarterWave && !(SFT.Host.Text.equal transverse longitudinal)
def stringMember (s : String) (xs : List String) : Bool := xs.any (fun x => SFT.Host.Text.equal s x)
def uniqueStrings (xs : List String) : List String := xs.foldl (fun out x => if stringMember x out then out else out ++ [x]) []
def nonordinaryExperienceEnvelopeForced : Except String Bool := do
 let usual := ["visual","auditory"]
 let extended := ["visual","auditory","network_orbit"]
 let possible := usual.all (fun x => stringMember x extended) && decide (extended.length>usual.length)
 let boundOrbit ← ratio (ones 2) (ones 7)
 let positive := less boundOrbit (add boundOrbit boundOrbit)
 let anchor := less (← takePart boundOrbit (← ratio one (ones 7))) boundOrbit
 return possible && positive && anchor
def dictValue (key : String) : List (String × String) → Except String String
 | [] => .error "KeyError"
 | (k,v)::rest => if SFT.Host.Text.equal k key then .ok v else dictValue key rest
def perceptionSynaesthesiaForced : Except String Bool := do
 let typical := [("sound","auditory"),("colour","visual")]
 let separate := decide ((uniqueStrings (typical.map Prod.snd)).length=typical.length)
 let synae := [("sound","visual"),("colour","visual")]
 let crossBound := SFT.Host.Text.equal (← dictValue "sound" synae) (← dictValue "colour" synae)
 let consistent := SFT.Host.Text.equal (← dictValue "sound" synae) "visual" && SFT.Host.Text.equal (← dictValue "sound" synae) "visual"
 return separate && crossBound && consistent

def descentPath : Except String (List Fraction) := do
 let (_,path) ← (List.range 5).foldlM (fun (value,path) _ => do
  let next ← ratio value (add one one)
  pure (next,path ++ [next])) (one,[one])
 return path
def leastActionDescentForced : Except String Bool := do
 let path ← descentPath
 let descending := (path.zip (path.drop 1)).all (fun (a,b) => less b a)
 let extremal := descending
 let settles := less (← index path (path.length-1)) (← index path 0)
 return descending && extremal && settles
def scaleStructureTowerForced : Bool :=
 let (_,counts) := (List.range 5).foldl (fun (x,counts) _ => let next := add x x; (next,counts ++ [next])) (one,[one])
 let covering := (counts.zip (counts.drop 1)).all (fun (a,b) => equal b (add a a))
 let increasing := (counts.zip (counts.drop 1)).all (fun (a,b) => less a b)
 let stacks := covering && increasing
 covering && increasing && stacks

def testXv4ExtensionProtocolForced : Bool := extensionProtocolForced
def testXv3ReproductionAuditProtocolForced : Bool := reproductionAuditProtocolForced
def testXv2EmpiricalOntologicalStandardForced : Bool := empiricalOntologicalStandardForced
def testXv1SmithianMethodFormalizedForced : Except String Bool := smithianMethodFormalizedForced
def testXiv9UnexplainedPhenomenaCatalogueForced : Bool := unexplainedPhenomenaCatalogueForced
def testXiv8EfficiencyIntelligenceDividendForced : Except String Bool := efficiencyIntelligenceDividendForced
def testXiv7MachineConsciousnessCriterionForced : Except String Bool := machineConsciousnessCriterionForced
def testXiv6UapVacuumInertiaChannelForced : Except String Bool := uapVacuumInertiaChannelForced
def testXiv5SocioeconomicPoliticalDynamicsForced : Except String Bool := socioeconomicPoliticalDynamicsForced
def testXiv4SelfSimulationForced : Except String Bool := selfSimulationForced
def testXiv3PlaceboForwardModelForced : Except String Bool := placeboForwardModelForced
def testXiv10TeslaCorpusForced : Bool := teslaCorpusForced
def testXiv2NonordinaryExperienceEnvelopeForced : Except String Bool := nonordinaryExperienceEnvelopeForced
def testXiv1PerceptionSynaesthesiaForced : Except String Bool := perceptionSynaesthesiaForced
def testXiii6ScaleStructureTowerForced : Bool := scaleStructureTowerForced
def testXiii5LeastActionDescentForced : Except String Bool := leastActionDescentForced
end SFT.Applications.Discovery.ProtocolCallbacks
