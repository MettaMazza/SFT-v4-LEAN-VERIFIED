import SFT.Host.Utf8Read
import SFT.Applications.Protein.Anneal
import SFT.Applications.Protein.Witness
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar)
open SFT.Applications.Discovery.PythonRandom
private def check (label : String) (ok : Bool) : IO Unit := do
 if !ok then throw (IO.userError label)
 SFT.Applications.Discovery.Display.line ("PASS "++label)
private def chars (s : String) := (SFT.Host.Text.chars s).toArray
private def near (a b : Scalar) : Bool := (a-b).abs < 1e-10
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false in
def main (args : List String) : IO Unit := do
 let root := (args.drop 0).head?.getD "reference/applications/protein-lattice-c82cca4"
 check "original20propensity assignments and unknown fallback" ((chars "AELMQKRH").toList.all (fun c => propensity c=='H') && (chars "VITFYW").toList.all (fun c => propensity c=='E') && (chars "GPDNSCX").toList.all (fun c => propensity c=='C'))
 check "empty secondary output" ((predictSecondaryStructure #[]).isEmpty)
 check "short helix eliminated" (predictSecondaryStructure (chars "AAA")==chars "CCC")
 check "four residue helix retained" (predictSecondaryStructure (chars "AAAA")==chars "HHHH")
 check "three residue sheet retained" (predictSecondaryStructure (chars "VVV")==chars "EEE")
 check "two residue sheet eliminated" (predictSecondaryStructure (chars "VV")==chars "CC")
 check "smoothing endpoints and mixed runs" (predictSecondaryStructure (chars "AAAAGGGVVV")==chars "HHHHCCCEEE")
 let mono ← IO.ofExcept (evaluateConformation (chars "A") (chars "C") #[0] #[0])
 check "single residue zero energy and no clash" (near mono.score 0 && !mono.hasClash && mono.atoms.size==3)
 check "loop candidate ordering" (loopCandidates.size==6 && near loopCandidates[0]!.1 (radians (-90)) && near loopCandidates[5]!.2 (radians 60))
 check "nine empirical candidates" (sftCandidates.size==9 && closestCandidate (some (-120)) (some 135)==1)
 check "missing angle defaults and circular snapping" (closestCandidate none (some 10)==3 && closestCandidate (some 300) (some 315)==0)
 let packed ← IO.ofExcept (optimizeTertiaryPacking (chars "AAAAA") (chars "CCCCC"))
 check "complete two-sweep greedy output" (packed.size==15 && (← IO.ofExcept (parseCA (pdbText packed))).size==5)
 let residues ← IO.ofExcept (parsePDBBackbone (← SFT.Host.Utf8Read.readFile (root++"/verify/1ubq.pdb")))
 let angles := analyzeBackboneAngles residues
 check "complete original target backbone" (residues.size==76 && angles.size==76)
 check "terminal missing angles preserved" (angles[0]!.phi.isNone && angles[75]!.psi.isNone && angles[1]!.phi.isSome && angles[74]!.psi.isSome)
 let (w,_) := getRandBits (seed 42) 32
 check "CPython32bit draw" (w==2746317213)
 let (x,g) ← IO.ofExcept (randBelow (seed 42) 9)
 check "CPython rejection and consumed state" (x==1 && g.index==2)
 check "zero random width" ((getRandBits (seed 42) 0).1==0 && (getRandBits (seed 42) 0).2.index==624)
 check "empty integer draw source guard" (match randBelow (seed 42) 0 with | .error _ => true | _ => false)
 let q := mapArray (residues.extract 0 5) fun r => r.ca.getD {}
 let sequence := chars "MQIFV"
 let start ← IO.ofExcept (initialAnnealingState sequence angles q (seed 42))
 let mut state := start
 for _ in List.range 100 do
  let next ← IO.ofExcept (annealingStep sequence q 2 state)
  if next.bestScore < state.bestScore then throw (IO.userError "best score decreased")
  state := next
 let recomputed ← IO.ofExcept (evalCandidateSequenceMulti sequence state.bestIndices q sftCandidates)
 check "100actual mutation steps preserve best-state correspondence" (state.iterations==100 && near state.bestTM recomputed.tm && near state.bestDRMSD recomputed.drmsd && state.currentIndices.toList.all (· < 9))
 let stopped ← IO.ofExcept (anneal sequence q state 0.00001)
 check "original annealing terminal inequality" (stopped.iterations==100)
 let mut temperature : Scalar := 2.0; let mut levels := 0
 for _ in List.range 10000 do
  if temperature > 0.00001 then levels := levels+1;temperature := temperature*0.997
 SFT.Applications.Discovery.Display.line s!"SOURCE_COOLING_LEVELS {levels} EVALUATIONS {levels*250}"
 check "cooling reaches original threshold" (temperature≤0.00001 && levels>0)
 let emptyTarget ← IO.ofExcept (evalCandidateSequenceMulti sequence #[0,0,0,0,0] #[] sftCandidates)
 check "empty target sentinel" (emptyTarget.tm==0 && emptyTarget.drmsd==999 && emptyTarget.atoms.size==15)
 check "incompatible target shape rejected" (match evalCandidateSequenceMulti sequence #[0,0,0,0,0] (q.extract 0 2) sftCandidates with | .error _ => true | _ => false)
