import SFT.Applications.Discovery.AssemblyCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.AssemblyCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testB3nFiveSectorThreeGenerations" (← lift testB3nFiveSectorThreeGenerations)
 require "testB12rAbsoluteScaleForcedUnobservable" (← lift testB12rAbsoluteScaleForcedUnobservable)
 require "testXviii9LithiumSevenResolvedForced" (← lift testXviii9LithiumSevenResolvedForced)
 require "testXviii8PrecisionConstantsAuditForced" (← lift testXviii8PrecisionConstantsAuditForced)
 require "testXviii7WBosonMassForced" (← lift testXviii7WBosonMassForced)
 require "testXviii6MuonG2AbsoluteForced" (← lift testXviii6MuonG2AbsoluteForced)
 require "testXviii5NeutrinoAbsoluteMassForced" (← lift testXviii5NeutrinoAbsoluteMassForced)
 require "testXviii4HierarchyProblemForced" (← lift testXviii4HierarchyProblemForced)
 require "testXviii3CosmologicalConstantMagnitudeForced" (← lift testXviii3CosmologicalConstantMagnitudeForced)
 require "testXviii2StrongCpAnomalyForced" (← lift testXviii2StrongCpAnomalyForced)
 require "testXvii5ObserverResolvedForced" (← lift testXvii5ObserverResolvedForced)
 require "testXix3ForcedPredictionLedgerForced" testXix3ForcedPredictionLedgerForced
 require "testXix2OpenQuestionLedgerForced" testXix2OpenQuestionLedgerForced
 require "testXix1CompletenessAuditForced" testXix1CompletenessAuditForced
 require "testXviii1ProtonRadiusPuzzleForced" testXviii1ProtonRadiusPuzzleForced
 require "testN2StrongCpForcedAlignment" (← lift testN2StrongCpForcedAlignment)
 let callableFalse : CorpusRunner.Claim := ⟨"a","E","","",some (pure (.ok false))⟩
 let callableTrue : CorpusRunner.Claim := ⟨"b","E","","",some (pure (.ok true))⟩
 let absent : CorpusRunner.Claim := ⟨"c","E","","",none⟩
 let openRecord : CorpusRunner.Claim := ⟨"d","O","","",none⟩
 let pair := [callableFalse,callableTrue]
 require "source audit tests presence not callback return value" (singleAxiomAuditForced pair && reproductionAtScaleAuditForced pair && finalAssemblyForced pair && singleAxiomDependencyProofForced pair)
 require "source audits reject missing E callback" (!(singleAxiomAuditForced [callableTrue,absent]) && !(reproductionAtScaleAuditForced [callableTrue,absent]) && !(finalAssemblyForced [callableTrue,absent]) && !(singleAxiomDependencyProofForced [callableTrue,absent]))
 require "source audits require more than one E record" (!(singleAxiomAuditForced [callableTrue]) && !(reproductionAtScaleAuditForced [callableTrue]) && !(finalAssemblyForced [callableTrue]) && !(singleAxiomDependencyProofForced [callableTrue]))
 require "source open-tag guards preserved" (!(singleAxiomAuditForced (pair ++ [openRecord])) && !(reproductionAtScaleAuditForced (pair ++ [openRecord])) && !(finalAssemblyForced (pair ++ [openRecord])))
 require "dependency-only source audit does not add an open-tag guard" (singleAxiomDependencyProofForced (pair ++ [openRecord]))
 require "open question ledger rejects O" (!(openQuestionLedger ["E","O"]))
 require "original registry has334kind fields" (decide (sourceClaimKinds.length=334))
 require "original domain ledger has24entries" (decide (domains.length=24))
 require "original prediction ledger has14pairs" (decide (predictions.length=14))
 require "negative tower loop retains One" (equal (← lift (floorAtDepth (-1))) one)
 require "zero tower loop retains One" (equal (← lift (floorAtDepth 0)) one)
 require "ten-step tower floor exact" (equal (← lift (floorAtDepth 10)) (fraction 1 1024))
 IO.FS.writeFile "work/assembly_domains1614.txt" (append (intercalate "\n" domains) "\n")
 IO.FS.writeFile "work/assembly_predictions1614.tsv" (append (intercalate "\n" (predictions.map (fun (a,b) => intercalate "\t" [a,b]))) "\n")
 IO.FS.writeFile "work/assembly_kinds1614.txt" (append (intercalate "\n" sourceClaimKinds) "\n")
