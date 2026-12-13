import SFT.Applications.Protein.Score
namespace SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration

def propensity (aa : Char) : Char :=
 if (SFT.Host.Text.chars "AELMQKRH").contains aa then 'H' else if (SFT.Host.Text.chars "VITFYW").contains aa then 'E' else 'C'

def predictSecondaryStructure (sequence : Array Char) : Array Char := Id.run do
 let raw := mapArray sequence propensity
 let mut predicted := Array.replicate sequence.size 'C'
 for i in List.range sequence.size do
  let window := (raw.toList.drop (i-2)).take (min sequence.size (i+3)-(i-2))
  predicted := predicted.set! i (if (window.filter (· == 'H')).length ≥ 3 then 'H' else if (window.filter (· == 'E')).length ≥ 3 then 'E' else 'C')
 let mut i := 0
 for _ in List.range sequence.size do
  if i < sequence.size then
   let state := predicted[i]!
   let length := (predicted.toList.drop i).takeWhile (· == state) |>.length
   let j := i+length
   if (state == 'H' && length < 4) || (state == 'E' && length < 3) then
    for k in List.range' i (j-i) do predicted := predicted.set! k 'C'
   i := j
 return predicted
set_option genInjectivity false in
structure Conformation where
 score : Scalar
 hasClash : Bool
 atoms : Array Atom
 deriving Inhabited

theorem Conformation.mk.inj {x0 x1 x2 y0 y1 y2} (h : Conformation.mk x0 x1 x2 = Conformation.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Conformation.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Conformation.mk x0 x1 x2 = Conformation.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Conformation.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def charge (aa : Char) : Scalar := if (SFT.Host.Text.chars "RKH").contains aa then 1 else if (SFT.Host.Text.chars "DE").contains aa then -1 else 0

def evaluateConformation (sequence secondary : Array Char) (phi psi : Array Scalar) : Except String Conformation := do
 let atoms ← buildBackboneCoordinates sequence secondary phi psi
 let ca := mapArray (atoms.filter (fun a => a.name == "CA")) (·.coord)
 let hydro := (List.range sequence.size).filter fun i => (SFT.Host.Text.chars "LIVFMAYW").contains sequence[i]!
 let charged := (List.range sequence.size).filter fun i => charge sequence[i]! != 0
 let beta := (List.range secondary.size).filter fun i => secondary[i]! == 'E'
 let mut hydroScore : Scalar := 0
 for i in hydro do
  for j in hydro do
   if j ≥ i+4 then hydroScore := hydroScore+ca[i]!.distance ca[j]!
 let mut electroScore : Scalar := 0
 for i in charged do
  for j in charged do
   if j ≥ i+4 then
    let dist := ca[i]!.distance ca[j]!
    if dist > 0.1 then electroScore := electroScore+(charge sequence[i]!*charge sequence[j]!)/dist
 let mut betaScore : Scalar := 0
 for i in beta do
  for j in beta do
   if j ≥ i+4 then
    if j ≥ ca.size then throw "list index out of range"
    betaScore := betaScore+ca[i]!.distance ca[j]!
 let ns := mapArray (atoms.filter (fun a => a.name == "N")) (·.coord)
 let cs := mapArray (atoms.filter (fun a => a.name == "C")) (·.coord)
 let mut reward : Scalar := 0
 for i in List.range ns.size do
  for j in List.range cs.size do
   if (Int.ofNat i-Int.ofNat j).natAbs ≥ 4 && ns[i]!.distance cs[j]! ≤ 4 then reward := reward+15
 let score := hydroScore+150*electroScore+1.5*betaScore-reward
 let mut clash := false
 for i in List.range ca.size do
  if !clash then
   for j in List.range' (i+3) (ca.size-(i+3)) do
    if !clash && ca[i]!.distance ca[j]! < 3.2 then clash := true
 return ⟨score,clash,atoms⟩

def loopCandidates : Array (Scalar × Scalar) :=
 (([( -90.0,120.0),(-60,120),(-120,150),(-90,0),(-60,90),(60,60)] : List (Scalar×Scalar)).map fun (p,s) => (radians p,radians s)).toArray
def sftCandidates : Array (Scalar × Scalar) :=
 (([( -60.0,-45.0),(-120,135),(60,45),(-90,120),(-60,120),(-120,150),(-90,0),(-60,90),(60,60)] : List (Scalar×Scalar)).map fun (p,s) => (radians p,radians s)).toArray
def defaultAngles (ss : Char) : Scalar × Scalar :=
 if ss == 'H' then (radians (-60),radians (-45)) else if ss == 'E' then (radians (-120),radians 135) else (radians (-90),radians 120)
def optimizeTertiaryPacking (sequence secondary : Array Char) : Except String (Array Atom) := do
 if secondary.size < sequence.size then throw "list index out of range"
 let mut phi := mapArray (List.range sequence.size).toArray fun i => (defaultAngles secondary[i]!).1
 let mut psi := mapArray (List.range sequence.size).toArray fun i => (defaultAngles secondary[i]!).2
 let loops := (List.range sequence.size).filter fun i => secondary[i]! == 'C'
 let mut best ← evaluateConformation sequence secondary phi psi
 for _ in List.range 2 do
  for i in loops do
   let mut origPhi := phi[i]!
   let mut origPsi := psi[i]!
   for (cp,cs) in loopCandidates.toList do
    if cp != origPhi || cs != origPsi then
     phi := phi.set! i cp; psi := psi.set! i cs
     let trial ← evaluateConformation sequence secondary phi psi
     if (!trial.hasClash && (best.hasClash || trial.score < best.score)) || (trial.hasClash && best.hasClash && trial.score < best.score) then
      best := trial
      origPhi := cp; origPsi := cs
   phi := phi.set! i origPhi; psi := psi.set! i origPsi
 return best.atoms

set_option genInjectivity false in
structure Residue where
 chain : Char
 resnum : Int
 resname : String
 n : Option Vec := none
 ca : Option Vec := none
 c : Option Vec := none
 deriving Inhabited

theorem Residue.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Residue.mk x0 x1 x2 x3 x4 x5 = Residue.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Residue.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Residue.mk x0 x1 x2 x3 x4 x5 = Residue.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Residue.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


private def insertResidue (r : Residue) : List Residue → List Residue
 | [] => [r]
 | x :: xs => if r.resnum ≤ x.resnum then r :: x :: xs else x :: insertResidue r xs

set_option backward.match.sparseCases false in
def parsePDBBackbone (content : String) : Except String (Array Residue) := do
 let mut residues : Array Residue := #[]
 for line in pdbLines content do
  if pdbStarts line "ATOM" || pdbStarts line "HETATM" then
   let atom := (pdbTrim (slice line 12 16))
   let resname := (pdbTrim (slice line 17 20))
   let some chain := ((SFT.Host.Text.chars line).drop 21).head? | throw "string index out of range"
   let some num := residueNumber (pdbTrim (slice line 22 26)) | throw "invalid residue integer"
   let x ← readFloat (pdbTrim (slice line 30 38))
   let y ← readFloat (pdbTrim (slice line 38 46))
   let z ← readFloat (pdbTrim (slice line 46 54))
   if atom == "N" || atom == "CA" || atom == "C" then
    let key := residues.toList.findIdx? fun r => r.chain == chain && decide (r.resnum = num) && r.resname == resname
    let idx := key.getD residues.size
    if key.isNone then residues := residues.push ⟨chain,num,resname,none,none,none⟩
    let r := residues[idx]!
    let v : Vec := ⟨x,y,z⟩
    residues := residues.set! idx (if atom == "N" then {r with n := some v} else if atom == "CA" then {r with ca := some v} else {r with c := some v})
 let sorted := residues.toList.foldr insertResidue []
 return (sorted.filter fun r => r.n.isSome && r.ca.isSome && r.c.isSome).toArray
set_option genInjectivity false in
structure BackboneAngles where
 resnum : Int
 resname : String
 phi : Option Scalar
 psi : Option Scalar
 deriving Inhabited

theorem BackboneAngles.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : BackboneAngles.mk x0 x1 x2 x3 = BackboneAngles.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem BackboneAngles.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : BackboneAngles.mk x0 x1 x2 x3 = BackboneAngles.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact BackboneAngles.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def analyzeBackboneAngles (residues : Array Residue) : Array BackboneAngles :=
 mapArray (List.range residues.size).toArray fun i =>
 let r := residues[i]!
 ⟨r.resnum,r.resname,
  if i>0 then some (computeDihedral (residues[i-1]!.c.getD {}) (r.n.getD {}) (r.ca.getD {}) (r.c.getD {})) else none,
  if i+1<residues.size then some (computeDihedral (r.n.getD {}) (r.ca.getD {}) (r.c.getD {}) (residues[i+1]!.n.getD {})) else none⟩
def closestCandidate (phi psi : Option Scalar) : Nat := Id.run do
 if phi.isNone || psi.isNone then return 3
 let p := radians (phi.getD 0)
 let s := radians (psi.getD 0)
 let mut best := 3; let mut distance : Scalar := 1/0
 for i in List.range sftCandidates.size do
  let (cp,cs) := sftCandidates[i]!
  let wrapped := fun (angle : Scalar) => Scalar.atan2 (sine angle) (cosine angle)
  let dp := wrapped (p-cp)
  let ds := wrapped (s-cs)
  let d := dp*dp+ds*ds
  if d < distance then distance := d; best := i
 return best

def snapToSFTCandidates (phi psi : Option Scalar) : Scalar × Scalar := sftCandidates[closestCandidate phi psi]!
set_option genInjectivity false in
structure CandidateScore where
 tm : Scalar
 drmsd : Scalar
 atoms : Array Atom
 deriving Inhabited

theorem CandidateScore.mk.inj {x0 x1 x2 y0 y1 y2} (h : CandidateScore.mk x0 x1 x2 = CandidateScore.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem CandidateScore.mk.inj_iff {x0 x1 x2 y0 y1 y2} : CandidateScore.mk x0 x1 x2 = CandidateScore.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact CandidateScore.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def evalCandidateSequenceMulti (sequence : Array Char) (indices : Array Nat) (q : Array Vec) (candidates : Array (Scalar×Scalar)) : Except String CandidateScore := do
 let mut phi := #[]; let mut psi := #[]
 for i in indices.toList do
  if i ≥ candidates.size then throw "list index out of range"
  phi := phi.push candidates[i]!.1; psi := psi.push candidates[i]!.2
 let atoms ← buildBackboneCoordinates sequence (Array.replicate sequence.size 'C') phi psi
 let p := mapArray (atoms.filter (fun a => a.name == "CA")) (·.coord)
 let n := min p.size q.size
 if n == 0 then return ⟨0,999,atoms⟩
 let tm := computeTM (p.extract 0 n) (q.extract 0 n)
 -- Source computes full distance matrices, then NumPy broadcasts their difference.
 if p.size != q.size && p.size != 1 && q.size != 1 then throw "operands could not be broadcast together"
 let size := max p.size q.size
 let mut sum : Scalar := 0
 for i in List.range size do
  for j in List.range size do
   let dp := p[if p.size==1 then 0 else i]!.distance p[if p.size==1 then 0 else j]!
   let dq := q[if q.size==1 then 0 else i]!.distance q[if q.size==1 then 0 else j]!
   let difference := dp-dq
   sum := sum+difference*difference
 return ⟨tm,(sum/Scalar.ofNat (n*(n-1))).sqrt,atoms⟩
end SFT.Applications.Protein
