import SFT.Applications.Discovery.ProtocolCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ProtocolCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testXv4ExtensionProtocolForced" testXv4ExtensionProtocolForced
 require "testXv3ReproductionAuditProtocolForced" testXv3ReproductionAuditProtocolForced
 require "testXv2EmpiricalOntologicalStandardForced" testXv2EmpiricalOntologicalStandardForced
 require "testXv1SmithianMethodFormalizedForced" (← lift testXv1SmithianMethodFormalizedForced)
 require "testXiv9UnexplainedPhenomenaCatalogueForced" testXiv9UnexplainedPhenomenaCatalogueForced
 require "testXiv8EfficiencyIntelligenceDividendForced" (← lift testXiv8EfficiencyIntelligenceDividendForced)
 require "testXiv7MachineConsciousnessCriterionForced" (← lift testXiv7MachineConsciousnessCriterionForced)
 require "testXiv6UapVacuumInertiaChannelForced" (← lift testXiv6UapVacuumInertiaChannelForced)
 require "testXiv5SocioeconomicPoliticalDynamicsForced" (← lift testXiv5SocioeconomicPoliticalDynamicsForced)
 require "testXiv4SelfSimulationForced" (← lift testXiv4SelfSimulationForced)
 require "testXiv3PlaceboForwardModelForced" (← lift testXiv3PlaceboForwardModelForced)
 require "testXiv10TeslaCorpusForced" testXiv10TeslaCorpusForced
 require "testXiv2NonordinaryExperienceEnvelopeForced" (← lift testXiv2NonordinaryExperienceEnvelopeForced)
 require "testXiv1PerceptionSynaesthesiaForced" (← lift testXiv1PerceptionSynaesthesiaForced)
 require "testXiii6ScaleStructureTowerForced" testXiii6ScaleStructureTowerForced
 require "testXiii5LeastActionDescentForced" (← lift testXiii5LeastActionDescentForced)
 require "classification full truth table" (SFT.Host.Text.equal (classify false false false) "open" && SFT.Host.Text.equal (classify false false true) "open" && SFT.Host.Text.equal (classify false true false) "open" && SFT.Host.Text.equal (classify false true true) "open" && SFT.Host.Text.equal (classify true false false) "open" && SFT.Host.Text.equal (classify true false true) "falsified" && SFT.Host.Text.equal (classify true true false) "open" && SFT.Host.Text.equal (classify true true true) "forced")
 require "extension rejects failure of either input" (!(extensionAccepted false false) && !(extensionAccepted false true) && !(extensionAccepted true false) && extensionAccepted true true)
 require "criterion retains complete conjunction table" (!(meetsCriterion false false) && !(meetsCriterion false true) && !(meetsCriterion true false) && meetsCriterion true true)
 require "source descent counts initial step" (equal (← lift (descendSteps (fraction 1 1024))) (fraction 11 1))
 require "descent floor One returns initial count" (equal (← lift (descendSteps one)) one)
 require "descent floor above One retains initial count" (equal (← lift (descendSteps (fraction 2 1))) one)
 require "denominator odd-part retains seven" (decide (oddPart (fraction 3 7)=7))
 require "denominator odd-part removes two factors" (decide (oddPart (fraction 1 28)=7))
 require "denominator odd-part of power two is One" (decide (oddPart (fraction 1 1024)=1))
 require "descent original path exactly retained" (sameList (← lift descentPath) [one,half,fraction 1 4,fraction 1 8,fraction 1 16,fraction 1 32])
 require "dictionary missing key preserves error" (match dictValue "x" [("a","b")] with | .error _ => true | .ok _ => false)
 require "set values deduplicate" (decide ((uniqueStrings ["visual","visual","auditory"]).length=2))
 require "quarter-wave odd test rejects even input" (isOdd 1 && isOdd 3 && !isOdd 2 && !isOdd 0)
 require "catalogue retains five forced-text rows" (decide ((catalogue.filter (fun e => SFT.Host.Text.contains e.2.2 "forced")).length=5))
 IO.FS.writeFile "work/protocol_catalogue1616.tsv" (append (intercalate "\n" (catalogue.map (fun (a,b,c) => intercalate "\t" [a,b,c]))) "\n")
 IO.FS.writeFile "work/protocol_steps1616.txt" (append (intercalate "\n" sixSteps) "\n")
 IO.FS.writeFile "work/protocol_files1616.txt" (append (intercalate "\n" threeFiles) "\n")
