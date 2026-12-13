import Lean.Data.Json.Basic
import SFT.Host.Binary64Scalar
import SFT.Host.IntegerText
open SFT.Host.Binary64 (Scalar)
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace SFT.Host.EntryIO
open SFT.Host.Text
-- Mirrors the JSON number, escaping and rendering conventions in Lean.Data.Json.
-- Objects are ordered by key, replacing earlier entries with the last value.
set_option genInjectivity false in
inductive Json where
 | null
 | bool (v : Bool)
 | num (v : Lean.JsonNumber)
 | str (v : String)
 | arr (xs : List Json)
 | obj (xs : List (String × Json))
 deriving Inhabited

namespace Json
private def insertField (p : String × Json) : List (String × Json) → List (String × Json)
 | [] => [p]
 | h::t => if SFT.Host.Text.equal p.1 h.1 then p::t else if SFT.Host.Text.le p.1 h.1 then p::h::t else h::insertField p t
def mkObj (xs : List (String × Json)) := obj (xs.foldl (fun a x => insertField x a) [])
def getObj? : Json → Except String (List (String × Json))
 | .obj xs => .ok xs
 | _ => .error "object expected"
def getObjVal? (j : Json) (key : String) : Except String Json := do
 let xs ← j.getObj?
 match xs.find? (fun p => SFT.Host.Text.equal p.1 key) with
 | some p => return p.2
 | none => throw (append "property not found: " key)
def getObjValD (j : Json) (key : String) := (j.getObjVal? key).toOption.getD .null
def getStr? : Json → Except String String
 | .str s => .ok s
 | _ => .error "String expected"
def getInt? : Json → Except String Int
 | .num ⟨i,0⟩ => .ok i
 | _ => .error "Integer expected"
def isTrue : Json → Bool
 | .bool b => b
 | _ => false

private def quoted (s : String) : String :=
 String.ofList ('"' :: ((chars s).flatMap fun c =>
   if c == '"' then ['\\','"'] else if c == '\\' then ['\\','\\']
   else if c == '\n' then ['\\','n'] else if c == '\r' then ['\\','r']
   else if c.toNat < 32 then ['\\','u','0','0',Nat.digitChar (c.toNat/16),Nat.digitChar (c.toNat%16)]
   else [c]) ++ ['"'])
private def numeral (n : Lean.JsonNumber) : String :=
 let m := n.mantissa.natAbs
 let sign := if n.mantissa < 0 then "-" else ""
 let exp := n.exponent - (9 + (chars (SFT.Host.IntegerText.render m)).length)
 let d := 10^(n.exponent-exp)
 let l := SFT.Host.IntegerText.render (Int.ofNat (m/d))
 if m%d == 0 && exp == 0 then append sign l else
 let r := String.ofList (((chars (SFT.Host.IntegerText.render (Int.ofNat (d+m%d)))).drop 1).reverse.dropWhile (· == '0')).reverse
 join [sign,l,".",r,if exp == 0 then "" else append "e-" (SFT.Host.IntegerText.render exp)]

private def sep : List Std.Format → Std.Format
 | [] => .nil
 | x::xs => xs.foldl (fun a y => a ++ Std.Format.text "," ++ Std.Format.line ++ y) x
private partial def render : Json → Std.Format
 | .null => "null"
 | .bool b => if b then "true" else "false"
 | .num n => .text (numeral n)
 | .str s => .text (quoted s)
 | .arr xs => .bracket "[" (sep (xs.map render)) "]"
 | .obj xs => .bracket "{" (sep (xs.reverse.map (fun p =>
   Std.Format.group (Std.Format.text (quoted p.1) ++ Std.Format.text ":" ++ Std.Format.line ++ render p.2)))) "}"
def pretty (j : Json) := Std.Format.pretty (render j) 80
partial def compress : Json → String
 | .null => "null"
 | .bool b => if b then "true" else "false"
 | .num n => numeral n
 | .str s => quoted s
 | .arr xs => join ["[",intercalate "," (xs.map compress),"]"]
 | .obj xs => join ["{",intercalate "," (xs.map (fun p => join [quoted p.1,":",compress p.2])),"}"]

private def hexCode (xs : List Char) : Except String (Nat × List Char) := do
 let mut code := 0
 if (xs.take 4).length < 4 then throw "short unicode escape"
 for c in xs.take 4 do
  let v := c.toNat
  if c.isDigit then code := code*16+(v-48)
  else if 65 ≤ v && v ≤ 70 then code := code*16+(v-55)
  else if 97 ≤ v && v ≤ 102 then code := code*16+(v-87)
  else throw "invalid unicode escape"
 return (code,xs.drop 4)
private def readString : Nat → List Char → List Char → Except String (String × List Char)
 | 0,_,_ | _,[],_ => .error "unterminated string"
 | _+1,'"'::xs,acc => .ok (String.ofList acc.reverse,xs)
 | n+1,'\\'::c::xs,acc => do
   if c == 'u' then
    let (a,t) ← hexCode xs
    if 0xd800 ≤ a && a ≤ 0xdbff then
     let '\\'::'u'::t := t | throw "missing low surrogate"
     let (b,t) ← hexCode t
     if b < 0xdc00 || b > 0xdfff then throw "bad low surrogate"
     readString n t (Char.ofNat (65536+(a-0xd800)*1024+(b-0xdc00))::acc)
    else if 0xdc00 ≤ a && a ≤ 0xdfff then throw "unexpected low surrogate"
    else readString n t (Char.ofNat a::acc)
   else
    let some v := (['"','\\','/','b','f','n','r','t'].zip ['"','\\','/','\x08','\x0c','\n','\r','\t']).lookup c | throw "bad escape"
    readString n xs (v::acc)
 | n+1,c::xs,acc => if c.toNat < 32 || c == '\\' then .error "bad string" else readString n xs (c::acc)
private def readNumber (xs : List Char) : Except String (Json × List Char) := do
 let neg := xs.head? == some '-'
 let (w,t) := (if neg then xs.drop 1 else xs).span Char.isDigit
 if w.isEmpty || (w.head? == some '0' && w.length > 1) then throw "invalid number"
 let point := t.head? == some '.'
 let (f,t) := if point then (t.drop 1).span Char.isDigit else ([],t)
 if point && f.isEmpty then throw "missing fractional digits"
 let m := Int.ofNat (Scalar.fieldDigits (w++f))
 let v : Lean.JsonNumber := ⟨if neg then -m else m,f.length⟩
 if t.head? != some 'e' && t.head? != some 'E' then return (.num v,t)
 let t := t.drop 1
 let minus := t.head? == some '-'
 let (ds,t) := (if minus || t.head? == some '+' then t.drop 1 else t).span Char.isDigit
 if ds.isEmpty then throw "missing exponent digits"
 let k := Scalar.fieldDigits ds
 if !minus && k > USize.size then throw "exp too large"
 return (.num (if minus then v.shiftr k else v.shiftl k),t)
private def ws (xs : List Char) := xs.dropWhile Char.isWhitespace
private partial def readValue (ordered : Bool) (budget : Nat) (input : List Char) : Except String (Json × List Char) := do
 match ws input with
 | 'n'::'u'::'l'::'l'::t => return (.null,t)
 | 't'::'r'::'u'::'e'::t => return (.bool true,t)
 | 'f'::'a'::'l'::'s'::'e'::t => return (.bool false,t)
 | '"'::t => let (s,t) ← readString budget t []; return (.str s,t)
 | c::t =>
   if c != '{' && c != '[' then return ← readNumber (c::t)
   let object := c == '{'
   let stop := if object then '}' else ']'
   let mut rest := ws t
   let mut fields := []
   let mut values := []
   if rest.head? == some stop then return (if object then .obj [] else .arr [],rest.drop 1)
   for _ in t do
    let mut key := ""
    if object then
     let '"'::more := rest | throw "object key expected"
     let (k,more) ← readString budget more []
     let ':'::more := ws more | throw "colon expected"
     key := k
     rest := more
    let (v,more) ← readValue ordered budget rest
    if object then fields := (key,v)::fields else values := v::values
    let h::more := ws more | throw "unterminated JSON"
    if h == stop then return (if object then (if ordered then .obj fields.reverse else mkObj fields.reverse) else .arr values.reverse,more)
    if h != ',' then throw "comma expected"
    rest := ws more
   throw "unterminated JSON"
 | [] => throw "expected JSON value"
def parse (s : String) : Except String Json := do
 let (v,t) ← readValue false (s.toUTF8.size+1) (chars s)
 if !(ws t).isEmpty then throw "trailing input"
 return v

-- OpenAlex abstract keys are iterated in document order. A repeated key
-- replaces its value without changing its first position.
def openAlex (s : String) : Except String (String × List String) := do
 let (j,t) ← readValue true (s.toUTF8.size+1) (chars s)
 if !(ws t).isEmpty then throw "trailing input"
 let fields ← j.getObj?
 let mut title := ""
 let mut keys := []
 for (k,v) in fields do
  if SFT.Host.Text.equal k "abstract_inverted_index" then
   match v with
   | .null => keys := []
   | .obj xs => keys := (xs.map Prod.fst).eraseDups
   | _ => throw "abstract index is not an object"
  else if SFT.Host.Text.equal k "title" then
   match v with
   | .null => title := ""
   | .str x => title := x
   | _ => throw "OpenAlex title is not text"
 return (title,keys)
end Json
namespace Json
def getArr? : Json → Except String (Array Json)
 | .arr xs => .ok xs.toArray
 | _ => .error "array expected"
def getBool? : Json → Except String Bool
 | .bool b => .ok b
 | _ => .error "Bool expected"
def getNat? : Json → Except String Nat
 | .num ⟨.ofNat i,0⟩ => .ok i
 | _ => .error "Natural number expected"
class Read (α : Type) where
 read : Json → Except String α
instance : Read String := ⟨getStr?⟩
instance : Read Nat := ⟨getNat?⟩
instance : Read (Array Json) := ⟨getArr?⟩
def getObjValAs? (j : Json) (α : Type) [Read α] (k : String) : Except String α :=
 Read.read (j.getObjValD k)
end Json

class Encode (α : Type) where
 encode : α → Json
def toJson {α : Type} [Encode α] (x : α) := Encode.encode x
instance : Encode Json := ⟨id⟩
instance : Encode String := ⟨Json.str⟩
instance : Encode Bool := ⟨Json.bool⟩
instance : Encode Nat := ⟨fun n => .num ⟨Int.ofNat n,0⟩⟩
instance : Encode Int := ⟨fun n => .num ⟨n,0⟩⟩
instance {α : Type} [Encode α] : Encode (List α) := ⟨fun l => .arr (l.map toJson)⟩
instance {α : Type} [Encode α] : Encode (Array α) := ⟨fun a => toJson a.toList⟩
instance {α : Type} [Encode α] : Encode (Option α) := ⟨fun x => (x.map toJson).getD .null⟩

def println {α : Type} [ToString α] (x : α) : IO Unit := do
 (← IO.getStdout).putStr (Utf8Append.append (toString x) "\n")
end SFT.Host.EntryIO
