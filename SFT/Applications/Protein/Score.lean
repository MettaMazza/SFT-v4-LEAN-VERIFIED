import SFT.Applications.Protein.Geometry
namespace SFT.Applications.Protein
abbrev Matrix := Array (Array Float)
def entry (m : Matrix) (i j : Nat) : Float := (m[i]!)[j]!
def identity : Matrix := #[#[1,0,0],#[0,1,0],#[0,0,1]]
def transpose (m : Matrix) : Matrix := (List.range 3).toArray.map fun i => (List.range 3).toArray.map fun j => entry m j i
def multiply (a b : Matrix) : Matrix := (List.range 3).toArray.map fun i => (List.range 3).toArray.map fun j =>
 (entry a i 0*entry b 0 j+entry a i 1*entry b 1 j)+entry a i 2*entry b 2 j
-- One-sided Jacobi numerical SVD for the source's 3x3 covariance matrix.
-- B = C V; normalized columns of B are the left singular vectors.
def svd (c : Matrix) : Matrix × Array Float × Matrix := Id.run do
 let mut b := c
 let mut v := identity
 let mut active := true
 for _ in [:64] do
  if active then
   active := false
   for (p,q) in [(0,1),(0,2),(1,2)] do
    let mut aa := 0.0; let mut bb := 0.0; let mut ab := 0.0
    for i in [:3] do
     aa := aa+entry b i p*entry b i p
     bb := bb+entry b i q*entry b i q
     ab := ab+entry b i p*entry b i q
    if ab.abs > 1e-16*(aa*bb).sqrt then
     active := true
     let tau := (bb-aa)/(2*ab)
     let t := (if tau < 0 then -1 else 1)/(tau.abs+(1+tau*tau).sqrt)
     let cs := 1/(1+t*t).sqrt
     let sn := cs*t
     for i in [:3] do
      let bp := entry b i p; let bq := entry b i q
      b := b.set! i ((b[i]!).set! p (cs*bp-sn*bq) |>.set! q (sn*bp+cs*bq))
      let vp := entry v i p; let vq := entry v i q
      v := v.set! i ((v[i]!).set! p (cs*vp-sn*vq) |>.set! q (sn*vp+cs*vq))
 let s := (List.range 3).toArray.map fun j => ((entry b 0 j)^2+(entry b 1 j)^2+(entry b 2 j)^2).sqrt
 let order := ([0,1,2] : List Nat).mergeSort (fun i j => s[i]! ≥ s[j]!)
 b := b.map fun row => order.toArray.map fun j => row[j]!
 v := v.map fun row => order.toArray.map fun j => row[j]!
 let s := order.toArray.map fun j => s[j]!
 let u : Matrix := b.map fun row => (List.range 3).toArray.map fun j => if s[j]! == (0.0 : Float) then (0.0 : Float) else row[j]!/s[j]!
 return (u,s,transpose v)
def determinant (m : Matrix) : Float :=
 entry m 0 0*(entry m 1 1*entry m 2 2-entry m 1 2*entry m 2 1)
 -entry m 0 1*(entry m 1 0*entry m 2 2-entry m 1 2*entry m 2 0)
 +entry m 0 2*(entry m 1 0*entry m 2 1-entry m 1 1*entry m 2 0)
def covariance (p q : Array Vec) : Matrix := Id.run do
 let mut c : Matrix := #[#[0,0,0],#[0,0,0],#[0,0,0]]
 for a in [:3] do
  for b in [:3] do
   let mut sum := 0.0
   for i in [:p.size] do sum := sum+(p[i]!.get a)*(q[i]!.get b)
   c := c.set! a ((c[a]!).set! b sum)
 return c
def kabsch (p q : Array Vec) : Matrix := Id.run do
 let (v,_,w) := svd (covariance p q)
 let v := if determinant v * determinant w < 0 then v.map (fun row => row.set! 2 (-row[2]!)) else v
 return multiply v w
def mean (p : Array Vec) : Vec := (p.foldl Vec.add {}).scale (1/p.size.toFloat)
def rotate (v : Vec) (u : Matrix) : Vec :=
 ⟨(v.x*entry u 0 0+v.y*entry u 1 0)+v.z*entry u 2 0,
 (v.x*entry u 0 1+v.y*entry u 1 1)+v.z*entry u 2 1,
 (v.x*entry u 0 2+v.y*entry u 1 2)+v.z*entry u 2 2⟩
def computeTM (p q : Array Vec) : Float := Id.run do
 if p.isEmpty then return 0
 let l := p.size
 let d0 := max 0.5 (1.24*Float.pow (max (Int.ofNat l-15) 1).toFloat (1/3)-1.8)
 let pc := mean p; let qc := mean q
 let p := p.map (fun x => x.sub pc); let q := q.map (fun x => x.sub qc)
 let u := kabsch p q
 let mut total := 0.0
 for i in [:l] do
  let distance := (rotate p[i]! u).distance q[i]!
  total := total+1/(1+(distance/d0)^2)
 return total/l.toFloat
-- Exact upper-triangle pair domain of replay_ubiquitin_24_lattice.py.
def caDRMSD (p q : Array Vec) : Float := Id.run do
 let mut sum := 0.0
 let mut count := 0
 for i in [:p.size] do
  for j in [i+1:p.size] do
   let diff := p[i]!.distance p[j]! - q[i]!.distance q[j]!
   sum := sum+diff*diff
   count := count+1
 return (sum/count.toFloat).sqrt
end SFT.Applications.Protein
