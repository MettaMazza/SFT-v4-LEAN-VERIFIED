import SFT.InformationScience.CompressionPrefix
import SFT.Applications.FoldProse.Semantics

/-!
# FoldProse Layer 9: Prefix-Free SFT-VM Bytecode & Canonical Codec

Zero-axiom prefix-free stack-machine instruction set grounded in
`SFT.InformationScience.CompressionPrefix`:
- Every opcode and structural delimiter forms a verified prefix-free codebook
  (`opcodeCodebookPrefixFree`) with unique decodability (`opcodeStreamUniqueParse`).
- Zero semantic `0` numerals appear anywhere in the canonical `.sftbc` wire format:
  zero arities encode as `EMPTY`, positive arities as `N <pos>`, booleans as `T`/`F`.
- Exact linear-time `ByteArray` line splitting and balanced `textJoinList` serialization.
-/

namespace SFT.Applications.FoldProse.Bytecode

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.InformationScience.CompressionDescription
open SFT.InformationScience.CompressionPrefix
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Semantics

/-! ### 1. Structured Stack-Machine Instruction Set (`Instr`) -/

set_option genInjectivity false in
inductive Instr where
  | iPushCount : Count → Instr
  | iPushPart : Part → Instr
  | iPushRatio : PositiveFraction → Instr
  | iPushEmptyOne : Instr
  | iPushBool : Bool → Instr
  | iPushText : String → Instr
  | iPushEmptyList : Instr
  | iLoadVar : String → Instr
  | iUnOp : UnOp → Instr
  | iBinOp : BinOp → Instr
  | iListSet : Instr
  | iTextSlice : Instr
  | iMakeRecord : String → List String → Instr
  | iGetField : String → Instr
  | iMakeChoice : String → String → Nat → Instr
  | iCall : String → Nat → Instr
  | iReadLine : Instr
  | iReadSource : Instr
  | iLetVar : String → Instr
  | iSetVar : String → Instr
  | iSay : Instr
  | iReturn : Instr
  | iIf : List Instr → List Instr → Instr
  | iWhile : List Instr → List Instr → Instr
  | iCheck : List (String × List String × List Instr) → Instr

set_option genInjectivity false in
structure VMFn where
  name : String
  params : List String
  body : List Instr

theorem VMFn.mk.inj {n1 n2 : String} {p1 p2 : List String} {b1 b2 : List Instr}
    (h : VMFn.mk n1 p1 b1 = VMFn.mk n2 p2 b2) : n1 = n2 ∧ p1 = p2 ∧ b1 = b2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

set_option genInjectivity false in
structure VMProgram where
  functions : List VMFn

theorem VMProgram.mk.inj {f1 f2 : List VMFn}
    (h : VMProgram.mk f1 = VMProgram.mk f2) : f1 = f2 := by
  cases h; rfl

def lookupVMFn : List VMFn → String → Option VMFn
  | [], _ => none
  | f :: fs, name => if strEq f.name name then some f else lookupVMFn fs name

/-! ### 2. Prefix-Free Opcode Codebook Proof (`CompressionPrefix`) -/

def opcodeCodebook : List Word :=
  [ ["PC"], ["PP"], ["PR"], ["PE"], ["PB"], ["PT"], ["PL"], ["LV"],
    ["UO"], ["BO"], ["LS"], ["TS"], ["MR"], ["GF"], ["MC"], ["CL"],
    ["RL"], ["RS"], ["LT"], ["ST"], ["SY"], ["RT"], ["IF"], ["WH"], ["CK"],
    ["FN"], ["P"], ["F"], ["ARM"], ["B"], ["DO"], ["ELSE"], ["END"], ["HALT"] ]

theorem opcodeCodebookPrefixFree : prefixFree opcodeCodebook = true := rfl

theorem opcodeStreamUniqueParse (left right : List Word)
    (hl : ∀ w, w ∈ left → w ∈ opcodeCodebook)
    (hr : ∀ w, w ∈ right → w ∈ opcodeCodebook)
    (eq : concatenate left = concatenate right) : left = right :=
  uniqueParse opcodeCodebook opcodeCodebookPrefixFree left right hl hr eq

/-! ### 3. Unary & Binary Operation Mnemonic Tags -/

def unOpTag : UnOp → String
  | .uNot => "NOT"
  | .uFold => "FLD"
  | .uLowerPreimage => "LPR"
  | .uUpperPreimage => "UPR"
  | .uMirror => "MIR"
  | .uIsProper => "PRP"
  | .uPartNum => "PNM"
  | .uPartDen => "PDN"
  | .uPartToRatio => "PTR"
  | .uRatioNum => "RNM"
  | .uRatioDen => "RDN"
  | .uReciprocal => "RCP"
  | .uForward => "FWD"
  | .uCounter => "CTR"
  | .uNegate => "NEG"
  | .uIsEmptyOne => "IEO"
  | .uShow => "SHW"
  | .uTextEmpty => "TEM"
  | .uListEmpty => "LEM"
  | .uCharFromCode => "CFC"
  | .uListHead => "LHD"
  | .uListTail => "LTL"
  | .uListReverse => "LRV"
  | .uTextJoin => "TJN"

def parseUnOpTag (s : String) : Except String UnOp :=
  if strEq s "NOT" then .ok .uNot
  else if strEq s "FLD" then .ok .uFold
  else if strEq s "LPR" then .ok .uLowerPreimage
  else if strEq s "UPR" then .ok .uUpperPreimage
  else if strEq s "MIR" then .ok .uMirror
  else if strEq s "PRP" then .ok .uIsProper
  else if strEq s "PNM" then .ok .uPartNum
  else if strEq s "PDN" then .ok .uPartDen
  else if strEq s "PTR" then .ok .uPartToRatio
  else if strEq s "RNM" then .ok .uRatioNum
  else if strEq s "RDN" then .ok .uRatioDen
  else if strEq s "RCP" then .ok .uReciprocal
  else if strEq s "FWD" then .ok .uForward
  else if strEq s "CTR" then .ok .uCounter
  else if strEq s "NEG" then .ok .uNegate
  else if strEq s "IEO" then .ok .uIsEmptyOne
  else if strEq s "SHW" then .ok .uShow
  else if strEq s "TEM" then .ok .uTextEmpty
  else if strEq s "LEM" then .ok .uListEmpty
  else if strEq s "CFC" then .ok .uCharFromCode
  else if strEq s "LHD" then .ok .uListHead
  else if strEq s "LTL" then .ok .uListTail
  else if strEq s "LRV" then .ok .uListReverse
  else if strEq s "TJN" then .ok .uTextJoin
  else .error (strApp "unknown unary op tag: " s)

theorem unOpTag_roundtrip (op : UnOp) : parseUnOpTag (unOpTag op) = .ok op := by
  cases op <;> rfl

def binOpTag : BinOp → String
  | .bAdd => "ADD"
  | .bSub => "SUB"
  | .bMul => "MUL"
  | .bDiv => "DIV"
  | .bQuo => "QUO"
  | .bHeldRem => "HRM"
  | .bIsMultiple => "IMU"
  | .bTake => "TAK"
  | .bMakePart => "MKP"
  | .bMakeRatio => "MKR"
  | .bEq => "EQ"
  | .bNeq => "NEQ"
  | .bLt => "LT"
  | .bGt => "GT"
  | .bLe => "LE"
  | .bGe => "GE"
  | .bAnd => "AND"
  | .bOr => "OR"
  | .bJoin => "JON"
  | .bTextHas => "THS"
  | .bCharCode => "CHC"
  | .bListHas => "LHS"
  | .bListGet => "LGT"
  | .bListPush => "LPS"
  | .bListPrepend => "LPP"

def parseBinOpTag (s : String) : Except String BinOp :=
  if strEq s "ADD" then .ok .bAdd
  else if strEq s "SUB" then .ok .bSub
  else if strEq s "MUL" then .ok .bMul
  else if strEq s "DIV" then .ok .bDiv
  else if strEq s "QUO" then .ok .bQuo
  else if strEq s "HRM" then .ok .bHeldRem
  else if strEq s "IMU" then .ok .bIsMultiple
  else if strEq s "TAK" then .ok .bTake
  else if strEq s "MKP" then .ok .bMakePart
  else if strEq s "MKR" then .ok .bMakeRatio
  else if strEq s "EQ" then .ok .bEq
  else if strEq s "NEQ" then .ok .bNeq
  else if strEq s "LT" then .ok .bLt
  else if strEq s "GT" then .ok .bGt
  else if strEq s "LE" then .ok .bLe
  else if strEq s "GE" then .ok .bGe
  else if strEq s "AND" then .ok .bAnd
  else if strEq s "OR" then .ok .bOr
  else if strEq s "JON" then .ok .bJoin
  else if strEq s "THS" then .ok .bTextHas
  else if strEq s "CHC" then .ok .bCharCode
  else if strEq s "LHS" then .ok .bListHas
  else if strEq s "LGT" then .ok .bListGet
  else if strEq s "LPS" then .ok .bListPush
  else if strEq s "LPP" then .ok .bListPrepend
  else .error (strApp "unknown binary op tag: " s)

theorem binOpTag_roundtrip (op : BinOp) : parseBinOpTag (binOpTag op) = .ok op := by
  cases op <;> rfl

/-! ### 4. Canonical `.sftbc` String Escaping & Encoding (Zero Semantic `0`) -/

def encodeArity : Nat → String
  | 0 => "EMPTY"
  | n + 1 => strApp "N " (natToText (n + 1))

def escapeTextCharsRev : List Char → List Char → List Char
  | [], acc => acc.reverse
  | c :: cs, acc =>
    let n := c.toNat
    if n == 10 then escapeTextCharsRev cs (Char.ofNat 110 :: Char.ofNat 92 :: acc)
    else if n == 9 then escapeTextCharsRev cs (Char.ofNat 116 :: Char.ofNat 92 :: acc)
    else if n == 13 then escapeTextCharsRev cs (Char.ofNat 114 :: Char.ofNat 92 :: acc)
    else if n == 34 then escapeTextCharsRev cs (Char.ofNat 34 :: Char.ofNat 92 :: acc)
    else if n == 92 then escapeTextCharsRev cs (Char.ofNat 92 :: Char.ofNat 92 :: acc)
    else escapeTextCharsRev cs (c :: acc)

def encodeEscapedText (s : String) : String :=
  strApp "\"" (strApp (String.ofList (escapeTextCharsRev (SFT.Host.Text.chars s) [])) "\"")

def encodeFieldsRev : List String → List String → List String
  | [], acc => acc
  | f :: fs, acc => encodeFieldsRev fs (strApp "F " f :: acc)

def encodeBindersRev : List String → List String → List String
  | [], acc => acc
  | b :: bs, acc => encodeBindersRev bs (strApp "B " b :: acc)

def encodeParamsRev : List String → List String → List String
  | [], acc => acc
  | p :: ps, acc => encodeParamsRev ps (strApp "P " p :: acc)

mutual
  def encodeInstrRev : Instr → List String → List String
    | .iPushCount c, acc => strApp "PC " (natToText c.val) :: acc
    | .iPushPart p, acc => strApp "PP " (strApp (natToText p.numerator) (strApp " " (natToText p.denominator))) :: acc
    | .iPushRatio r, acc => strApp "PR " (strApp (natToText r.numerator) (strApp " " (natToText r.denominator))) :: acc
    | .iPushEmptyOne, acc => "PE" :: acc
    | .iPushBool true, acc => "PB T" :: acc
    | .iPushBool false, acc => "PB F" :: acc
    | .iPushText s, acc => strApp "PT " (encodeEscapedText s) :: acc
    | .iPushEmptyList, acc => "PL" :: acc
    | .iLoadVar v, acc => strApp "LV " v :: acc
    | .iUnOp op, acc => strApp "UO " (unOpTag op) :: acc
    | .iBinOp op, acc => strApp "BO " (binOpTag op) :: acc
    | .iListSet, acc => "LS" :: acc
    | .iTextSlice, acc => "TS" :: acc
    | .iMakeRecord rname fields, acc =>
      let acc1 := strApp "MR " rname :: acc
      let acc2 := encodeFieldsRev fields acc1
      "END" :: acc2
    | .iGetField fname, acc => strApp "GF " fname :: acc
    | .iMakeChoice cname vname arity, acc =>
      strApp "MC " (strApp cname (strApp " " (strApp vname (strApp " " (encodeArity arity))))) :: acc
    | .iCall fname arity, acc =>
      strApp "CL " (strApp fname (strApp " " (encodeArity arity))) :: acc
    | .iReadLine, acc => "RL" :: acc
    | .iReadSource, acc => "RS" :: acc
    | .iLetVar v, acc => strApp "LT " v :: acc
    | .iSetVar v, acc => strApp "ST " v :: acc
    | .iSay, acc => "SY" :: acc
    | .iReturn, acc => "RT" :: acc
    | .iIf tb eb, acc =>
      let acc1 := "IF" :: acc
      let acc2 := encodeInstrsRev tb acc1
      let acc3 := "ELSE" :: acc2
      let acc4 := encodeInstrsRev eb acc3
      "END" :: acc4
    | .iWhile cb bb, acc =>
      let acc1 := "WH" :: acc
      let acc2 := encodeInstrsRev cb acc1
      let acc3 := "DO" :: acc2
      let acc4 := encodeInstrsRev bb acc3
      "END" :: acc4
    | .iCheck arms, acc =>
      let acc1 := "CK" :: acc
      let acc2 := encodeCheckArmsRev arms acc1
      "END" :: acc2

  def encodeInstrsRev : List Instr → List String → List String
    | [], acc => acc
    | i :: rest, acc => encodeInstrsRev rest (encodeInstrRev i acc)

  def encodeCheckArmsRev : List (String × List String × List Instr) → List String → List String
    | [], acc => acc
    | (vname, binders, body) :: rest, acc =>
      let acc1 := strApp "ARM " vname :: acc
      let acc2 := encodeBindersRev binders acc1
      let acc3 := "DO" :: acc2
      let acc4 := encodeInstrsRev body acc3
      let acc5 := "END" :: acc4
      encodeCheckArmsRev rest acc5
end

def encodeVMFnRev (f : VMFn) (acc : List String) : List String :=
  let acc1 := strApp "FN " f.name :: acc
  let acc2 := encodeParamsRev f.params acc1
  let acc3 := "DO" :: acc2
  let acc4 := encodeInstrsRev f.body acc3
  "END" :: acc4

def encodeVMFnsRev : List VMFn → List String → List String
  | [], acc => acc
  | f :: fs, acc => encodeVMFnsRev fs (encodeVMFnRev f acc)

def encodeLines (p : VMProgram) : List String :=
  let acc1 := ["SFTBC 1"]
  let acc2 := encodeVMFnsRev p.functions acc1
  ("HALT" :: acc2).reverse

def insertNewlinesRev : List String → List String → List String
  | [], acc => acc
  | x :: xs, acc =>
    match xs with
    | [] => (x :: acc).reverse
    | _ :: _ => insertNewlinesRev xs ("\n" :: x :: acc)

def encodeProgram (p : VMProgram) : String :=
  textJoinList (insertNewlinesRev (encodeLines p) [])

/-! ### 5. Fast Linear-Time `.sftbc` Decoder -/

def splitLinesAux (ba : ByteArray) : Nat → Nat → Nat → List String → List String
  | 0, start, cur, acc =>
    let len := cur - start
    let line := if len == 0 then "" else String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
    (line :: acc).reverse
  | rem + 1, start, cur, acc =>
    if h : cur < ba.size then
      let b := (ba.get cur h).toNat
      if b == 10 then
        let len := cur - start
        let line := if len == 0 then "" else String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
        splitLinesAux ba rem (cur + 1) (cur + 1) (line :: acc)
      else
        splitLinesAux ba rem start (cur + 1) acc
    else
      let len := cur - start
      let line := if len == 0 then "" else String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
      (line :: acc).reverse

def splitLines (s : String) : List String :=
  let ba := s.toByteArray
  if ba.size == 0 then []
  else splitLinesAux ba ba.size 0 0 []

def splitSpacesAux (ba : ByteArray) : Nat → Nat → Nat → List String → List String
  | 0, start, cur, acc =>
    let len := cur - start
    if len == 0 then acc.reverse
    else
      let tok := String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
      (tok :: acc).reverse
  | rem + 1, start, cur, acc =>
    if h : cur < ba.size then
      let b := (ba.get cur h).toNat
      if b == 32 then
        let len := cur - start
        if len == 0 then
          splitSpacesAux ba rem (cur + 1) (cur + 1) acc
        else
          let tok := String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
          splitSpacesAux ba rem (cur + 1) (cur + 1) (tok :: acc)
      else
        splitSpacesAux ba rem start (cur + 1) acc
    else
      let len := cur - start
      if len == 0 then acc.reverse
      else
        let tok := String.ofList (SFT.Host.Text.decode len (extractBytesAux ba len start []))
        (tok :: acc).reverse

def splitSpaces (s : String) : List String :=
  let ba := s.toByteArray
  splitSpacesAux ba ba.size 0 0 []

def parsePosCountTextAux (ba : ByteArray) : Nat → Nat → Nat → Except String Nat
  | 0, _, acc => .ok acc
  | rem + 1, idx, acc =>
    if h : idx < ba.size then
      let b := (ba.get idx h).toNat
      if 48 ≤ b && b ≤ 57 then
        parsePosCountTextAux ba rem (idx + 1) (acc * 10 + (b - 48))
      else .error "invalid digit in positive count"
    else .ok acc

def parsePosCountText (s : String) : Except String Count :=
  let ba := s.toByteArray
  if ba.size == 0 then .error "empty positive count"
  else
    match parsePosCountTextAux ba ba.size 0 0 with
    | .error e => .error e
    | .ok n =>
      match mkCount? n with
      | none => .error "zero count forbidden in SFT bytecode"
      | some c => .ok c

def unescapeLoop (ba : ByteArray) : Nat → Nat → List UInt8 → Except String String
  | 0, _, _ => .error "unterminated string literal in PT instruction"
  | rem + 1, idx, acc =>
    if h : idx < ba.size then
      let byte := ba.get idx h
      let b := byte.toNat
      if b == 34 then
        if idx + 1 == ba.size then
          let bs := acc.reverse
          .ok (String.ofList (SFT.Host.Text.decode bs.length bs))
        else .error "trailing characters after closing quote in PT instruction"
      else if b == 92 then
        let nextIdx := idx + 1
        if h2 : nextIdx < ba.size then
          let nbyte := ba.get nextIdx h2
          let nb := nbyte.toNat
          let outByte :=
            if nb == 110 then UInt8.ofNat 10
            else if nb == 116 then UInt8.ofNat 9
            else if nb == 114 then UInt8.ofNat 13
            else if nb == 34 then UInt8.ofNat 34
            else if nb == 92 then UInt8.ofNat 92
            else nbyte
          unescapeLoop ba rem (nextIdx + 1) (outByte :: acc)
        else .error "dangling escape in PT instruction"
      else
        unescapeLoop ba rem (idx + 1) (byte :: acc)
    else .error "unterminated string literal in PT instruction"

def parsePTLine (line : String) : Except String String :=
  let ba := line.toByteArray
  -- Must start with `PT "` (bytes 80, 84, 32, 34)
  if h0 : 3 < ba.size then
    let b0 := (ba.get 0 (Nat.lt_trans (by decide : 0 < 3) h0)).toNat
    let b1 := (ba.get 1 (Nat.lt_trans (by decide : 1 < 3) h0)).toNat
    let b2 := (ba.get 2 (Nat.lt_trans (by decide : 2 < 3) h0)).toNat
    let b3 := (ba.get 3 h0).toNat
    if b0 == 80 && b1 == 84 && b2 == 32 && b3 == 34 then
      unescapeLoop ba (ba.size + 1) 4 []
    else .error "malformed PT instruction header"
  else .error "malformed PT instruction (too short)"

def parseArityTokens : List String → Except String Nat
  | [] => .error "missing arity specification"
  | tok :: rest =>
    if strEq tok "EMPTY" then
      match rest with
      | [] => .ok 0
      | _ :: _ => .error "unexpected tokens after EMPTY arity"
    else if strEq tok "N" then
      match rest with
      | [] => .error "expected count after N"
      | nStr :: tail =>
        match tail with
        | [] =>
          match parsePosCountText nStr with
          | .error e => .error e
          | .ok c => .ok c.val
        | _ :: _ => .error "unexpected tokens after N count"
    else .error (strApp "expected EMPTY or N arity, got: " tok)

def decodeFields : Nat → List String → List String → Except String (List String × List String)
  | 0, _, _ => .error "record field decoder fuel exhausted"
  | fuel + 1, lines, acc =>
    match lines with
    | [] => .error "unexpected end of bytecode inside MR record fields"
    | line :: rest =>
      if strEq line "END" then .ok (acc.reverse, rest)
      else
        match splitSpaces line with
        | [] => .error "empty line inside MR record fields"
        | tag :: tail =>
          if strEq tag "F" then
            match tail with
            | [] => .error "missing field name after F"
            | fname :: extra =>
              match extra with
              | [] => decodeFields fuel rest (fname :: acc)
              | _ :: _ => .error "unexpected extra tokens on F line"
          else .error (strApp "expected F or END in MR, got: " line)

def decodeBinders : Nat → List String → List String → Except String (List String × List String)
  | 0, _, _ => .error "binder decoder fuel exhausted"
  | fuel + 1, lines, acc =>
    match lines with
    | [] => .error "unexpected end of bytecode inside ARM binders"
    | line :: rest =>
      if strEq line "DO" then .ok (acc.reverse, rest)
      else
        match splitSpaces line with
        | [] => .error "empty line inside ARM binders"
        | tag :: tail =>
          if strEq tag "B" then
            match tail with
            | [] => .error "missing binder name after B"
            | bname :: extra =>
              match extra with
              | [] => decodeBinders fuel rest (bname :: acc)
              | _ :: _ => .error "unexpected extra tokens on B line"
          else .error (strApp "expected B or DO in ARM, got: " line)

def decodeParams : Nat → List String → List String → Except String (List String × List String)
  | 0, _, _ => .error "param decoder fuel exhausted"
  | fuel + 1, lines, acc =>
    match lines with
    | [] => .error "unexpected end of bytecode inside FN params"
    | line :: rest =>
      if strEq line "DO" then .ok (acc.reverse, rest)
      else
        match splitSpaces line with
        | [] => .error "empty line inside FN params"
        | tag :: tail =>
          if strEq tag "P" then
            match tail with
            | [] => .error "missing param name after P"
            | pname :: extra =>
              match extra with
              | [] => decodeParams fuel rest (pname :: acc)
              | _ :: _ => .error "unexpected extra tokens on P line"
          else .error (strApp "expected P or DO in FN, got: " line)

mutual
  def decodeInstrBlock : Nat → String → List String → List Instr →
      Except String (List Instr × List String)
    | 0, _, _, _ => .error "instruction decoder fuel exhausted"
    | fuel + 1, stopTag, lines, acc =>
      match lines with
      | [] => .error (strApp "unexpected end of bytecode, expected " stopTag)
      | line :: rest =>
        if strEq line stopTag then .ok (acc.reverse, rest)
        else
          match decodeOneInstr fuel line rest with
          | .error e => .error e
          | .ok (ins, rest1) => decodeInstrBlock fuel stopTag rest1 (ins :: acc)

  def decodeOneInstr : Nat → String → List String → Except String (Instr × List String)
    | 0, _, _ => .error "instruction decoder fuel exhausted"
    | fuel + 1, line, rest =>
      if strEq line "PE" then .ok (.iPushEmptyOne, rest)
      else if strEq line "PB T" then .ok (.iPushBool true, rest)
      else if strEq line "PB F" then .ok (.iPushBool false, rest)
      else if strEq line "PL" then .ok (.iPushEmptyList, rest)
      else if strEq line "LS" then .ok (.iListSet, rest)
      else if strEq line "TS" then .ok (.iTextSlice, rest)
      else if strEq line "RL" then .ok (.iReadLine, rest)
      else if strEq line "RS" then .ok (.iReadSource, rest)
      else if strEq line "SY" then .ok (.iSay, rest)
      else if strEq line "RT" then .ok (.iReturn, rest)
      else if strEq line "IF" then
        match decodeInstrBlock fuel "ELSE" rest [] with
        | .error e => .error e
        | .ok (tb, r1) =>
          match decodeInstrBlock fuel "END" r1 [] with
          | .error e => .error e
          | .ok (eb, r2) => .ok (.iIf tb eb, r2)
      else if strEq line "WH" then
        match decodeInstrBlock fuel "DO" rest [] with
        | .error e => .error e
        | .ok (cb, r1) =>
          match decodeInstrBlock fuel "END" r1 [] with
          | .error e => .error e
          | .ok (bb, r2) => .ok (.iWhile cb bb, r2)
      else if strEq line "CK" then
        match decodeCheckArms fuel rest [] with
        | .error e => .error e
        | .ok (arms, r1) => .ok (.iCheck arms, r1)
      else
        match splitSpaces line with
        | [] => .error "blank line in instruction block"
        | tag :: args =>
          if strEq tag "PT" then
            match parsePTLine line with
            | .error e => .error e
            | .ok txt => .ok (.iPushText txt, rest)
          else if strEq tag "PC" then
            match args with
            | [] => .error "PC requires a count"
            | a :: extra =>
              match extra with
              | [] =>
                match parsePosCountText a with
                | .error e => .error e
                | .ok c => .ok (.iPushCount c, rest)
              | _ :: _ => .error "PC takes exactly 1 argument"
          else if strEq tag "PP" then
            match args with
            | [] => .error "PP requires numerator and denominator"
            | a :: t1 =>
              match t1 with
              | [] => .error "PP requires denominator"
              | b :: t2 =>
                match t2 with
                | [] =>
                  match parsePosCountText a with
                  | .error e => .error e
                  | .ok n =>
                    match parsePosCountText b with
                    | .error e => .error e
                    | .ok d =>
                      match partFromCounts n d with
                      | .error e => .error e
                      | .ok p => .ok (.iPushPart p, rest)
                | _ :: _ => .error "PP takes exactly 2 arguments"
          else if strEq tag "PR" then
            match args with
            | [] => .error "PR requires numerator and denominator"
            | a :: t1 =>
              match t1 with
              | [] => .error "PR requires denominator"
              | b :: t2 =>
                match t2 with
                | [] =>
                  match parsePosCountText a with
                  | .error e => .error e
                  | .ok n =>
                    match parsePosCountText b with
                    | .error e => .error e
                    | .ok d => .ok (.iPushRatio (ratioFromCounts n d), rest)
                | _ :: _ => .error "PR takes exactly 2 arguments"
          else if strEq tag "LV" then
            match args with
            | [] => .error "LV requires variable name"
            | v :: extra =>
              match extra with
              | [] => .ok (.iLoadVar v, rest)
              | _ :: _ => .error "LV takes 1 argument"
          else if strEq tag "UO" then
            match args with
            | [] => .error "UO requires op tag"
            | opStr :: extra =>
              match extra with
              | [] =>
                match parseUnOpTag opStr with
                | .error e => .error e
                | .ok op => .ok (.iUnOp op, rest)
              | _ :: _ => .error "UO takes 1 argument"
          else if strEq tag "BO" then
            match args with
            | [] => .error "BO requires op tag"
            | opStr :: extra =>
              match extra with
              | [] =>
                match parseBinOpTag opStr with
                | .error e => .error e
                | .ok op => .ok (.iBinOp op, rest)
              | _ :: _ => .error "BO takes 1 argument"
          else if strEq tag "MR" then
            match args with
            | [] => .error "MR requires record name"
            | rname :: extra =>
              match extra with
              | [] =>
                match decodeFields (fuel + 1) rest [] with
                | .error e => .error e
                | .ok (fields, r1) => .ok (.iMakeRecord rname fields, r1)
              | _ :: _ => .error "MR takes 1 argument"
          else if strEq tag "GF" then
            match args with
            | [] => .error "GF requires field name"
            | fname :: extra =>
              match extra with
              | [] => .ok (.iGetField fname, rest)
              | _ :: _ => .error "GF takes 1 argument"
          else if strEq tag "MC" then
            match args with
            | [] => .error "MC requires choice name, variant name, arity"
            | cname :: t1 =>
              match t1 with
              | [] => .error "MC requires variant name and arity"
              | vname :: t2 =>
                match parseArityTokens t2 with
                | .error e => .error e
                | .ok ar => .ok (.iMakeChoice cname vname ar, rest)
          else if strEq tag "CL" then
            match args with
            | [] => .error "CL requires function name and arity"
            | fname :: t1 =>
              match parseArityTokens t1 with
              | .error e => .error e
              | .ok ar => .ok (.iCall fname ar, rest)
          else if strEq tag "LT" then
            match args with
            | [] => .error "LT requires variable name"
            | v :: extra =>
              match extra with
              | [] => .ok (.iLetVar v, rest)
              | _ :: _ => .error "LT takes 1 argument"
          else if strEq tag "ST" then
            match args with
            | [] => .error "ST requires variable name"
            | v :: extra =>
              match extra with
              | [] => .ok (.iSetVar v, rest)
              | _ :: _ => .error "ST takes 1 argument"
          else .error (strApp "unknown SFT-VM opcode: " line)

  def decodeCheckArms : Nat → List String → List (String × List String × List Instr) →
      Except String (List (String × List String × List Instr) × List String)
    | 0, _, _ => .error "check arm decoder fuel exhausted"
    | fuel + 1, lines, acc =>
      match lines with
      | [] => .error "unexpected end of bytecode inside CK arms"
      | line :: rest =>
        if strEq line "END" then .ok (acc.reverse, rest)
        else
          match splitSpaces line with
          | [] => .error "empty line inside CK"
          | tag :: tail =>
            if strEq tag "ARM" then
              match tail with
              | [] => .error "ARM requires variant name"
              | vname :: extra =>
                match extra with
                | [] =>
                  match decodeBinders (fuel + 1) rest [] with
                  | .error e => .error e
                  | .ok (bs, r1) =>
                    match decodeInstrBlock fuel "END" r1 [] with
                    | .error e => .error e
                    | .ok (body, r2) => decodeCheckArms fuel r2 ((vname, bs, body) :: acc)
                | _ :: _ => .error "ARM takes 1 argument"
            else .error (strApp "expected ARM or END in CK, got: " line)
end

def decodeVMFns : Nat → List String → List VMFn → Except String (List VMFn)
  | 0, _, _ => .error "function decoder fuel exhausted"
  | fuel + 1, lines, acc =>
    match lines with
    | [] => .error "unexpected end of bytecode, expected HALT"
    | line :: rest =>
      if strEq line "HALT" then
        match rest with
        | [] => .ok acc.reverse
        | tailLine :: tailRest =>
          if strEq tailLine "" then
            match tailRest with
            | [] => .ok acc.reverse
            | _ :: _ => .error "unexpected trailing bytecode after HALT"
          else .error "unexpected trailing bytecode after HALT"
      else
        match splitSpaces line with
        | [] => .error "empty line at top level of bytecode"
        | tag :: tail =>
          if strEq tag "FN" then
            match tail with
            | [] => .error "FN requires function name"
            | fname :: extra =>
              match extra with
              | [] =>
                match decodeParams (fuel + 1) rest [] with
                | .error e => .error e
                | .ok (ps, r1) =>
                  match decodeInstrBlock (fuel + 1) "END" r1 [] with
                  | .error e => .error e
                  | .ok (body, r2) => decodeVMFns fuel r2 (⟨fname, ps, body⟩ :: acc)
              | _ :: _ => .error "FN takes 1 argument"
          else .error (strApp "expected FN or HALT, got: " line)

def decodeLines (lines : List String) : Except String VMProgram :=
  match lines with
  | [] => .error "empty SFT-VM bytecode"
  | hdr :: rest =>
    if strEq hdr "SFTBC 1" then
      match decodeVMFns (lines.length + 4) rest [] with
      | .error e => .error e
      | .ok fns => .ok ⟨fns⟩
    else .error (strApp "invalid SFT-VM bytecode header: " hdr)

def decodeProgram (src : String) : Except String VMProgram :=
  decodeLines (splitLines src)

/-! ### 6. Zero-Axiom Bytecode Codec Witness -/

def sampleHelloVM : VMProgram :=
  ⟨[⟨"main", [], [
    .iPushText "Hello, FoldProse!",
    .iSay,
    .iPushCount countOne,
    .iReturn
  ]⟩]⟩

theorem sampleHelloCodecRoundTrip :
    decodeProgram (encodeProgram sampleHelloVM) = .ok sampleHelloVM := rfl

end SFT.Applications.FoldProse.Bytecode
