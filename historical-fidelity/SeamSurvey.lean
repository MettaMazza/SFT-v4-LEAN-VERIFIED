import SFT.Historical.Frontier
open HistoricalFrontier

-- FITS binary32 is represented exactly in units of 2^-149.
def scaleZ : Nat := 2^149 * 2^65 * 10^15
def lowerBound (zs : Array Nat) (x : Nat) : Nat :=
 let rec go : Nat → Nat → Nat → Nat
 | 0,l,_ => l
 | n+1,l,r =>
   if l >= r then l else
   let m := (l+r)/2
   if zs[m]! < x then go n (m+1) r else go n l m
 go 64 0 zs.size

def window (zs : Array Nat) (c h : Nat) : Nat × Nat :=
 let l := c-h
 let r := c+h
 (lowerBound zs r - lowerBound zs l,min r zs.back! - max l zs[0]!)

def surveyBin (zs : Array Nat) (c : Nat) : Bin :=
 let (n,w) := window zs c (scaleZ/200)
 let (m,v) := window zs c (scaleZ/20)
 let span := zs.back! - zs[0]!
 ⟨n,99*m*w*span+zs.size*w*v,100*v*span⟩

def draw (s : UInt64) : UInt64 × Nat :=
 let t := s + 0x9e3779b97f4a7c15
 let z := (t ^^^ (t >>> 30))*0xbf58476d1ce4e5b9
 let z := (z ^^^ (z >>> 27))*0x94d049bb133111eb
 (t,(z ^^^ (z >>> 31)).toNat)

def forcedBin (zs : Array Nat) (k rounded : Nat) : IO Bin := do
 let c := rounded*(scaleZ/10^15)
 let h := scaleZ/(2*10^15)
 unless (c+scaleZ-h)^3 < k*scaleZ^3 && k*scaleZ^3 < (c+scaleZ+h)^3 &&
        zs[0]! < c && c < zs.back! do throw (IO.userError "invalid centre or coverage")
 for w in [scaleZ/200,scaleZ/20] do
   for b in [c-w,c+w] do
     unless lowerBound zs (b-h) == lowerBound zs (b+h+1) do
       throw (IO.userError "rounding could affect membership")
 let t := surveyBin zs c
 let (m,_) := window zs c (scaleZ/20)
 IO.println s!"centre={rounded}/10^15 narrow={t.count} wide={m} expected={t.smoothNum}/{t.smoothDen}"
 return t

def evaluate (zs : Array Nat) : IO Unit := do
 unless zs.size > 1 && zs.size < 2^63 && zs[0]! > 0 && zs[0]! < zs.back! do
   throw (IO.userError "invalid catalogue range")
 IO.println s!"rows={zs.size} min={zs[0]!}/{scaleZ} max={zs.back!}/{scaleZ}"
 let a ← forcedBin zs 2 259921049894873
 let b ← forcedBin zs 4 587401051968199
 let sample := fun r => zs[0]! + ((zs.back!-zs[0]!)/2^65)*(2*r+1)
 let mut state : UInt64 := 20261206
 let mut pairs := #[]
 for _ in [:10000] do
   let (s,u) := draw state
   let (t,v) := draw s
   state := t
   pairs := pairs.push (surveyBin zs (sample u),surveyBin zs (sample v))
 let some (n,pass) := test (a,b) pairs | throw (IO.userError "undefined statistic")
 IO.println s!"exceedances={n}/10000 passes={pass}"

def main (args : List String) : IO Unit := do
 unless (draw 0).2 == 0xe220a8397b1dcdaf do throw (IO.userError "SplitMix64 vector")
 let edge := #[1,2,2,4]
 unless lowerBound edge 2 == 1 && lowerBound edge 3 == 3 && lowerBound edge 5 == 4 do
   throw (IO.userError "boundary control")
 let [file] := args | throw (IO.userError "expected catalogue")
 let mut zs := #[]
 for line in ← IO.FS.lines file do
   let some n := line.toNat? | throw (IO.userError "invalid redshift")
   zs := zs.push (n*(2^65*10^15))
 evaluate zs.qsortOrd
