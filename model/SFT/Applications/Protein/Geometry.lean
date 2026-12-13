import SFT.Host.KernelRepr
import SFT.Host.ListIteration
import SFT.Host.Binary64Vector
import SFT.Host.Utf8Append
import Lean
import SFT.Host.DecimalText
import SFT.Applications.Discovery.FloatText
namespace SFT.Applications.Protein
open scoped SFT.Host.ListIteration SFT.Host.KernelRepr

def mapArray {α β : Type} (a : Array α) (f : α → β) : Array β :=
  (a.toList.map f).toArray
open SFT.Host.Binary64 (Scalar Vector)
private instance : Repr Scalar where
  reprPrec s prec := let t := Std.Format.text (Discovery.FloatText.fixedBits s.bits 6)
                     if s < 0 then Repr.addAppParen t prec else t

def sine (x : Scalar) : Scalar := x.sin
def cosine (x : Scalar) : Scalar := x.cos
set_option genInjectivity false in
structure Vec where
 x : Scalar := 0
 y : Scalar := 0
 z : Scalar := 0
 deriving Inhabited, Repr

theorem Vec.mk.inj {x0 x1 x2 y0 y1 y2} (h : Vec.mk x0 x1 x2 = Vec.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Vec.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Vec.mk x0 x1 x2 = Vec.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Vec.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

namespace Vec
def add (a b : Vec) : Vec := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sub (a b : Vec) : Vec := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def scale (s : Scalar) (a : Vec) : Vec := ⟨s*a.x,s*a.y,s*a.z⟩
def dot (a b : Vec) : Scalar := (a.x*b.x+a.y*b.y)+a.z*b.z
def norm (a : Vec) : Scalar := (dot a a).sqrt
def cross (a b : Vec) : Vec := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def normalize (v : Vec) : Vec := let l := norm v; if l == 0 then {} else ⟨v.x/l,v.y/l,v.z/l⟩
def distance (a b : Vec) : Scalar := norm (sub a b)
def get (v : Vec) (i : Nat) : Scalar := if i=0 then v.x else if i=1 then v.y else v.z
end Vec
def pi : Scalar := 3.141592653589793
-- CPython math.radians multiplies by the precomputed pi/180 constant.
def radians (x : Scalar) : Scalar := x*(pi/180)
def degrees (x : Scalar) : Scalar := x*(180/pi)
private def toVector (v : Vec) : Vector :=
 ⟨v.x,v.y,v.z⟩
private def fromVector (v : Vector) : Vec :=
 ⟨v.x,v.y,v.z⟩

def placeInFrame (p1 p2 p3 : Vector) (bondLength bondAngle dihedral : Scalar) : Vector :=
 let u1 := (p3.sub p2).normalize
 let u2 := (p2.sub p1).normalize
 let un := (u2.cross u1).normalize
 let yAxis := (un.cross u1).normalize
 let dx := -(cosine bondAngle)
 let dy := (sine bondAngle)*(cosine dihedral)
 let dz := (sine bondAngle)*(sine dihedral)
 let global := (u1.scale dx).add (yAxis.scale dy) |>.add (un.scale dz)
 p3.add (global.scale bondLength)

def placeNextAtom (p1 p2 p3 : Vec) (bondLength bondAngle dihedral : Scalar) : Vec :=
 fromVector (placeInFrame (toVector p1) (toVector p2) (toVector p3)
   (bondLength) (bondAngle) (dihedral))
set_option genInjectivity false in
structure Atom where
 name : String
 resnum : Nat
 resname : Char
 coord : Vec
 deriving Inhabited, Repr

theorem Atom.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Atom.mk x0 x1 x2 x3 = Atom.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Atom.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Atom.mk x0 x1 x2 x3 = Atom.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Atom.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def buildBackboneCoordinates (sequence : Array Char) (_secondary : Array Char) (phi psi : Array Scalar) : Except String (Array Atom) := do
 if sequence.isEmpty then throw "string index out of range"
 let ca : Vec := ⟨1.46,0,0⟩
 let angle := (pi-radians 111)
 let c := fromVector ⟨ca.x+1.52*(cosine angle),ca.y+1.52*(sine angle),0⟩
 let mut atoms : Array Atom := #[⟨"N",1,sequence[0]!,{}⟩,⟨"CA",1,sequence[0]!,ca⟩,⟨"C",1,sequence[0]!,c⟩]
 for i in List.range' 1 (sequence.size-1) do
  if i ≥ phi.size || i-1 ≥ psi.size then throw "list index out of range"
  let p1 := atoms[atoms.size-3]!.coord
  let p2 := atoms[atoms.size-2]!.coord
  let p3 := atoms[atoms.size-1]!.coord
  let n := placeNextAtom p1 p2 p3 1.33 (radians 116) psi[i-1]!
  let ca := placeNextAtom p2 p3 n 1.46 (radians 121) (radians 180)
  let c := placeNextAtom p3 n ca 1.52 (radians 111) phi[i]!
  atoms := atoms ++ #[⟨"N",i+1,sequence[i]!,n⟩,⟨"CA",i+1,sequence[i]!,ca⟩,⟨"C",i+1,sequence[i]!,c⟩]
 return atoms

def residueName (c : Char) : String := match c with
 | 'A' => "ALA" | 'R' => "ARG" | 'N' => "ASN" | 'D' => "ASP" | 'C' => "CYS"
 | 'Q' => "GLN" | 'E' => "GLU" | 'G' => "GLY" | 'H' => "HIS" | 'I' => "ILE"
 | 'L' => "LEU" | 'K' => "LYS" | 'M' => "MET" | 'F' => "PHE" | 'P' => "PRO"
 | 'S' => "SER" | 'T' => "THR" | 'W' => "TRP" | 'Y' => "TYR" | 'V' => "VAL"
 | _ => "ALA"
section
local infixr:65 " +++ " => SFT.Host.Utf8Append.append

def padLeft (width : Nat) (s : String) : String := String.ofList (List.replicate (width-(SFT.Host.Text.chars s).length) ' ') +++ s
def padRight (width : Nat) (s : String) : String := s +++ String.ofList (List.replicate (width-(SFT.Host.Text.chars s).length) ' ')
private def coordinateLine (serial : Nat) (a : Atom) : String :=
 "ATOM  " +++ padLeft 5 (toString serial) +++ "  " +++ padRight 4 a.name +++ residueName a.resname +++ " A" +++ padLeft 4 (toString a.resnum) +++ "    "
   +++ padLeft 8 (Discovery.FloatText.fixedBits a.coord.x.bits 3) +++ padLeft 8 (Discovery.FloatText.fixedBits a.coord.y.bits 3) +++ padLeft 8 (Discovery.FloatText.fixedBits a.coord.z.bits 3)
   +++ "  1.00  0.00           " +++ String.ofList ((SFT.Host.Text.chars a.name).take 1) +++ "\n"

def pdbText (atoms : Array Atom) : String :=
 let (_, body) := atoms.toList.foldl (fun (state : Nat × String) a =>
   (state.1+1, state.2 +++ coordinateLine state.1 a)) (1, "HEADER    SFT PREDICTED STRUCTURE\n")
 body +++ "END\n"
def slice (s : String) (lo hi : Nat) : String := String.ofList ((SFT.Host.Text.chars s).drop lo |>.take (hi-lo))
end
open SFT.Host.Text (chars)

def pdbLines (s : String) : List String :=
 ((chars s).splitOn '\n').map String.ofList

def pdbTrim (s : String) : String :=
 String.ofList ((((chars s).dropWhile Char.isWhitespace).reverse.dropWhile Char.isWhitespace).reverse)

def pdbStarts (s pat : String) : Bool := (chars pat).isPrefixOf (chars s)

def fieldDigits (xs : List Char) : Nat :=
 xs.foldl (fun n c => n*10 + (c.toNat - 48)) 0

def residueNumber (s : String) : Option Int := do
 let xs := chars s
 let neg := xs.head? == some '-'
 let ds := if neg then xs.drop 1 else xs
 if !SFT.Host.DecimalText.isNat ds then none else
 let n := fieldDigits (ds.filter Char.isDigit)
 return if neg then -(Int.ofNat n) else Int.ofNat n

/-- Numeric JSON grammar of the original eight-column coordinate reader.
The mantissa is signed before conversion, so textual -0 reads as +0. -/
def readFloat (s : String) : Except String Scalar := do
 let xs := chars (pdbTrim s)
 let neg := xs.head? == some '-'
 let (whole,rest) := (if neg then xs.drop 1 else xs).span Char.isDigit
 if whole.isEmpty || (whole.head? == some '0' && whole.length > 1) then throw "invalid coordinate integer"
 let point := rest.head? == some '.'
 let (frac,rest) := if point then (rest.drop 1).span Char.isDigit else ([],rest)
 if point && frac.isEmpty then throw "invalid coordinate fraction"
 let mut power : Int := -(Int.ofNat frac.length)
 if !rest.isEmpty then
  if rest.head? != some 'e' && rest.head? != some 'E' then throw "invalid coordinate suffix"
  let t := rest.drop 1
  let minus := t.head? == some '-'
  let ds := if minus || t.head? == some '+' then t.drop 1 else t
  if ds.isEmpty || !ds.all Char.isDigit then throw "invalid coordinate exponent"
  let e := fieldDigits ds
  if !minus && e > USize.size then throw "exp too large"
  power := power + (if minus then -(Int.ofNat e) else Int.ofNat e)
 let m := fieldDigits (whole ++ frac)
 if m == 0 then return 0
 let v : Scalar := if power > 308 then ⟨0x7ff0000000000000⟩
   else if power < -(Int.ofNat (whole.length + frac.length + 324)) then 0
   else Scalar.ofScientific m (power < 0) power.natAbs
 return if neg then -v else v
def parseCA (content : String) : Except String (Array Vec) := do
 let mut out := #[]
 for line in pdbLines content do
  if pdbStarts line "ATOM" && (pdbTrim (slice line 12 16)) == "CA" then
   let x ← readFloat (pdbTrim (slice line 30 38))
   let y ← readFloat (pdbTrim (slice line 38 46))
   let z ← readFloat (pdbTrim (slice line 46 54))
   out := out.push ⟨x,y,z⟩
 return out

def computeDihedral (p1 p2 p3 p4 : Vec) : Scalar :=
 let b1 := p2.sub p1; let b2 := p3.sub p2; let b3 := p4.sub p3
 let n1 := b1.cross b2; let n2 := b2.cross b3
 if n1.norm == 0 || n2.norm == 0 then 0 else
 let n1 := n1.normalize; let n2 := n2.normalize
 degrees (Scalar.atan2 ((n1.cross n2).dot b2.normalize) (n1.dot n2))
end SFT.Applications.Protein
