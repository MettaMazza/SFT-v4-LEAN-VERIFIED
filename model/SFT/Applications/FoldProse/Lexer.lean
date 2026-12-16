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

def skipLineComment : List Char → Except String (List Char)
  | [] => .ok []
  | c :: cs =>
    if c.toNat == 0 then .error "SFT forbids NUL byte in source text"
    else if c.toNat == 10 then .ok cs
    else skipLineComment cs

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
        match skipLineComment rest with
        | .error e => .error e
        | .ok after => lexCharsAux fuel after acc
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

/-! ### Universal Zero-Axiom SFT Lexical Exclusion Theorems -/

def AllNonNulChars : List Char → Prop
  | [] => True
  | c :: cs => c.toNat ≠ 0 ∧ AllNonNulChars cs

def HasNulChar : List Char → Prop
  | [] => False
  | c :: cs => c.toNat = 0 ∨ HasNulChar cs

def AllDigitChars : List Char → Prop
  | [] => True
  | c :: cs => isDigitChar c = true ∧ AllDigitChars cs

private theorem lex_bool_cases {P : Prop} (b : Bool) (ht : b = true → P) (hf : b = false → P) : P := by
  cases b with
  | true => exact ht rfl
  | false => exact hf rfl

private theorem lex_ite_true {α : Sort u} (a b : α) : (if (true = true) then a else b) = a := rfl
private theorem lex_ite_false {α : Sort u} (a b : α) : (if (false = true) then a else b) = b := rfl

private theorem nat_beq_false_ne {a b : Nat} (h : (a == b) = false) : a ≠ b := by
  intro heq
  rw [heq] at h
  have ht : (b == b) = true := decide_eq_true rfl
  rw [ht] at h
  exact Bool.noConfusion h

private theorem nat_beq_true_eq {a b : Nat} (h : (a == b) = true) : a = b :=
  of_decide_eq_true h

private theorem nat_ne_beq_false {a b : Nat} (h : a ≠ b) : (a == b) = false :=
  decide_eq_false h

private theorem isDigitChar_ne_zero {c : Char} (h : isDigitChar c = true) : c.toNat ≠ 0 := by
  intro h0
  unfold isDigitChar at h
  rw [h0] at h
  exact Bool.noConfusion h

private theorem isAlphaChar_ne_zero {c : Char} (h : isAlphaChar c = true) : c.toNat ≠ 0 := by
  intro h0
  unfold isAlphaChar at h
  rw [h0] at h
  exact Bool.noConfusion h

private theorem isIdentContChar_ne_zero {c : Char} (h : isIdentContChar c = true) : c.toNat ≠ 0 := by
  intro h0
  unfold isIdentContChar isAlphaChar isDigitChar at h
  rw [h0] at h
  exact Bool.noConfusion h

private theorem skipLineComment_cons_step (c : Char) (cs : List Char) :
    skipLineComment (c :: cs) =
      (if c.toNat == 0 then .error "SFT forbids NUL byte in source text"
       else if c.toNat == 10 then .ok cs
       else skipLineComment cs) := rfl

private theorem skipLineComment_ok_nonNul :
    ∀ (cs after : List Char), skipLineComment cs = .ok after →
      AllNonNulChars after → AllNonNulChars cs
  | [], _, _, _ => trivial
  | c :: cs, after, hok, ha => by
    rw [skipLineComment_cons_step] at hok
    apply lex_bool_cases (c.toNat == 0)
    · intro h0
      rw [h0, lex_ite_true] at hok
      cases hok
    · intro hn0
      rw [hn0, lex_ite_false] at hok
      have hne0 : c.toNat ≠ 0 := nat_beq_false_ne hn0
      apply lex_bool_cases (c.toNat == 10)
      · intro h10
        rw [h10, lex_ite_true] at hok
        cases hok
        exact ⟨hne0, ha⟩
      · intro hn10
        rw [hn10, lex_ite_false] at hok
        exact ⟨hne0, skipLineComment_ok_nonNul cs after hok ha⟩

private theorem takeWordChars_cons_step (c : Char) (cs : List Char) :
    takeWordChars (c :: cs) =
      (if isIdentContChar c then
        let res := takeWordChars cs
        (c :: res.1, res.2)
       else ([], c :: cs)) := rfl

private theorem takeWordChars_nonNul :
    ∀ (cs : List Char), AllNonNulChars (takeWordChars cs).2 → AllNonNulChars cs
  | [], _ => trivial
  | c :: cs, hr => by
    rw [takeWordChars_cons_step] at hr
    apply lex_bool_cases (isIdentContChar c)
    · intro hi
      rw [hi, lex_ite_true] at hr
      exact ⟨isIdentContChar_ne_zero hi, takeWordChars_nonNul cs hr⟩
    · intro hni
      rw [hni, lex_ite_false] at hr
      exact hr

private theorem takeDigitChars_cons_step (c : Char) (cs : List Char) :
    takeDigitChars (c :: cs) =
      (if isDigitChar c then
        let res := takeDigitChars cs
        (c :: res.1, res.2)
       else ([], c :: cs)) := rfl

private theorem takeDigitChars_nonNul :
    ∀ (cs : List Char), AllNonNulChars (takeDigitChars cs).2 → AllNonNulChars cs
  | [], _ => trivial
  | c :: cs, hr => by
    rw [takeDigitChars_cons_step] at hr
    apply lex_bool_cases (isDigitChar c)
    · intro hd
      rw [hd, lex_ite_true] at hr
      exact ⟨isDigitChar_ne_zero hd, takeDigitChars_nonNul cs hr⟩
    · intro hnd
      rw [hnd, lex_ite_false] at hr
      exact hr

private theorem lexStringAux_ok_nonNul (fuel : Nat) :
    ∀ (cs acc : List Char) (s : String) (after : List Char),
      lexStringAux fuel cs acc = .ok (s, after) →
      AllNonNulChars after → AllNonNulChars cs := by
  induction fuel with
  | zero =>
    intro cs acc s after hok _
    cases hok
  | succ f ih =>
    intro cs acc s after hok ha
    cases cs with
    | nil => cases hok
    | cons c rest =>
      change (if (c.toNat == 0) = true then Except.error _
        else if (c.toNat == 34) = true then Except.ok (String.ofList acc.reverse, rest)
        else if (c.toNat == 92) = true then
          match rest with
          | [] => Except.error _
          | esc :: after2 =>
            if (esc.toNat == 110) = true then lexStringAux f after2 (Char.ofNat 10 :: acc)
            else if (esc.toNat == 116) = true then lexStringAux f after2 (Char.ofNat 9 :: acc)
            else if (esc.toNat == 34) = true then lexStringAux f after2 (Char.ofNat 34 :: acc)
            else if (esc.toNat == 92) = true then lexStringAux f after2 (Char.ofNat 92 :: acc)
            else Except.error _
        else lexStringAux f rest (c :: acc)) = Except.ok (s, after) at hok
      apply lex_bool_cases (c.toNat == 0)
      · intro h0; rw [h0, lex_ite_true] at hok; cases hok
      · intro hn0
        rw [hn0, lex_ite_false] at hok
        have hne0 : c.toNat ≠ 0 := nat_beq_false_ne hn0
        apply lex_bool_cases (c.toNat == 34)
        · intro h34
          rw [h34, lex_ite_true] at hok
          cases hok
          exact ⟨hne0, ha⟩
        · intro hn34
          rw [hn34, lex_ite_false] at hok
          apply lex_bool_cases (c.toNat == 92)
          · intro h92
            rw [h92, lex_ite_true] at hok
            cases rest with
            | nil => cases hok
            | cons esc after2 =>
              dsimp only at hok
              apply lex_bool_cases (esc.toNat == 110)
              · intro h110
                rw [h110, lex_ite_true] at hok
                have he0 : esc.toNat ≠ 0 := by intro hz; rw [hz] at h110; exact Bool.noConfusion h110
                exact ⟨hne0, he0, ih after2 _ s after hok ha⟩
              · intro hn110
                rw [hn110, lex_ite_false] at hok
                apply lex_bool_cases (esc.toNat == 116)
                · intro h116
                  rw [h116, lex_ite_true] at hok
                  have he0 : esc.toNat ≠ 0 := by intro hz; rw [hz] at h116; exact Bool.noConfusion h116
                  exact ⟨hne0, he0, ih after2 _ s after hok ha⟩
                · intro hn116
                  rw [hn116, lex_ite_false] at hok
                  apply lex_bool_cases (esc.toNat == 34)
                  · intro he34
                    rw [he34, lex_ite_true] at hok
                    have he0 : esc.toNat ≠ 0 := by intro hz; rw [hz] at he34; exact Bool.noConfusion he34
                    exact ⟨hne0, he0, ih after2 _ s after hok ha⟩
                  · intro hne34
                    rw [hne34, lex_ite_false] at hok
                    apply lex_bool_cases (esc.toNat == 92)
                    · intro he92
                      rw [he92, lex_ite_true] at hok
                      have he0 : esc.toNat ≠ 0 := by intro hz; rw [hz] at he92; exact Bool.noConfusion he92
                      exact ⟨hne0, he0, ih after2 _ s after hok ha⟩
                    · intro hne92
                      rw [hne92, lex_ite_false] at hok
                      cases hok
          · intro hn92
            rw [hn92, lex_ite_false] at hok
            exact ⟨hne0, ih rest (c :: acc) s after hok ha⟩

theorem lexCharsAux_cons_step (f : Nat) (c : Char) (rest : List Char) (acc : List Token) :
    lexCharsAux (f + 1) (c :: rest) acc =
      (if c.toNat == 0 then
        .error "SFT forbids NUL byte in source text"
      else if isSpaceChar c then
        lexCharsAux f rest acc
      else if c.toNat == 35 then
        match skipLineComment rest with
        | .error e => .error e
        | .ok after => lexCharsAux f after acc
      else if c.toNat == 45 then
        .error "SFT forbids negative numeric sign '-'"
      else if c.toNat == 46 then
        lexCharsAux f rest (.tDot :: acc)
      else if c.toNat == 44 then
        lexCharsAux f rest (.tComma :: acc)
      else if c.toNat == 40 then
        lexCharsAux f rest (.tLParen :: acc)
      else if c.toNat == 41 then
        lexCharsAux f rest (.tRParen :: acc)
      else if c.toNat == 39 then
        match rest with
        | [] => .error "expected 's after apostrophe"
        | sc :: after =>
          if sc.toNat == 115 then
            lexCharsAux f after (.tAposS :: acc)
          else
            .error "expected 's after apostrophe"
      else if c.toNat == 34 then
        match lexStringAux (rest.length + 1) rest [] with
        | .error e => .error e
        | .ok (s, after) => lexCharsAux f after (.tText s :: acc)
      else if isDigitChar c then
        if c.toNat == 48 then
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
                  | some cnt => lexCharsAux f res.2 (.tCount cnt :: acc)
              | [] =>
                let n := digitsToNat res.1 0
                match mkCount? n with
                | none => .error "SFT forbids semantic zero literal"
                | some cnt => lexCharsAux f res.2 (.tCount cnt :: acc)
            else
              let n := digitsToNat res.1 0
              match mkCount? n with
              | none => .error "SFT forbids semantic zero literal"
              | some cnt => lexCharsAux f res.2 (.tCount cnt :: acc)
          | [] =>
            let n := digitsToNat res.1 0
            match mkCount? n with
            | none => .error "SFT forbids semantic zero literal"
            | some cnt => lexCharsAux f res.2 (.tCount cnt :: acc)
      else if isAlphaChar c then
        let res := takeWordChars (c :: rest)
        lexCharsAux f res.2 (.tWord (String.ofList res.1) :: acc)
      else
        .error "unexpected character in FoldProse source") := rfl

theorem lexCharsAux_ok_nonNul (fuel : Nat) :
    ∀ (cs : List Char) (acc ts : List Token),
      lexCharsAux fuel cs acc = .ok ts → AllNonNulChars cs := by
  induction fuel with
  | zero =>
    intro cs acc ts hok
    cases cs with
    | nil => trivial
    | cons _ _ => cases hok
  | succ f ih =>
    intro cs acc ts hok
    cases cs with
    | nil => trivial
    | cons c rest =>
      rw [lexCharsAux_cons_step] at hok
      apply lex_bool_cases (c.toNat == 0)
      · intro h0; rw [h0, lex_ite_true] at hok; cases hok
      · intro hn0
        rw [hn0, lex_ite_false] at hok
        have hne0 : c.toNat ≠ 0 := nat_beq_false_ne hn0
        apply lex_bool_cases (isSpaceChar c)
        · intro hsp; rw [hsp, lex_ite_true] at hok; exact ⟨hne0, ih rest acc ts hok⟩
        · intro hnsp
          rw [hnsp, lex_ite_false] at hok
          apply lex_bool_cases (c.toNat == 35)
          · intro h35
            rw [h35, lex_ite_true] at hok
            cases hsc : skipLineComment rest with
            | error _ => rw [hsc] at hok; cases hok
            | ok after =>
              rw [hsc] at hok
              exact ⟨hne0, skipLineComment_ok_nonNul rest after hsc (ih after acc ts hok)⟩
          · intro hn35
            rw [hn35, lex_ite_false] at hok
            apply lex_bool_cases (c.toNat == 45)
            · intro h45; rw [h45, lex_ite_true] at hok; cases hok
            · intro hn45
              rw [hn45, lex_ite_false] at hok
              apply lex_bool_cases (c.toNat == 46)
              · intro h46; rw [h46, lex_ite_true] at hok; exact ⟨hne0, ih rest _ ts hok⟩
              · intro hn46
                rw [hn46, lex_ite_false] at hok
                apply lex_bool_cases (c.toNat == 44)
                · intro h44; rw [h44, lex_ite_true] at hok; exact ⟨hne0, ih rest _ ts hok⟩
                · intro hn44
                  rw [hn44, lex_ite_false] at hok
                  apply lex_bool_cases (c.toNat == 40)
                  · intro h40; rw [h40, lex_ite_true] at hok; exact ⟨hne0, ih rest _ ts hok⟩
                  · intro hn40
                    rw [hn40, lex_ite_false] at hok
                    apply lex_bool_cases (c.toNat == 41)
                    · intro h41; rw [h41, lex_ite_true] at hok; exact ⟨hne0, ih rest _ ts hok⟩
                    · intro hn41
                      rw [hn41, lex_ite_false] at hok
                      apply lex_bool_cases (c.toNat == 39)
                      · intro h39
                        rw [h39, lex_ite_true] at hok
                        cases rest with
                        | nil => cases hok
                        | cons sc after =>
                          dsimp only at hok
                          apply lex_bool_cases (sc.toNat == 115)
                          · intro h115
                            rw [h115, lex_ite_true] at hok
                            have hsc0 : sc.toNat ≠ 0 := by intro hz; rw [hz] at h115; exact Bool.noConfusion h115
                            exact ⟨hne0, hsc0, ih after _ ts hok⟩
                          · intro hn115; rw [hn115, lex_ite_false] at hok; cases hok
                      · intro hn39
                        rw [hn39, lex_ite_false] at hok
                        apply lex_bool_cases (c.toNat == 34)
                        · intro h34
                          rw [h34, lex_ite_true] at hok
                          cases hls : lexStringAux (rest.length + 1) rest [] with
                          | error _ => rw [hls] at hok; cases hok
                          | ok p =>
                            rw [hls] at hok
                            cases p with
                            | mk s after =>
                              exact ⟨hne0, lexStringAux_ok_nonNul _ rest [] s after hls (ih after _ ts hok)⟩
                        · intro hn34
                          rw [hn34, lex_ite_false] at hok
                          apply lex_bool_cases (isDigitChar c)
                          · intro hd
                            rw [hd, lex_ite_true] at hok
                            apply lex_bool_cases (c.toNat == 48)
                            · intro h48; rw [h48, lex_ite_true] at hok; cases hok
                            · intro hn48
                              rw [hn48, lex_ite_false] at hok
                              apply takeDigitChars_nonNul (c :: rest)
                              dsimp only at hok
                              cases htd : (takeDigitChars (c :: rest)).2 with
                              | nil => trivial
                              | cons nextCh afterDot =>
                                rw [htd] at hok
                                dsimp only at hok
                                apply lex_bool_cases (nextCh.toNat == 46)
                                · intro hdot
                                  rw [hdot, lex_ite_true] at hok
                                  cases afterDot with
                                  | nil =>
                                    dsimp only at hok
                                    cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
                                    | none => rw [hmc] at hok; cases hok
                                    | some cnt =>
                                      rw [hmc] at hok; dsimp only at hok
                                      exact ih _ _ ts hok
                                  | cons d2 afterD2 =>
                                    dsimp only at hok
                                    apply lex_bool_cases (isDigitChar d2)
                                    · intro hd2; rw [hd2, lex_ite_true] at hok; cases hok
                                    · intro hnd2
                                      rw [hnd2, lex_ite_false] at hok
                                      cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
                                      | none => rw [hmc] at hok; cases hok
                                      | some cnt =>
                                        rw [hmc] at hok; dsimp only at hok
                                        exact ih _ _ ts hok
                                · intro hndot
                                  rw [hndot, lex_ite_false] at hok
                                  cases hmc : mkCount? (digitsToNat (takeDigitChars (c :: rest)).1 0) with
                                  | none => rw [hmc] at hok; cases hok
                                  | some cnt =>
                                    rw [hmc] at hok; dsimp only at hok
                                    exact ih _ _ ts hok
                          · intro hnd
                            rw [hnd, lex_ite_false] at hok
                            apply lex_bool_cases (isAlphaChar c)
                            · intro ha
                              rw [ha, lex_ite_true] at hok
                              exact takeWordChars_nonNul (c :: rest) (ih _ _ ts hok)
                            · intro hna
                              rw [hna, lex_ite_false] at hok
                              cases hok

theorem lex_ok_no_nul (src : String) (ts : List Token) (h : lex src = .ok ts) :
    AllNonNulChars (SFT.Host.Text.chars src) :=
  lexCharsAux_ok_nonNul _ _ [] ts h

private theorem allNonNul_not_hasNul :
    ∀ (cs : List Char), AllNonNulChars cs → HasNulChar cs → False
  | [], _, hn => hn
  | _ :: cs, hall, hn =>
    match hn with
    | Or.inl h0 => hall.1 h0
    | Or.inr hrest => allNonNul_not_hasNul cs hall.2 hrest

/-- **Universal NUL Exclusion (Zero Axioms)**: No source containing a NUL character anywhere
    (including inside strings or `#` comments) can ever be accepted by `Lexer.lex`. -/
theorem lex_rejects_any_nul (src : String) (hnul : HasNulChar (SFT.Host.Text.chars src))
    (ts : List Token) : lex src ≠ .ok ts := fun hok =>
  allNonNul_not_hasNul (SFT.Host.Text.chars src) (lex_ok_no_nul src ts hok) hnul

/-- **Universal Leading-Zero / Semantic-Zero Exclusion (Zero Axioms)**:
    Any source token stream starting with `'0'` (bare `0` or leading-zero `0...`) is rejected. -/
theorem lex_rejects_leading_zero (fuel : Nat) (rest : List Char) (acc : List Token) :
    lexCharsAux (fuel + 1) (Char.ofNat 48 :: rest) acc =
      .error "SFT forbids semantic zero or leading-zero literal" := rfl

theorem lex_rejects_zero_prefix (suffix : String) :
    lex (strApp "0" suffix) = .error "SFT forbids semantic zero or leading-zero literal" := by
  unfold lex strApp
  dsimp only
  rw [SFT.Host.Utf8Append.charsAppend]
  rfl

/-- **Universal Negative-Sign Exclusion (Zero Axioms)**:
    Any source token stream starting with `'-'` is rejected universally. -/
theorem lex_rejects_minus_prefix (fuel : Nat) (rest : List Char) (acc : List Token) :
    lexCharsAux (fuel + 1) (Char.ofNat 45 :: rest) acc =
      .error "SFT forbids negative numeric sign '-'" := rfl

theorem lex_rejects_minus_prefix_str (suffix : String) :
    lex (strApp "-" suffix) = .error "SFT forbids negative numeric sign '-'" := by
  unfold lex strApp
  dsimp only
  rw [SFT.Host.Utf8Append.charsAppend]
  rfl

private theorem takeDigitChars_digits_dot (digits : List Char) (hd : AllDigitChars digits)
    (d2 : Char) (rest : List Char) :
    (takeDigitChars (digits ++ (Char.ofNat 46 :: d2 :: rest))).2 = Char.ofNat 46 :: d2 :: rest := by
  induction digits with
  | nil => rfl
  | cons d ds ih =>
    change (if isDigitChar d = true then
      let res := takeDigitChars (ds ++ (Char.ofNat 46 :: d2 :: rest))
      (d :: res.1, res.2)
      else ([], d :: (ds ++ (Char.ofNat 46 :: d2 :: rest)))).2 = _
    rw [hd.1, lex_ite_true]
    exact ih hd.2

private theorem digitChar_not_special {c : Char} (hc : isDigitChar c = true) :
    (c.toNat == 0) = false ∧ isSpaceChar c = false ∧ (c.toNat == 35) = false ∧
    (c.toNat == 45) = false ∧ (c.toNat == 46) = false ∧ (c.toNat == 44) = false ∧
    (c.toNat == 40) = false ∧ (c.toNat == 41) = false ∧ (c.toNat == 39) = false ∧
    (c.toNat == 34) = false := by
  unfold isDigitChar at hc
  dsimp only at hc
  have hge : 48 ≤ c.toNat := by
    apply lex_bool_cases (decide (48 ≤ c.toNat))
    · intro ht; exact of_decide_eq_true ht
    · intro hf; rw [hf] at hc; exact Bool.noConfusion hc
  have hne (k : Nat) (hk : k < 48) : (c.toNat == k) = false :=
    nat_ne_beq_false (fun heq => by rw [heq] at hge; exact Nat.not_lt_of_ge hge hk)
  refine ⟨hne 0 (by decide), ?_, hne 35 (by decide), hne 45 (by decide), hne 46 (by decide),
    hne 44 (by decide), hne 40 (by decide), hne 41 (by decide), hne 39 (by decide), hne 34 (by decide)⟩
  unfold isSpaceChar
  dsimp only
  rw [hne 32 (by decide), hne 9 (by decide), hne 10 (by decide), hne 13 (by decide)]
  rfl

/-- **Universal Floating-Point Literal Exclusion (Zero Axioms)**:
    ANY positive integer digit sequence followed by `.` and a fractional digit (`<posDigits>.<digit>...`)
    is rejected universally by `Lexer.lexCharsAux`. -/
theorem lex_rejects_float_literal (fuel : Nat) (c : Char) (digits : List Char)
    (d2 : Char) (rest : List Char) (acc : List Token)
    (hc : isDigitChar c = true) (hne0 : c.toNat ≠ 48)
    (hd : AllDigitChars digits) (hd2 : isDigitChar d2 = true) :
    lexCharsAux (fuel + 1) (c :: (digits ++ (Char.ofNat 46 :: d2 :: rest))) acc =
      .error "SFT forbids floating-point literals" := by
  have hsp := digitChar_not_special hc
  rw [lexCharsAux_cons_step]
  rw [hsp.1, lex_ite_false, hsp.2.1, lex_ite_false, hsp.2.2.1, lex_ite_false,
      hsp.2.2.2.1, lex_ite_false, hsp.2.2.2.2.1, lex_ite_false, hsp.2.2.2.2.2.1, lex_ite_false,
      hsp.2.2.2.2.2.2.1, lex_ite_false, hsp.2.2.2.2.2.2.2.1, lex_ite_false,
      hsp.2.2.2.2.2.2.2.2.1, lex_ite_false, hsp.2.2.2.2.2.2.2.2.2, lex_ite_false]
  rw [hc, lex_ite_true, nat_ne_beq_false hne0, lex_ite_false]
  dsimp only
  have htd : (takeDigitChars (c :: (digits ++ (Char.ofNat 46 :: d2 :: rest)))).2 =
      Char.ofNat 46 :: d2 :: rest := by
    change (if isDigitChar c = true then
      let res := takeDigitChars (digits ++ (Char.ofNat 46 :: d2 :: rest))
      (c :: res.1, res.2)
      else _).2 = _
    rw [hc, lex_ite_true]
    exact takeDigitChars_digits_dot digits hd d2 rest
  rw [htd]
  dsimp only
  rw [hd2]
  rfl

end SFT.Applications.FoldProse.Lexer
