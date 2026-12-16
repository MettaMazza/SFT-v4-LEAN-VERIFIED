# FoldProse (`.fp`) Complete Language Specification

**Version:** 2.0 (SFT v4 — Lean 4.35.0 Zero-Axiom Formalization)  
**Formal Source of Truth:** `SFT/Applications/FoldProse/{Values,Types,Syntax,Lexer,Parser,EmitProse,Checker,Semantics,CheckerSoundness,ProseSoundness}.lean`

---

## 1. SFT Ontological Design Rules

FoldProse is not a conventional language with an SFT library bolted on. Every syntactic form, scalar carrier, index convention, and runtime error condition is constrained by Smithian Fold Theory's root theorem (`SFT-ROOT-THERE-IS-NO-NOTHING`):

1. **Strictly Positive Counts (`Count`)**: Every numeric count literal is a positive natural number $n \ge 1$. The literal `0`, any leading-zero numeral (such as `01`), any NUL byte/character (`U+0000`) anywhere in source, and any count subtraction $a - b$ with $a \le b$ are forbidden.
2. **Exact Reduced Fractions (`Part` and `Ratio`)**: Floating-point literals (e.g. `3.14`) are universally rejected by the lexer. Exact bounded parts $p/q \in (0, 1]$ with $\gcd(p, q) = 1$ inhabit `Part` (`SFT.Foundation.ExactPartCarrier.Part`). Exact unbounded positive rationals $p/q > 0$ with $\gcd(p, q) = 1$ inhabit `Ratio` (`SFT.Foundation.ExactOperations.PositiveFraction`).
3. **Orientation Instead of Raw Negatives (`Scalar`)**: Negative numeric signs (e.g. `-5`) are universally rejected by the lexer. Oriented differences and cancellation live in `Scalar` (`SFT.Mathematics.FoldScalar.FoldScalar`): `forward r`, `counter r`, or exact cancellation `empty_one`.
4. **1-Based Structural Indexing**: Characters in `Text` and elements in `List of T` are indexed starting at `1`. Accessing position `k` beyond the length of a text or list is a runtime error; empty collections are queried explicitly via `text_empty of s` and `list_empty of xs`.
5. **Unambiguous Plain-English Fluid Prose**: Programs use natural English sentences terminated by `.` and blocks terminated by `Done.`. Colons (`:`) and indentation-sensitive offside rules are excluded so every well-formed AST round-trips universally through `EmitProse.emitProgram` and `Parser.parseSource` (`ProseSoundness.parseSource_emitProgram_universal`).
6. **Total Static Typing & Exhaustive Sum Elimination**: Every variable, function parameter, return value, record field, and choice payload is statically typed (`Checker.lean`), with universal type, scope, exhaustiveness, and return-path soundness proved in `CheckerSoundness.checkProgram_sound`. Every `Check` statement on a `Choice` type must cover every declared variant with matching binder arity, and every function body must return on every control-flow path.
7. **Unicode Scalar Guard on `char_from_code`**: Converting a positive `Count` to a single-character `Text` via `char_from_code` rejects Unicode surrogate code points (`55296..57343`) and values exceeding `0x10FFFF` (`1114111`) instead of silently falling back to NUL (`0`).

---

## 2. Lexical Specification (`Lexer.lean`)

### 2.1 Whitespace, Comments, and NUL Rejection
- Whitespace characters (ASCII space `32`, tab `9`, CR `13`, LF `10`) separate tokens and carry **no syntactic significance**.
- Line comments begin with `#` and extend to the next newline (or end of file).
- **Universal NUL exclusion**: A NUL character (`U+0000`) is rejected **anywhere** in source—including inside `#` line comments and string literals (`Lexer.lex_rejects_any_nul`).

### 2.2 Tokens (`Token`)
FoldProse defines **8** token constructors in `Lexer.Token` (streams are represented directly as `List Token` with no sentinel EOF constructor):

| Token | Syntax | Formal Constructor | Notes |
|---|---|---|---|
| Word / Identifier / Keyword | `[A-Za-z_][A-Za-z0-9_]*` | `Token.tWord` | Case-sensitive; keywords like `Let`, `To`, `Done`, `Check`, `When`, `Give`, `Say` |
| Strictly Positive Count | `[1-9][0-9]*` | `Token.tCount` | Rejects `0`, `00`, `01`, and digits followed immediately by `.` and a digit (floats) |
| Text Literal | `"..."` | `Token.tText` | Supports source escapes `\n`, `\t`, `\"`, `\\`; rejects embedded NUL and unterminated strings |
| Period | `.` | `Token.tDot` | Sentence / statement / declaration / `Done.` terminator |
| Comma | `,` | `Token.tComma` | Separates record fields, variant declarations, and `a new` field initializers |
| Left / Right Paren | `(`, `)` | `Token.tLParen`, `Token.tRParen` | Explicit grouping for nested expressions |
| Possessive Field Op | `'s` | `Token.tAposS` | Shorthand for record field access (`rec's field`) |

*(Note: While FoldProse source text literals support `\n`, `\t`, `\"`, and `\\`, the `.sftbc` wire codec `PT "..."` additionally escapes `\r` so arbitrary multi-byte UTF-8 runtime strings round-trip faithfully.)*

### 2.3 Lexically Rejected Forms (Universal Zero-Axiom Theorems)
- **Any embedded NUL character**: anywhere in source, strings, or comments $\to$ error (`Lexer.lex_ok_no_nul`, `Lexer.lex_rejects_any_nul`)
- **Zero or leading-zero literal**: `0`, `07`, or any `'0'`-prefixed token $\to$ error (`Lexer.zeroLiteralRejected`, `Lexer.lex_rejects_leading_zero`, `Lexer.lex_rejects_zero_prefix`)
- **Negative numeric sign**: `-5`, `-1`, or any `'-'`-prefixed token $\to$ error (`Lexer.negativeLiteralRejected`, `Lexer.lex_rejects_minus_prefix`, `Lexer.lex_rejects_minus_prefix_str`)
- **Floating-point literal**: any `<posDigits>.<digit>...` sequence (`3.14`, `1.5`, etc.) $\to$ error (`Lexer.floatLiteralRejected`, `Lexer.lex_rejects_float_literal`)
- **Colons and unknown punctuation**: `:`, `;`, `[`, `]`, `{`, `}` $\to$ error

---

## 3. Type System (`Types.lean` & `Values.lean`)

| FoldProse Type | Lean Constructor (`FType`) | Runtime Carrier (`SFTVal` / SFT Core) | Notes |
|---|---|---|---|
| `Count` | `FType.tCount` | `Values.Count` ($\{n : \mathbb{N} \mid 0 < n\}$) | Strictly positive integers ($1, 2, 3, \dots$) |
| `Part` | `FType.tPart` | `SFT.Foundation.ExactPartCarrier.Part` | Reduced $p/q$ with $0 < p \le q$, $\gcd(p,q)=1$ |
| `Ratio` | `FType.tRatio` | `SFT.Foundation.ExactOperations.PositiveFraction` | Reduced $p/q$ with $p > 0, q > 0$, $\gcd(p,q)=1$ |
| `Scalar` | `FType.tScalar` | `SFT.Mathematics.FoldScalar.FoldScalar` | `forward r`, `counter r`, or `empty_one` |
| `Bool` | `FType.tBool` | `Bool` (`true`, `false`) | Boolean truth values |
| `Text` | `FType.tText` | `String` | Full multi-byte UTF-8 text (universal `.sftbc` codec round-trip proved) |
| `List of T` | `FType.tList T` | `List SFTVal` | Homogeneous immutable 1-based list |
| `RecordName` | `FType.tRecord name` | Named product `List (String × SFTVal)` | Declared via `A Name has f1 as T1, ... .` |
| `ChoiceName` | `FType.tChoice name` | Tagged algebraic sum `(cname, vname, List SFTVal)` | Declared via `A Name can be V1 ..., or V2 ... .` |

---

## 4. Complete Fluid Prose Grammar (`Parser.lean`)

### 4.1 Top-Level Declarations (`Program`)

A FoldProse program is a sequence of `Record` declarations, `Choice` declarations, and `To` function definitions. Every checked program must declare a zero-argument `main` function (`To main returning T. ... Done.`; the standard entry signature is `To main returning Count.`).

```ebnf
Program      ::= Decl*

Decl         ::= RecordDecl | ChoiceDecl | FnDecl

RecordDecl   ::= ("A" | "An") Ident "has" FieldDecl ("," FieldDecl)* "."
FieldDecl    ::= Ident "as" TypeExpr

ChoiceDecl   ::= ("A" | "An") Ident "can" "be" VariantDecl ("," "or" VariantDecl)* "."
VariantDecl  ::= Ident ("with" ParamList)?

FnDecl       ::= "To" Ident ("with" ParamList)? "returning" TypeExpr "." Stmt* "Done" "."
ParamList    ::= Ident "as" TypeExpr ("and" Ident "as" TypeExpr)*

TypeExpr     ::= "Count" | "Part" | "Ratio" | "Scalar" | "Bool" | "Text"
               | "List" "of" TypeExpr
               | Ident
```

*(Canonical emission via `EmitProse.emitProgram` always uses `A`.)*

### 4.2 Statements (`Stmt`)

```ebnf
Stmt ::= "Let" Ident "be" Expr "."
       | "Set" Ident "to" Expr "."
       | "Say" Expr "."
       | "Give" "back" Expr "."
       | "If" Expr "." Stmt* ("Otherwise" "." Stmt*)? "Done" "."
       | "While" Expr "." Stmt* "Done" "."
       | "Check" Expr "." CheckArm+ "Done" "."

CheckArm ::= "When" Ident ("with" Ident ("and" Ident)*)? "." Stmt*
```

**Static Checking Rules (`Checker.lean`, proved sound in `CheckerSoundness.lean`):**
- `Let v be e.` binds a new local variable `v` in the current scope (re-declaration in the same scope is rejected; `Set v to e.` mutates an existing in-scope variable while preserving its static type).
- `If cond.` and `While cond.` require `cond : Bool`.
- `Check scrutinee.` requires `scrutinee : T` where `T` is a declared `Choice` type. Every declared variant of `T` must appear in the `When` arms (no duplicates, no unknown variants, no missing variants — see `Checker.nonExhaustiveCheckRejected`), and each arm's binder count must exactly match the variant's payload arity.
- Every function body must be guaranteed to execute `Give back e.` with `e` matching the declared return type on all control-flow paths (`Checker.missingReturnRejected`).

### 4.3 Expressions (`Expr`) and Precedence

From lowest to highest precedence:
1. **Logical Disjunction**: `or_else` (left-associative)
2. **Logical Conjunction**: `and_also` (left-associative)
3. **Comparison**: `equals`, `differs_from`, `is_below`, `is_above`, `is_at_most`, `is_at_least`
4. **Additive / String Join**: `plus`, `minus`, `joined_with`
5. **Multiplicative / Division**: `times`, `divided_by`, `quotient_by`, `held_remainder_by`, `is_multiple_of`
6. **Prefix / Keyword Constructors & Primary Forms** (including postfix `'s field`):
   - Literals: positive integer `Count`, `part <c1> over <c2>`, `ratio <c1> over <c2>`, `empty_one`, `true`, `false`, `"..."`, `empty list of <TypeExpr>`
   - Dynamic constructors: `make_part <e1> over <e2>`, `make_ratio <e1> over <e2>`, `take <e_sub> from <e_whole>`
   - Record construction & field access: `a new <RecName> with <f1> <e1>, <f2> <e2>, ...`, `<expr>'s <field>`, `field <field> of <expr>`
   - Choice construction: `choice <ChoiceName> <VariantName>` or `choice <ChoiceName> <VariantName> with <e1> and <e2> ...`
   - Function calls: `call <fnName>` or `call <fnName> with <e1> and <e2> ...`
   - List/Text operations: `text_has <t> at <pos>`, `char_code of <t> at <pos>`, `text_slice of <t> from <start> for <len>`, `list_has <xs> at <pos>`, `item <pos> of <xs>`, `list_push <xs> with <v>`, `list_prepend <xs> with <v>`, `list_set <xs> at <pos> to <v>`
   - Input expressions: `read_line` (reads next input line as `Text`), `read_source` (reads the source buffer passed via `--source` as `Text`)
   - Parenthesized expression: `(<Expr>)`

---

## 5. Complete Operator Reference (`Syntax.lean`, `Checker.lean`, `Semantics.lean`, `Bytecode.lean`)

### 5.1 All 24 Unary Operators (`UnOp`)

| # | Fluid Prose Form | Bytecode Tag | Signature | SFT Semantics & Guarded Failure Conditions |
|---|---|---|---|---|
| 1 | `not x` | `NOT` | `Bool -> Bool` | Boolean negation |
| 2 | `fold of x` | `FLD` | `Part -> Part` | Exact SFT Fold map: $2x$ if $x \le 1/2$, $2x - 1$ if $x > 1/2$ (`partFold`) |
| 3 | `lower_preimage of x` | `LPR` | `Part -> Part` | Exact lower Fold fibre: $x / 2 \in (0, 1/2]$ (`partLowerPreimage`) |
| 4 | `upper_preimage of x` | `UPR` | `Part -> Part` | Exact upper Fold fibre: $(x + 1) / 2 \in (1/2, 1]$ (`partUpperPreimage`) |
| 5 | `mirror of x` | `MIR` | `Part -> Part` | Riemann mirror involution $1 - x$ on proper parts $x < 1$; errors on `1/1` |
| 6 | `is_proper of x` | `PRP` | `Part -> Bool` | `true` iff $x < 1$ (strictly below structural One) |
| 7 | `part_num of x` | `PNM` | `Part -> Count` | Reduced positive numerator $p$ of `Part` $p/q$ |
| 8 | `part_den of x` | `PDN` | `Part -> Count` | Reduced positive denominator $q$ of `Part` $p/q$ |
| 9 | `part_to_ratio of x` | `PTR` | `Part -> Ratio` | Exact embedding of reduced `Part` into `Ratio` |
| 10 | `ratio_num of x` | `RNM` | `Ratio -> Count` | Reduced positive numerator $p$ of `Ratio` $p/q$ |
| 11 | `ratio_den of x` | `RDN` | `Ratio -> Count` | Reduced positive denominator $q$ of `Ratio` $p/q$ |
| 12 | `reciprocal of x` | `RCP` | `Ratio -> Ratio` | Exact reciprocal $q/p$ (always valid since $p, q > 0$) |
| 13 | `forward x` | `FWD` | `Ratio -> Scalar` | Positive-orientation `FoldScalar.forward x` |
| 14 | `counter x` | `CTR` | `Ratio -> Scalar` | Counter-orientation `FoldScalar.counter x` |
| 15 | `negate of x` | `NEG` | `Scalar -> Scalar` | Orientation flip: `forward r <-> counter r`, `empty_one -> empty_one` |
| 16 | `is_empty_one of x` | `IEO` | `Scalar -> Bool` | `true` iff scalar is `FoldScalar.emptyOne` (exact cancellation) |
| 17 | `show x` | `SHW` | `T -> Text` | Deterministic textual rendering of any value (`1/4`, `empty_one`, `true`, etc.) |
| 18 | `text_empty of x` | `TEM` | `Text -> Bool` | `true` iff `x` has byte/character length 0 |
| 19 | `list_empty of x` | `LEM` | `List of T -> Bool` | `true` iff `x` is empty `[]` |
| 20 | `char_from_code x` | `CFC` | `Count -> Text` | 1-char string for valid Unicode scalar $c \in [1, \text{0xD7FF}] \cup [\text{0xE000}, \text{0x10FFFF}]$; **errors on surrogates (`55296..57343`) and `> 0x10FFFF`** (`charFromCountGuarded`) |
| 21 | `list_head of x` | `LHD` | `List of T -> T` | First element (position 1); errors on empty list |
| 22 | `list_tail of x` | `LTL` | `List of T -> List of T` | Remaining list after position 1; errors on empty list |
| 23 | `list_reverse of x` | `LRV` | `List of T -> List of T` | Exact structural list reversal |
| 24 | `text_join of x` | `TJN` | `List of Text -> Text` | Linear-time balanced concatenation of a `List of Text` |

### 5.2 All 25 Binary Operators (`BinOp`) + Ternary Operations

| # | Fluid Prose Form | Bytecode Tag | Valid Type Combinations | SFT Semantics & Guarded Failure Conditions |
|---|---|---|---|---|
| 1 | `a plus b` | `ADD` | `Count`, `Ratio`, `Scalar` | Exact addition (`Count` $>0$, reduced `Ratio`, oriented `FoldScalar` cancellation) |
| 2 | `a minus b` | `SUB` | `Count`, `Scalar` | Guarded positive subtraction on `Count` (errors if $a \le b$); total oriented subtraction `a + negate(b)` on `Scalar` (`Part` uses explicit `take`; `Ratio` subtraction is lifted via `forward`/`counter` in `Scalar`) |
| 3 | `a times b` | `MUL` | `Count`, `Ratio` | Exact positive multiplication on `Count` and reduced positive rational multiplication on `Ratio` |
| 4 | `a divided_by b` | `DIV` | `Ratio` | Exact positive rational division $a \cdot b^{-1}$ |
| 5 | `a quotient_by b` | `QUO` | `Count -> Count -> Count` | Guarded positive integer quotient $\lfloor a / b \rfloor$; errors if $a < b$ (since quotient would be zero) |
| 6 | `a held_remainder_by b` | `HRM` | `Count -> Count -> Count` | SFT held remainder in $\{1, \dots, b\}$ (`countHeldRem`: returns $b$ when $b \mid a$, never $0$) |
| 7 | `a is_multiple_of b` | `IMU` | `Count -> Count -> Bool` | `true` iff $b \mid a$ |
| 8 | `take sub from whole` | `TAK` | `Part -> Part -> Part` | Guarded part difference $\text{whole} - \text{sub}$; errors if $\text{sub} \ge \text{whole}$ |
| 9 | `make_part n over d` | `MKP` | `Count -> Count -> Part` | Reduces $n/d$ to `Part`; errors if $n > d$ |
| 10 | `make_ratio n over d` | `MKR` | `Count -> Count -> Ratio` | Reduces $n/d$ to `PositiveFraction` (always valid since $n, d > 0$) |
| 11 | `a equals b` | `EQ` | Any matching `T` | Structural value equality (`valBeq`) |
| 12 | `a differs_from b` | `NEQ` | Any matching `T` | Structural value inequality (`!(valBeq a b)`) |
| 13 | `a is_below b` | `LT` | `Count`, `Part`, `Ratio` | Strict exact order $a < b$ (via cross-multiplication on fractions) |
| 14 | `a is_above b` | `GT` | `Count`, `Part`, `Ratio` | Strict exact order $a > b$ |
| 15 | `a is_at_most b` | `LE` | `Count`, `Part`, `Ratio` | Exact order $a \le b$ |
| 16 | `a is_at_least b` | `GE` | `Count`, `Part`, `Ratio` | Exact order $a \ge b$ |
| 17 | `a and_also b` | `AND` | `Bool -> Bool -> Bool` | Boolean conjunction |
| 18 | `a or_else b` | `OR` | `Bool -> Bool -> Bool` | Boolean disjunction |
| 19 | `a joined_with b` | `JON` | `Text -> Text -> Text` | Exact UTF-8 concatenation (`SFT.Host.Utf8Append.append`) |
| 20 | `text_has t at pos` | `THS` | `Text -> Count -> Bool` | `true` iff 1-based position `pos` exists in `t` (`pos <= len(t)`) |
| 21 | `char_code of t at pos` | `CHC` | `Text -> Count -> Count` | Positive code point at 1-based index `pos`; errors if out of bounds or NUL |
| 22 | `list_has xs at pos` | `LHS` | `List of T -> Count -> Bool` | `true` iff 1-based position `pos` exists in `xs` |
| 23 | `item pos of xs` | `LGT` | `List of T -> Count -> T` | Element at 1-based position `pos`; errors if out of bounds |
| 24 | `list_push xs with v` | `LPS` | `List of T -> T -> List of T` | Appends `v` to the end of `xs` |
| 25 | `list_prepend xs with v` | `LPP` | `List of T -> T -> List of T` | Prepends `v` to the front of `xs` ($O(1)$ cons) |
| — | `list_set xs at pos to v` | `LS` | `List of T -> Count -> T -> List of T` | Returns new list with 1-based position `pos` replaced by `v`; errors if out of bounds |
| — | `text_slice of t from start for len` | `TS` | `Text -> Count -> Count -> Text` | Exact substring starting at 1-based `start` of positive length `len`; errors if out of bounds |

---

## 6. Interactive Flagship Examples (`ErnosLabs.com`)

### 6.1 Demo 1: Interactive Welcome & Live SFT Lab (`demos/hello_world.fp`, 178 lines)
Running `./applications/fold_prose/demos/run_hello.sh` prints the instant SFT showcase (exact Fold preimages `1/4` and `3/4` $\to$ `1/2`, Riemann mirror `3/4`, guarded `take` `1/2`, oriented `FoldScalar` cancellation `empty_one`, exact SFT $\alpha^{-1} = 503846395469/3676744786$ with quotient `137` and held remainder `132359787`, and autonomous tape preview `5/8 -> 1/4 -> 1/2 -> 1/1` vs `1/3 <-> 2/3`), then opens an interactive sandbox (`inspect`, `cancel`, `quit`) to probe arbitrary exact fractions live.

### 6.2 Demo 2: *Fold Labyrinth: Path to the One* (`demos/fold_labyrinth.fp`, 328 lines)
A 4-chamber interactive SFT puzzle game with a visual ruler over $(0, 1]$, live next-move previews (`fold`, `lower`, `upper`, `mirror`), breadcrumb path trail, built-in `hint` (`i`) and `probe` (`p`) commands, and 1-line SFT theorem insights after every chamber—culminating in Chamber 4 (*The Autonomous Tape Lock*, shifting `[0,1,1,0]` encoded as `7/16` autonomously to `1/1`). All 4 chambers clear par-optimally with an exact SFT score of `41 / 41`.

### 6.3 Demo 3: Autonomous SFT Turing Tape & Integrated Halting Resolver (`demos/autonomous_turing_tape.fp`, 675 lines)
An interactive executable proof written 100% in plain-English FoldProse featuring 5 modes: `tour` (guided walkthrough of all 4 proofs), `encode` (encode any bit string into ONE exact `Part` and shift autonomously to `1/1`), `halt` (exact 2-adic + $\mathrm{ord}_m(2)$ halting/orbit resolver on any `p/q`), `tape` (drive the bidirectional reversible `(Left, Right)` tape live), and `machine` (run certified multi-state SFT Turing machines: Binary Incrementer, Even-Ones Parity Recognizer, Perpetual 2-State Oscillator caught as a certified period-2 loop, and the `SFT-COMP-CBL-HALTING-001` diagonal boundary demonstration).

### 6.4 Algebraic Trees, Binary Transient Depth & Involution (`tests/pos_sft_physics.fp`, 57 lines)
Demonstrates recursive `Choice` types (`Leaf` / `Branch`), `While` loop over `is_proper of p` computing the exact Fold transient depth of $5/8 \to 1/4 \to 1/2 \to 1/1$ (`depth_5_8 = 3`), Riemann mirror involution on $3/7$, oriented cancellation of `forward (3/5) plus counter (3/5)`, and recursive sum over a tree (`7 + 11 + 19 = 37`).
