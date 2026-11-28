import SFT.Applications.Protein.Score
namespace SFT.Applications.Protein

def propensity (aa : Char) : Char :=
 if "AELMQKRH".toList.contains aa then 'H' else if "VITFYW".toList.contains aa then 'E' else 'C'

def predictSecondaryStructure (sequence : Array Char) : Array Char := Id.run do
 let raw := sequence.map propensity
 let mut predicted := Array.replicate sequence.size 'C'
 for i in [:sequence.size] do
  let window := (raw.toList.drop (i-2)).take (min sequence.size (i+3)-(i-2))
  predicted := predicted.set! i (if (window.filter (· == 'H')).length ≥ 3 then 'H' else if (window.filter (· == 'E')).length ≥ 3 then 'E' else 'C')
 let mut i := 0
 for _ in [:sequence.size] do
  if i < sequence.size then
   let state := predicted[i]!
   let length := (predicted.toList.drop i).takeWhile (· == state) |>.length
   let j := i+length
   if (state == 'H' && length < 4) || (state == 'E' && length < 3) then
    for k in [i:j] do predicted := predicted.set! k 'C'
   i := j
 return predicted
structure Conformation where
 score : Float
 hasClash : Bool
 atoms : Array Atom
 deriving Inhabited

def charge (aa : Char) : Float := if "RKH".toList.contains aa then 1 else if "DE".toList.contains aa then -1 else 0

def evaluateConformation (sequence secondary : Array Char) (phi psi : Array Float) : Except String Conformation := do
 let atoms ← buildBackboneCoordinates sequence secondary phi psi
 let ca := atoms.filter (fun a => a.name == "CA") |>.map (·.coord)
 let hydro := (List.range sequence.size).filter fun i => "LIVFMAYW".toList.contains sequence[i]!
 let charged := (List.range sequence.size).filter fun i => charge sequence[i]! != 0
 let beta := (List.range secondary.size).filter fun i => secondary[i]! == 'E'
 let mut hydroScore := 0.0
 for i in hydro do
  for j in hydro do
   if j ≥ i+4 then hydroScore := hydroScore+ca[i]!.distance ca[j]!
 let mut electroScore := 0.0
 for i in charged do
  for j in charged do
   if j ≥ i+4 then
    let dist := ca[i]!.distance ca[j]!
    if dist > 0.1 then electroScore := electroScore+(charge sequence[i]!*charge sequence[j]!)/dist
 let mut betaScore := 0.0
 for i in beta do
  for j in beta do
   if j ≥ i+4 then
    if j ≥ ca.size then throw "list index out of range"
    betaScore := betaScore+ca[i]!.distance ca[j]!
 let ns := atoms.filter (fun a => a.name == "N") |>.map (·.coord)
 let cs := atoms.filter (fun a => a.name == "C") |>.map (·.coord)
 let mut reward := 0.0
 for i in [:ns.size] do
  for j in [:cs.size] do
   if (Int.ofNat i-Int.ofNat j).natAbs ≥ 4 && ns[i]!.distance cs[j]! ≤ 4 then reward := reward+15
 let score := hydroScore+150*electroScore+1.5*betaScore-reward
 let mut clash := false
 for i in [:ca.size] do
  if !clash then
   for j in [i+3:ca.size] do
    if !clash && ca[i]!.distance ca[j]! < 3.2 then clash := true
 return ⟨score,clash,atoms⟩

def loopCandidates : Array (Float × Float) :=
 (#[( -90.0,120.0),(-60,120),(-120,150),(-90,0),(-60,90),(60,60)] : Array (Float×Float)).map fun (p,s) => (radians p,radians s)
def sftCandidates : Array (Float × Float) :=
 (#[( -60.0,-45.0),(-120,135),(60,45),(-90,120),(-60,120),(-120,150),(-90,0),(-60,90),(60,60)] : Array (Float×Float)).map fun (p,s) => (radians p,radians s)
def defaultAngles (ss : Char) : Float × Float :=
 if ss == 'H' then (radians (-60),radians (-45)) else if ss == 'E' then (radians (-120),radians 135) else (radians (-90),radians 120)
def optimizeTertiaryPacking (sequence secondary : Array Char) : Except String (Array Atom) := do
 if secondary.size < sequence.size then throw "list index out of range"
 let mut phi := (List.range sequence.size).toArray.map fun i => (defaultAngles secondary[i]!).1
 let mut psi := (List.range sequence.size).toArray.map fun i => (defaultAngles secondary[i]!).2
 let loops := (List.range sequence.size).filter fun i => secondary[i]! == 'C'
 let mut best ← evaluateConformation sequence secondary phi psi
 for _ in [:2] do
  for i in loops do
   let mut origPhi := phi[i]!
   let mut origPsi := psi[i]!
   for (cp,cs) in loopCandidates do
    if cp != origPhi || cs != origPsi then
     phi := phi.set! i cp; psi := psi.set! i cs
     let trial ← evaluateConformation sequence secondary phi psi
     if (!trial.hasClash && (best.hasClash || trial.score < best.score)) || (trial.hasClash && best.hasClash && trial.score < best.score) then
      best := trial
      origPhi := cp; origPsi := cs
   phi := phi.set! i origPhi; psi := psi.set! i origPsi
 return best.atoms

structure Residue where
 chain : Char
 resnum : Int
 resname : String
 n : Option Vec := none
 ca : Option Vec := none
 c : Option Vec := none
 deriving Inhabited

def parsePDBBackbone (content : String) : Except String (Array Residue) := do
 let mut residues : Array Residue := #[]
 for line in content.splitOn "\n" do
  if line.startsWith "ATOM" || line.startsWith "HETATM" then
   let atom := (slice line 12 16).trimAscii.toString
   let resname := (slice line 17 20).trimAscii.toString
   let some chain := line.toList[21]? | throw "string index out of range"
   let some num := (slice line 22 26).trimAscii.toString.toInt? | throw "invalid residue integer"
   let x ← readFloat (slice line 30 38).trimAscii.toString
   let y ← readFloat (slice line 38 46).trimAscii.toString
   let z ← readFloat (slice line 46 54).trimAscii.toString
   if atom == "N" || atom == "CA" || atom == "C" then
    let key := residues.findIdx? fun r => r.chain == chain && r.resnum == num && r.resname == resname
    let idx := key.getD residues.size
    if key.isNone then residues := residues.push ⟨chain,num,resname,none,none,none⟩
    let r := residues[idx]!
    let v : Vec := ⟨x,y,z⟩
    residues := residues.set! idx (if atom == "N" then {r with n := some v} else if atom == "CA" then {r with ca := some v} else {r with c := some v})
 let sorted := residues.toList.mergeSort fun a b => a.resnum ≤ b.resnum
 return (sorted.filter fun r => r.n.isSome && r.ca.isSome && r.c.isSome).toArray
structure BackboneAngles where
 resnum : Int
 resname : String
 phi : Option Float
 psi : Option Float
 deriving Inhabited

def analyzeBackboneAngles (residues : Array Residue) : Array BackboneAngles :=
 (List.range residues.size).toArray.map fun i =>
 let r := residues[i]!
 ⟨r.resnum,r.resname,
  if i>0 then some (computeDihedral (residues[i-1]!.c.getD {}) (r.n.getD {}) (r.ca.getD {}) (r.c.getD {})) else none,
  if i+1<residues.size then some (computeDihedral (r.n.getD {}) (r.ca.getD {}) (r.c.getD {}) (residues[i+1]!.n.getD {})) else none⟩
def closestCandidate (phi psi : Option Float) : Nat := Id.run do
 let (some p,some s) := (phi,psi) | return 3
 let p := radians p; let s := radians s
 let mut best := 3; let mut distance := 1.0/0.0
 for i in [:sftCandidates.size] do
  let (cp,cs) := sftCandidates[i]!
  let dp := Float.atan2 (p-cp).sin (p-cp).cos
  let ds := Float.atan2 (s-cs).sin (s-cs).cos
  let d := dp*dp+ds*ds
  if d < distance then distance := d; best := i
 return best

def snapToSFTCandidates (phi psi : Option Float) : Float × Float := sftCandidates[closestCandidate phi psi]!
structure CandidateScore where
 tm : Float
 drmsd : Float
 atoms : Array Atom
 deriving Inhabited

def evalCandidateSequenceMulti (sequence : Array Char) (indices : Array Nat) (q : Array Vec) (candidates : Array (Float×Float)) : Except String CandidateScore := do
 let mut phi := #[]; let mut psi := #[]
 for i in indices do
  if i ≥ candidates.size then throw "list index out of range"
  phi := phi.push candidates[i]!.1; psi := psi.push candidates[i]!.2
 let atoms ← buildBackboneCoordinates sequence (Array.replicate sequence.size 'C') phi psi
 let p := atoms.filter (fun a => a.name == "CA") |>.map (·.coord)
 let n := min p.size q.size
 if n == 0 then return ⟨0,999,atoms⟩
 let tm := computeTM (p.extract 0 n) (q.extract 0 n)
 -- Source computes full distance matrices, then NumPy broadcasts their difference.
 if p.size != q.size && p.size != 1 && q.size != 1 then throw "operands could not be broadcast together"
 let size := max p.size q.size
 let mut sum := 0.0
 for i in [:size] do
  for j in [:size] do
   let dp := p[if p.size==1 then 0 else i]!.distance p[if p.size==1 then 0 else j]!
   let dq := q[if q.size==1 then 0 else i]!.distance q[if q.size==1 then 0 else j]!
   sum := sum+(dp-dq)^2
 return ⟨tm,(sum/(n*(n-1)).toFloat).sqrt,atoms⟩
end SFT.Applications.Protein
