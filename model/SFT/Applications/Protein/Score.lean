import SFT.Host.ListIteration
import SFT.Applications.Protein.Geometry
namespace SFT.Applications.Protein
open SFT.Host.Binary64 (Scalar Vector)
open scoped SFT.Host.ListIteration

open SFT.Host.Binary64.Scalar (less)
private def square (x : Scalar) : Scalar := x*x

-- The original stable merge splits [0,1,2] into [0,1] and [2].
private def columnOrder (s : Array Scalar) : List Nat :=
  let before := fun (i j : Nat) => less s[j]! s[i]! || s[i]! == s[j]!
  let (i,j) := if before 0 1 then (0,1) else (1,0)
  if before i 2 then
    if before j 2 then [i,j,2] else [i,2,j]
  else [2,i,j]

abbrev Matrix := Array (Array Scalar)
def entry (m : Matrix) (i j : Nat) : Scalar := (m[i]!)[j]!
def identity : Matrix := #[#[1,0,0],#[0,1,0],#[0,0,1]]
def transpose (m : Matrix) : Matrix := mapArray (List.range 3).toArray fun i => mapArray (List.range 3).toArray fun j => entry m j i
def multiply (a b : Matrix) : Matrix := mapArray (List.range 3).toArray fun i => mapArray (List.range 3).toArray fun j =>
 (entry a i 0*entry b 0 j+entry a i 1*entry b 1 j)+entry a i 2*entry b 2 j
-- One-sided Jacobi numerical SVD for the source's 3x3 covariance matrix.
-- B = C V; normalized columns of B are the left singular vectors.
def svd (c : Matrix) : Matrix × Array Scalar × Matrix := Id.run do
 let mut b := c
 let mut v := identity
 let mut active := true
 for _ in List.range 64 do
  if active then
   active := false
   for (p,q) in [(0,1),(0,2),(1,2)] do
    let mut aa : Scalar := 0; let mut bb : Scalar := 0; let mut ab : Scalar := 0
    for i in List.range 3 do
     aa := aa+entry b i p*entry b i p
     bb := bb+entry b i q*entry b i q
     ab := ab+entry b i p*entry b i q
    if less (1e-16*(aa*bb).sqrt) (ab.abs) then
     active := true
     let tau := (bb-aa)/(2*ab)
     let t := (if less tau 0 then -1 else 1)/(tau.abs+(1+tau*tau).sqrt)
     let cs := 1/(1+t*t).sqrt
     let sn := cs*t
     for i in List.range 3 do
      let bp := entry b i p; let bq := entry b i q
      b := b.set! i ((b[i]!).set! p (cs*bp-sn*bq) |>.set! q (sn*bp+cs*bq))
      let vp := entry v i p; let vq := entry v i q
      v := v.set! i ((v[i]!).set! p (cs*vp-sn*vq) |>.set! q (sn*vp+cs*vq))
 let s := mapArray (List.range 3).toArray fun j => (square (entry b 0 j)+square (entry b 1 j)+square (entry b 2 j)).sqrt
 let order := columnOrder s
 b := mapArray b fun row => mapArray order.toArray fun j => row[j]!
 v := mapArray v fun row => mapArray order.toArray fun j => row[j]!
 let s := mapArray order.toArray fun j => s[j]!
 let u : Matrix := mapArray b fun row => mapArray (List.range 3).toArray fun j => if s[j]! == (0.0 : Scalar) then (0.0 : Scalar) else row[j]!/s[j]!
 return (u,s,transpose v)
def determinant (m : Matrix) : Scalar :=
 entry m 0 0*(entry m 1 1*entry m 2 2-entry m 1 2*entry m 2 1)
 -entry m 0 1*(entry m 1 0*entry m 2 2-entry m 1 2*entry m 2 0)
 +entry m 0 2*(entry m 1 0*entry m 2 1-entry m 1 1*entry m 2 0)
private def point (v : Vec) : Vector :=
  ⟨v.x, v.y, v.z⟩

private def pointAt (points : Array Vector) (i : Nat) : Vector :=
  if h : i < points.size then points[i]
  else
    letI : Inhabited Vector := ⟨⟨0,0,0⟩⟩
    panic! "invalid index"

private def component (v : Vector) (axis : Nat) : Scalar :=
  if axis == 0 then v.x else if axis == 1 then v.y else v.z

private def covarianceOf (p q : Array Vector) : Matrix := Id.run do
 let mut c : Matrix := #[#[0,0,0],#[0,0,0],#[0,0,0]]
 for a in List.range 3 do
  for b in List.range 3 do
   let mut sum : Scalar := 0
   for i in List.range p.size do
     sum := sum + component (pointAt p i) a * component (pointAt q i) b
   c := c.set! a ((c[a]!).set! b sum)
 return c

def covariance (p q : Array Vec) : Matrix :=
  covarianceOf (mapArray p point) (mapArray q point)

private def properRotation (c : Matrix) : Matrix := Id.run do
 let (v,_,w) := svd c
 let v := if less (determinant v * determinant w) 0 then mapArray v (fun row => row.set! 2 (-row[2]!)) else v
 return multiply v w

def kabsch (p q : Array Vec) : Matrix := properRotation (covariance p q)

def mean (p : Array Vec) : Vector :=
  let total := p.toList.foldl (fun v x => v.add (point x)) (⟨0,0,0⟩ : SFT.Host.Binary64.Vector)
  total.scale (1 / Scalar.ofNat p.size)

def rotate (v : Vector) (u : Matrix) : Vector :=
  let column := fun j => (v.x * entry u 0 j + v.y * entry u 1 j) + v.z * entry u 2 j
  ⟨column 0, column 1, column 2⟩

def computeTM (p q : Array Vec) : Scalar := Id.run do
 if p.isEmpty then return 0
 let l := p.size
 let lengthPower : Scalar := ⟨SFT.Host.Binary64.LengthPower.thirdPowerBits (max (l-15) 1)⟩
 let scale := 1.24 * lengthPower - 1.8
 let d0 := if less scale 0.5 then 0.5 else scale
 let pc := mean p; let qc := mean q
 let p := mapArray p (fun x => (point x).sub pc)
 let q := mapArray q (fun x => (point x).sub qc)
 let u := properRotation (covarianceOf p q)
 let mut total : Scalar := 0
 for i in List.range l do
  let distance := (rotate (pointAt p i) u).distance (pointAt q i)
  total := total+1/(1+square (distance/d0))
 return total / Scalar.ofNat l
-- Exact upper-triangle pair domain of replay_ubiquitin_24_lattice.py.
def caDRMSD (p q : Array Vec) : Scalar := Id.run do
 let p := mapArray p point
 let q := mapArray q point
 let mut sum : Scalar := 0
 let mut count := 0
 for i in List.range p.size do
  for j in List.range' (i+1) (p.size-(i+1)) do
   let diff := (pointAt p i).distance (pointAt p j) - (pointAt q i).distance (pointAt q j)
   sum := sum+diff*diff
   count := count+1
 return (sum / Scalar.ofNat count).sqrt
end SFT.Applications.Protein
