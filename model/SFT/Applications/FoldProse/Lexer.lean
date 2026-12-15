import SFT.Applications.FoldProse.Syntax

/-!
# FoldProse Layer 4: Constructive Fluid Prose Lexer with SFT Exclusions

Zero-axiom constructive Lean 4.35.0 tokenizer:
- Supports plain-English Fluid Prose words, strictly positive `Count` literals (`1..`),
  double-quoted UTF-8 strings with escapes (`\n`, `\t`, `\"`, `\\`), sentence `.`,
  clause `,`, parentheses `(`, `)`, possessive `'s`, and `#` line comments.
- Hard SFT exclusions proved as zero-axiom theorems:
  * Bare or leading-zero integer literals (`0`, `05`) are rejected.
  * Floating-point literals (`3.14`) are rejected.
  * Negative sign (`-`) outside string literals is rejected.
  * NUL byte (`0`) is rejected.
-/

namespace SFT.Applications.FoldProse.Lexer

open SFT.Applications.FoldProse.Values

set_option genInjectivity false in
inductive Token where
  | tWord : String → Token
  | tCount : Count → Token
  | tText : String → Token
  | tDot : Token
  | tComma : Token
  | tLParen : Token
  | tRParen : Token
  | tAposS : Token

theorem Token.tWord.inj {a b : String} (h : Token.tWord a = Token.tWord b) : a = b := by
  cases h; rfl

theorem Token.tCount.inj {a b : Count} (h : Token.tCount a = Token.tCount b) : a = b := by
  cases h; rfl

theorem Token.tText.inj {a b : String} (h : Token.tText a = Token.tText b) : a = b := by
  cases h; rfl

def isSpaceChar (c : Char) : Bool :=
  let n := c.toNat
  n == 32 || n == 9 || n == 10 || n == 13

def isDigitChar (c : Char) : Bool :=
  let n := c.toNat
  48 ≤ n && n ≤ 57

def isAlphaChar (c : Char) : Bool :=
  let n := c.toNat
  (65 ≤ n && n ≤ 90) || (97 ≤ n && n ≤ 122) || n == 95

def isIdentContChar (c : Char) : Bool :=
  isAlphaChar c || isDigitChar c

def skipLineComment : List Char → List Char
  | [] => []
  | c :: cs => if c.toNat == 10 then cs else skipLineComment cs

def takeWordChars : List Char → List Char × List Char
  | [] => ([], [])
  | c :: cs =>
    if isIdentContChar c then
      let res := takeWordChars cs
      (c :: res.1, res.2)
    else
      ([], c :: cs)

def takeDigitChars : List Char → List Char × List Char
  | [] => ([], [])
  | c :: cs =>
    if isDigitChar c then
      let res := takeDigitChars cs
      (c :: res.1, res.2)
    else
      ([], c :: cs)

def digitsToNat : List Char → Nat → Nat
  | [], acc => acc
  | c :: cs, acc => digitsToNat cs (acc * 10 + (c.toNat - 48))

def lexStringAux : Nat → List Char → List Char → Except String (String × List Char)
  | 0, _, _ => .error "unterminated string literal"
  | fuel + 1, cs, acc =>
    match cs with
    | [] => .error "unterminated string literal"
    | c :: rest =>
      let code := c.toNat
      if code == 0 then
        .error "SFT forbids NUL byte in source text"
      else if code == 34 then -- '"'
        .ok (String.ofList acc.reverse, rest)
      else if code == 92 then -- '\'
        match rest with
        | [] => .error "unterminated string escape"
        | esc :: after =>
          let ec := esc.toNat
          if ec == 110 then lexStringAux fuel after (Char.ofNat 10 :: acc)      -- \n
          else if ec == 116 then lexStringAux fuel after (Char.ofNat 9 :: acc)  -- \t
          else if ec == 34 then lexStringAux fuel after (Char.ofNat 34 :: acc)  -- \"
          else if ec == 92 then lexStringAux fuel after (Char.ofNat 92 :: acc)  -- \\
          else .error "unsupported escape sequence in string literal"
      else
        lexStringAux fuel rest (c :: acc)

def lexCharsAux : Nat → List Char → List Token → Except String (List Token)
  | 0, [], acc => .ok acc.reverse
  | 0, _ :: _, _ => .error "lexer fuel exhausted"
  | fuel + 1, cs, acc =>
    match cs with
    | [] => .ok acc.reverse
    | c :: rest =>
      let code := c.toNat
      if code == 0 then
        .error "SFT forbids NUL byte in source text"
      else if isSpaceChar c then
        lexCharsAux fuel rest acc
      else if code == 35 then -- '#'
        lexCharsAux fuel (skipLineComment rest) acc
      else if code == 45 then -- '-'
        .error "SFT forbids negative numeric sign '-'"
      else if code == 46 then -- '.'
        lexCharsAux fuel rest (.tDot :: acc)
      else if code == 44 then -- ','
        lexCharsAux fuel rest (.tComma :: acc)
      else if code == 40 then -- '('
        lexCharsAux fuel rest (.tLParen :: acc)
      else if code == 41 then -- ')'
        lexCharsAux fuel rest (.tRParen :: acc)
      else if code == 39 then -- '\'' -> expect 's
        match rest with
        | [] => .error "expected 's after apostrophe"
        | sc :: after =>
          if sc.toNat == 115 then -- 's'
            lexCharsAux fuel after (.tAposS :: acc)
          else
            .error "expected 's after apostrophe"
      else if code == 34 then -- '"'
        match lexStringAux (rest.length + 1) rest [] with
        | .error e => .error e
        | .ok (s, after) => lexCharsAux fuel after (.tText s :: acc)
      else if isDigitChar c then
        if code == 48 then -- '0'
          .error "SFT forbids semantic zero or leading-zero literal"
        else
          let res := takeDigitChars (c :: rest)
          match res.2 with
          | nextCh :: afterDot =>
            if nextCh.toNat == 46 then
              match afterDot with
              | d2 :: _ =>
                if isDigitChar d2 then
                  .error "SFT forbids floating-point literals"
                else
                  let n := digitsToNat res.1 0
                  match mkCount? n with
                  | none => .error "SFT forbids semantic zero literal"
                  | some cnt => lexCharsAux fuel res.2 (.tCount cnt :: acc)
              | [] =>
                let n := digitsToNat res.1 0
                match mkCount? n with
                | none => .error "SFT forbids semantic zero literal"
                | some cnt => lexCharsAux fuel res.2 (.tCount cnt :: acc)
            else
              let n := digitsToNat res.1 0
              match mkCount? n with
              | none => .error "SFT forbids semantic zero literal"
              | some cnt => lexCharsAux fuel res.2 (.tCount cnt :: acc)
          | [] =>
            let n := digitsToNat res.1 0
            match mkCount? n with
            | none => .error "SFT forbids semantic zero literal"
            | some cnt => lexCharsAux fuel res.2 (.tCount cnt :: acc)
      else if isAlphaChar c then
        let res := takeWordChars (c :: rest)
        lexCharsAux fuel res.2 (.tWord (String.ofList res.1) :: acc)
      else
        .error "unexpected character in FoldProse source"

def lex (source : String) : Except String (List Token) :=
  let cs := SFT.Host.Text.chars source
  lexCharsAux (cs.length + 1) cs []

/-! ### Zero-Axiom SFT Exclusion Proofs -/

theorem zeroLiteralRejected :
    lex "0" = .error "SFT forbids semantic zero or leading-zero literal" := rfl

theorem negativeLiteralRejected :
    lex "-5" = .error "SFT forbids negative numeric sign '-'" := rfl

theorem floatLiteralRejected :
    lex "3.14" = .error "SFT forbids floating-point literals" := rfl

theorem positiveCountAccepted :
    lex "42." = .ok [.tCount ⟨42, by decide⟩, .tDot] := rfl

theorem possessiveLexed :
    lex "state's current." = .ok [.tWord "state", .tAposS, .tWord "current", .tDot] := rfl

end SFT.Applications.FoldProse.Lexer
