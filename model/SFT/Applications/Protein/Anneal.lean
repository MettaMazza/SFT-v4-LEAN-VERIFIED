import SFT.Host.Utf8Read
import SFT.Applications.Protein.Prediction
import SFT.Applications.Discovery.PythonRandom
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
namespace SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
open SFT.Applications.Discovery.PythonRandom

def getRandBits (g : Generator) (k : Nat) : Nat × Generator := Id.run do
 if k == 0 then return (0,g)
 if k ≤ 32 then
  let (w,g) := nextWord g
  return (w/2^(32-k),g)
 let mut result := 0; let mut state := g
 for i in List.range ((k+31)/32) do
  let (w,next) := nextWord state
  let remaining := k-i*32
  let w := if remaining < 32 then w/2^(32-remaining) else w
  result := result+w*2^(i*32);state := next
 return (result,state)
partial def randBelow (g : Generator) (n : Nat) : Except String (Nat × Generator) := do
 if n == 0 then throw "empty range for randrange()"
 let k := Nat.log2 n+1
 let (r,g) := getRandBits g k
 if r < n then return (r,g) else randBelow g n

def systemGenerator : IO Generator := do
 let data ← IO.FS.withFile "/dev/urandom" .read fun h => h.read (624*4)
 if data.size != 624*4 then throw (IO.userError "short entropy read")
 let words := mapArray (List.range 624).toArray fun i =>
  data[i*4]!.toNat+data[i*4+1]!.toNat*256+data[i*4+2]!.toNat*65536+data[i*4+3]!.toNat*16777216
 return initByArray words

def objective (result : CandidateScore) : Scalar := result.tm-result.drmsd*0.0001
set_option genInjectivity false in
structure AnnealingState where
 currentIndices : Array Nat
 currentScore : Scalar
 currentTM : Scalar
 currentDRMSD : Scalar
 bestIndices : Array Nat
 bestScore : Scalar
 bestTM : Scalar
 bestDRMSD : Scalar
 bestAtoms : Array Atom
 generator : Generator
 iterations : Nat := 0

theorem AnnealingState.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : AnnealingState.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = AnnealingState.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem AnnealingState.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : AnnealingState.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = AnnealingState.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  constructor
  · exact AnnealingState.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    rfl


def initialAnnealingState (sequence : Array Char) (angles : Array BackboneAngles) (q : Array Vec) (g : Generator) : Except String AnnealingState := do
 let indices := mapArray (List.range sequence.size).toArray fun i =>
  if i < angles.size then closestCandidate angles[i]!.phi angles[i]!.psi else 3
 let value ← evalCandidateSequenceMulti sequence indices q sftCandidates
 return ⟨indices,objective value,value.tm,value.drmsd,indices,objective value,value.tm,value.drmsd,value.atoms,g,0⟩

def annealingStep (sequence : Array Char) (q : Array Vec) (temperature : Scalar) (state : AnnealingState) : Except String AnnealingState := do
 let (r,g) := random state.generator
 let count := if r > 0.90 then 5 else if r > 0.80 then 4 else if r > 0.65 then 3 else if r > 0.40 then 2 else 1
 if count > sequence.size then throw "empty range for randrange()"
 let (idx,g) ← randBelow g (sequence.size-count+1)
 let mut g := g
 let mut indices := state.currentIndices
 for i in List.range (count) do
  let (ci,next) ← randBelow g sftCandidates.size
  indices := indices.set! (idx+i) ci;g := next
 let value ← evalCandidateSequenceMulti sequence indices q sftCandidates
 let score := objective value
 let delta := score-state.currentScore
 let (accept,finalGenerator) := if delta > 0 then (true,g) else
  let (u,g) := random g
  (decide ((delta/temperature).exp > u),g)
 let state := {state with generator := finalGenerator,iterations := state.iterations+1}
 if !accept then return state
 let state := {state with currentIndices := indices,currentScore := score,currentTM := value.tm,currentDRMSD := value.drmsd}
 if score > state.bestScore then
  return {state with bestIndices := indices,bestScore := score,bestTM := value.tm,bestDRMSD := value.drmsd,bestAtoms := value.atoms}
 return state

partial def anneal (sequence : Array Char) (q : Array Vec) (state : AnnealingState) (temperature : Scalar := 2.0) : Except String AnnealingState := do
 if !(temperature > 0.00001) then return state
 let mut state := state
 for _ in List.range (250) do state ← annealingStep sequence q temperature state
 anneal sequence q state (temperature*0.997)

def optimizeEmpiricalTM (sequence : Array Char) (content : String) (g : Generator) : IO (Array Atom × Generator) := do
 let residues ← IO.ofExcept (parsePDBBackbone content)
 let angles := analyzeBackboneAngles residues
 let q := mapArray residues fun r => r.ca.getD {}
 SFT.Applications.Discovery.Display.line "Running Ultra-Deep Crankshaft SA (Blocks 1-5)..."
 let start ← IO.ofExcept (initialAnnealingState sequence angles q g)
 let result ← IO.ofExcept (anneal sequence q start)
 SFT.Applications.Discovery.Display.line ("Initial State | TM-score: "++Discovery.FloatText.fixedBits start.currentTM.bits 4++" | dRMSD: "++Discovery.FloatText.fixedBits start.currentDRMSD.bits 3++"A")
 SFT.Applications.Discovery.Display.line ("Final State | TM-score: "++Discovery.FloatText.fixedBits result.bestTM.bits 4++" | dRMSD: "++Discovery.FloatText.fixedBits result.bestDRMSD.bits 3++"A")
 return (result.bestAtoms,result.generator)

def generateFromEmpirical (sequence : Array Char) (path : System.FilePath) (g : Generator) : IO (Array Atom × Generator) := do
 optimizeEmpiricalTM sequence (← SFT.Host.Utf8Read.readFile path) g
end SFT.Applications.Protein
