import SFT.Host.SHA256
import Lean.Data.Json
namespace HistoricalHash
open SFT.Host.SHA256
def rot (x k : UInt32) := (x >>> k) ||| (x <<< (32-k))
def compressBlock (s : Array UInt32) (bytes : ByteArray) (offset : Nat) : Array UInt32 := Id.run do
 let mut w : Array UInt32 := #[]
 for i in [:16] do
  let mut x := (0 : UInt32)
  for j in [:4] do x := (x <<< 8) ||| bytes[offset+4*i+j]!.toUInt32
  w := w.push x
 for i in [16:64] do
  let x := w[i-15]!
  let y := w[i-2]!
  let u := rot x 7 ^^^ rot x 18 ^^^ (x >>> 3)
  let v := rot y 17 ^^^ rot y 19 ^^^ (y >>> 10)
  w := w.push (w[i-16]! + u + w[i-7]! + v)
 let mut a := s[0]!
 let mut b := s[1]!
 let mut c := s[2]!
 let mut d := s[3]!
 let mut e := s[4]!
 let mut f := s[5]!
 let mut g := s[6]!
 let mut h := s[7]!
 let ks := constants.toArray
 for i in [:64] do
  let ch := (e &&& f) ^^^ ((~~~e) &&& g)
  let maj := (a &&& b) ^^^ (a &&& c) ^^^ (b &&& c)
  let t := h + (rot e 6 ^^^ rot e 11 ^^^ rot e 25) + ch + ks[i]!.toUInt32 + w[i]!
  let u := (rot a 2 ^^^ rot a 13 ^^^ rot a 22) + maj
  h := g
  g := f
  f := e
  e := d+t
  d := c
  c := b
  b := a
  a := t+u
 return Array.zipWith (· + ·) s #[a,b,c,d,e,f,g,h]

def hash (input : ByteArray) : String := Id.run do
 let n := input.size
 let mut b := input.push 128
 while b.size%64 != 56 do b := b.push 0
 for i in [:8] do b := b.push (((8*n) >>> (8*(7-i))).toUInt8)
 let mut s := initial.toArray.map Nat.toUInt32
 for i in [:b.size/64] do s := compressBlock s b (64*i)
 return "sha256:" ++ String.join (s.toList.map fun x => wordHex x.toNat)
def identity (j : Lean.Json) := hash j.compress.toUTF8
end HistoricalHash
