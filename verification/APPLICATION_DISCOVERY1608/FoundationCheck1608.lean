import SFT.Applications.Discovery.FoundationRegistry
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.Reports
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def resultCheck (name : String) (result : Except String Bool) : IO Unit := do
 match result with
 | .error e => throw (IO.userError (join [name,": ",e]))
 | .ok value => require name value

def main : IO Unit := do
 for (name,result) in [("Q4/k_leaves",kLeaves),("Q5/k_unfold",kUnfold),("Q6/k_measure",kMeasure),("Q9/k_views",kViews),("Q11/k_closure",kClosure),("Q12/k_reciprocal",kReciprocal),("Q14/k_fold_fiber",kFoldFiber),("E1/e_lcm",eLcm)] do require name result
 for (name,result) in [("Q7/k_monad",kMonad),("Q8/k_repel",kRepel),("Q10/k_threshold",kThreshold),("Q13/k_antipode",kAntipode),("E2/e_dyadic_collapse",eDyadicCollapse),("E3/e_oddspread",eOddSpread),("E4/e_threshold_clustering",eThresholdClustering),("E5/e_modulation_periodic",eModulationPeriodic),("E6/e_modulation_profile",eModulationProfile),("A2/e_interference_contrast",eInterferenceContrast)] do resultCheck name result
 resultCheck "A1/e_conservation120seededtrials" (← eConservation)
 require "unfold exact source eleven-sixteenths bits" (decide (unfold (fraction 11 16) 4=[true,false,true,true]))
 require "reconstruction preserves absent all-false output" (reconstruct [false,false,false]).isNone
 require "take primitive rejects equal magnitudes" (match takePart one one with | .error _ => true | .ok _ => false)
 require "coincident separation is source One" (match separation one one with | .ok r => equal r one | .error _ => false)
 require "positional antipode is half-turn not complement" (equal (antipodal (fraction 1 3)) (fraction 5 6))
 require "period cap rejects delayed return at source boundary" (decide (period (fraction 1 3) 1=none ∧ period (fraction 1 3) 2=some 2 ∧ period one 0=some 1))
 require "superpose preserves zip truncation" (decide (superpose [1,2,3] [4,5]=[5,7]))
 require "zero-region guard remains failure" (match occupancy [one] 0 with | .error _ => true | .ok _ => false)
 match ← pure (nearest (fraction 1 2) [fraction 1 4,fraction 3 4]) with
 | .error e => throw (IO.userError e)
 | .ok none => throw (IO.userError "missing nearest")
 | .ok (some (q,_)) => require "nearest retains first tie" (equal q (fraction 1 4))
 let mut generator := PythonRandom.seed 1
 let mut draws : List Nat := []
 for _ in List.range 12 do
  let (x,next) ← randBelow20 generator
  generator := next
  draws := draws++[x+1]
 line (append "SEED1_RANDINT1_20 " (intercalate "," (draws.map n)))
 require "source seeded randint rejection sequence" (decide (draws=[5,19,3,9,4,16,15,16,13,7,4,16]))

 let corpus ← CorpusRunner.verifyEntireCorpus FoundationRegistry.pureClaims FoundationRegistry.emergenceClaims []
 require "original A/B registry22entries yields19passed3skipped" (decide (corpus.claims.length=22 ∧ corpus.passed=19 ∧ corpus.skipped=3 ∧ corpus.failed=0))
 require "definition records retain source passed=true while skipped" ((corpus.claims.take 3).all (fun c => c.passed && SFT.Host.Text.equal c.status "Skipped (no verification function)"))
 require "original module order retained" (SFT.Host.Text.equal (((corpus.claims.drop 14).head?.map (fun c => c.id)).getD "") "E1")
 let invocations ← IO.mkRef (0 : Nat)
 let fixture (id : String) (run : Option (IO (Except String Bool))) : CorpusRunner.Claim := {id,kind := "FIXTURE",statement := "fixture",proof := "fixture",callback := run}
 let statuses ← CorpusRunner.verifyEntireCorpus [] [] [fixture "skip" none,fixture "yes" (some (do invocations.modify (·+1);pure (.ok true))),fixture "no" (some (do invocations.modify (·+1);pure (.ok false))),fixture "source_error" (some (pure (.error "fixture error"))),fixture "io_error" (some (throw (IO.userError "fixture exception")))]
 require "runner preserves pass fail skip and both error paths" (decide (statuses.passed=1 ∧ statuses.failed=3 ∧ statuses.skipped=1 ∧ (← invocations.get)=2))
 require "runner preserves error text" ((statuses.claims.drop 3).all (fun c => SFT.Host.Text.contains c.status "fixture" && !c.passed))

 let registryText := intercalate "\n" ((FoundationRegistry.pureClaims++FoundationRegistry.emergenceClaims).map (fun c => intercalate "\t" [c.id,c.kind,c.statement,c.proof]))
 IO.FS.writeFile "work/foundation_registry1608.tsv" (append registryText "\n")
