import SFT.Host.IntegerText
namespace SFT.Host.KernelRepr

private def quotedChar (c : Char) : String :=
  if c = '\n' then "\\n"
  else if c = '\t' then "\\t"
  else if c = '\\' then "\\\\"
  else if c = '"' then "\\\""
  else if c.toNat ≤ 31 ∨ c = '\x7f' then
    let hex := fun n => String.ofList [Nat.digitChar n]
    String.Internal.append "\\x" (String.Internal.append (hex (c.toNat / 16)) (hex (c.toNat % 16)))
  else String.ofList [c]

def stringFormat (s : String) : Std.Format :=
  if String.Internal.isEmpty s then "\"\""
  else Std.Format.text (String.Internal.append
    (String.Internal.foldl (fun acc c => String.Internal.append acc (quotedChar c)) "\"" s) "\"")

private def joinFormats {α : Type u} (fmt : α → Std.Format) (sep : Std.Format) :
    List α → Std.Format
  | [] => .nil
  | x :: xs => xs.foldl (fun acc y => acc ++ sep ++ fmt y) (fmt x)

private def listFormat {α : Type u} [Repr α] (wrap : String → Std.Format → String → Std.Format) :
    List α → Std.Format
  | [] => "[]"
  | x :: xs => wrap "[" (joinFormats repr ("," ++ Std.Format.line) (x :: xs)) "]"

def integerFormat (i : Int) (prec : Nat) : Std.Format :=
  let text := Std.Format.text (IntegerText.render i)
  if i < 0 then Repr.addAppParen text prec else text

def charFormat (c : Char) : Std.Format :=
  let body := if c = '\'' then "\\'" else quotedChar c
  Std.Format.text (String.Internal.append (String.Internal.append "'" body) "'")

def rationalFormat (r : Rat) : Std.Format :=
  if r.den = 1 then integerFormat r.num 0
  else
    let leadingText := Utf8Append.append "(" (IntegerText.render r.num)
    Std.Format.text (Utf8Append.append (Utf8Append.append leadingText " : Rat)/") r.den.repr)

def arrayFormat {α : Type u} [Repr α] (xs : Array α) : Std.Format :=
  if xs.size == 0 then "#[]"
  else Std.Format.bracketFill "#[" (joinFormats repr ("," ++ Std.Format.line) xs.toList) "]"

scoped instance : Repr Char := ⟨fun c _ => charFormat c⟩
scoped instance : Repr Rat := ⟨fun r _ => rationalFormat r⟩
scoped instance {α : Type u} [Repr α] : Repr (Array α) := ⟨fun xs _ => arrayFormat xs⟩

scoped instance : Repr Int := ⟨integerFormat⟩
scoped instance : Repr String := ⟨fun s _ => stringFormat s⟩
scoped instance {α : Type u} [Repr α] : Repr (List α) :=
  ⟨fun xs _ => listFormat Std.Format.bracket xs⟩
scoped instance {α : Type u} [Repr α] [ReprAtom α] : Repr (List α) :=
  ⟨fun xs _ => listFormat Std.Format.bracketFill xs⟩
scoped instance {α : Type u} {β : Type v} [Repr α] [ReprTuple β] : Repr (α × β) :=
  ⟨fun (a,b) _ => Std.Format.bracket "("
    (joinFormats id ("," ++ Std.Format.line) (reprTuple b [repr a]).reverse) ")"⟩

end SFT.Host.KernelRepr
