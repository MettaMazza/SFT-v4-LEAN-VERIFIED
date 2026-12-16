# Prefix-Free SFT-VM Bytecode (`.sftbc`) & Virtual Machine Architecture (Version 2.0)

**Formal Source of Truth:** `SFT/Applications/FoldProse/{Bytecode,VM,Compiler,Soundness,CodecSoundness}.lean`

---

## 1. Design Principles

The **SFT-VM** is a structured, fuel-bounded, prefix-free stack machine derived directly from SFT's information-theoretic compression layer (`SFT.InformationScience.CompressionPrefix`) and operational value layer (`Values.lean`). It enforces three strict invariants:

1. **Prefix-Free Codebook**: All 34 instruction opcodes and structural block delimiters form a verified prefix-free codebook (`Bytecode.opcodeCodebookPrefixFree`) with proved unique decodability (`Bytecode.opcodeStreamUniqueParse`).
2. **Zero Semantic `0` Numerals on the Wire**: No numeral `0` appears anywhere in a canonical `.sftbc` file:
   - Strictly positive counts serialize as `[1-9][0-9]*`.
   - Zero-argument function/choice arities encode as `EMPTY`; positive arities $k \ge 1$ encode as `N <k>`.
   - Booleans encode as `PB T` and `PB F`.
   - Exact parts and ratios encode as pairs of reduced positive counts (`PP <num> <den>`, `PR <num> <den>`).
3. **Structured Control Flow**: `IF ... ELSE ... END`, `WH ... DO ... END`, and `CK ... ARM ... DO ... END ... END` are tree-structured bytecode blocks rather than raw numeric jump offsets—eliminating jump-table arithmetic, preventing invalid jump targets, and enabling direct structural induction in `Soundness.lean`, `CodecSoundness.lean`, and `SelfHostBackend.lean`.

---

## 2. Canonical `.sftbc` Wire Format

```text
SFTBC 1
FN <fnName>
P <param1>
P <param2>
DO
<instruction lines...>
END
...
HALT
```

### 2.1 Prefix-Free 34-Tag Codebook (`Bytecode.opcodeCodebook`)
- **25 Instruction Tags**: `PC`, `PP`, `PR`, `PE`, `PB`, `PT`, `PL`, `LV`, `UO`, `BO`, `LS`, `TS`, `MR`, `GF`, `MC`, `CL`, `RL`, `RS`, `LT`, `ST`, `SY`, `RT`, `IF`, `WH`, `CK`
- **9 Structural Delimiter Tags**: `FN`, `P`, `F`, `ARM`, `B`, `DO`, `ELSE`, `END`, `HALT`

Every tag is distinct and no tag is a prefix of another under token-word concatenation (`CompressionPrefix.prefixFree opcodeCodebook = true`).

### 2.2 Full Multi-Byte UTF-8 Escaped Text Encoding (`PT "..."`)
String literals serialize as `PT "<escaped>"` where byte values `10` (LF), `9` (TAB), `13` (CR), `34` (`"`), and `92` (`\`) escape as `\n`, `\t`, `\r`, `\"`, and `\\`, while all non-escaped UTF-8 bytes—including full 2-, 3-, and 4-byte Unicode scalar encodings across `[0x0080, 0xD7FF] ∪ [0xE000, 0x10FFFF]`—are preserved verbatim. `CodecSoundness.decode_utf8Encode` and `CodecSoundness.parsePTLine_encodeEscapedText` prove universally with zero axioms that for **every** multi-byte UTF-8 `String` `s` (`∀ s : String`), `parsePTLine (strApp "PT " (encodeEscapedText s)) = .ok s`.

---

## 3. Complete 25-Instruction SFT-VM Reference (`Bytecode.Instr` & `VM.lean`)

| # | Lean Constructor | `.sftbc` Wire Syntax | Stack Effect (top on right) | Semantics |
|---:|---|---|---|---|
| 1 | `iPushCount c` | `PC <pos>` | `S -> S, vCount c` | Push positive `Count` |
| 2 | `iPushPart p` | `PP <num> <den>` | `S -> S, vPart p` | Push reduced exact `Part` ($0 < \text{num} \le \text{den}$) |
| 3 | `iPushRatio r` | `PR <num> <den>` | `S -> S, vRatio r` | Push reduced exact `PositiveFraction` |
| 4 | `iPushEmptyOne` | `PE` | `S -> S, vScalar emptyOne` | Push exact cancellation scalar `empty_one` |
| 5 | `iPushBool b` | `PB T` / `PB F` | `S -> S, vBool b` | Push Boolean literal |
| 6 | `iPushText s` | `PT "<escaped>"` | `S -> S, vText s` | Push escaped multi-byte UTF-8 `Text` literal |
| 7 | `iPushEmptyList` | `PL` | `S -> S, vList []` | Push empty homogeneous list |
| 8 | `iLoadVar v` | `LV <v>` | `S -> S, env[v]` | Load bound local/parameter variable `v` |
| 9 | `iUnOp op` | `UO <tag>` | `S, x -> S, applyUnOp op x` | Apply one of 24 unary operators (`NOT`..`TJN`) |
| 10 | `iBinOp op` | `BO <tag>` | `S, a, b -> S, applyBinOp op a b` | Apply one of 25 binary operators (`ADD`..`LPP`, including `IMU`) |
| 11 | `iListSet` | `LS` | `S, xs, pos, v -> S, xs'` | Replace 1-based element `pos` in `xs` with `v` |
| 12 | `iTextSlice` | `TS` | `S, t, st, len -> S, sub` | Extract 1-based slice of positive length `len` |
| 13 | `iMakeRecord r fs` | `MR <r>` / `F <f>`* / `END` | `S, v1..vn -> S, vRecord r [(f1,v1)..]` | Pop $n$ field values and construct record `r` |
| 14 | `iGetField f` | `GF <f>` | `S, rec -> S, rec[f]` | Project field `f` from record |
| 15 | `iMakeChoice c v k` | `MC <c> <v> EMPTY\|N <k>` | `S, a1..ak -> S, vChoice c v [a1..ak]` | Pop $k$ payload args and construct choice variant |
| 16 | `iCall fn k` | `CL <fn> EMPTY\|N <k>` | `S, a1..ak -> S, retVal` | Pop $k$ args and invoke `fn` with decremented fuel |
| 17 | `iReadLine` | `RL` | `S -> S, vText line` | Consume next input line from `IOState` (or live stdin) |
| 18 | `iReadSource` | `RS` | `S -> S, vText src` | Read source buffer from `IOState` (`--source`) |
| 19 | `iLetVar v` | `LT <v>` | `S, val -> S` | Bind `v := val` in current environment |
| 20 | `iSetVar v` | `ST <v>` | `S, val -> S` | Update existing variable `v := val` in environment |
| 21 | `iSay` | `SY` | `S, val -> S` | Append `showVal val` to `IOState.output` (or print live) |
| 22 | `iReturn` | `RT` | `S, val -> VMRes.ret val` | Return `val` immediately from current function |
| 23 | `iIf tb eb` | `IF` `tb` `ELSE` `eb` `END` | `S, vBool b -> ...` | Pop condition; execute `tb` if `true`, else `eb` |
| 24 | `iWhile cb bb` | `WH` `cb` `DO` `bb` `END` | `S -> ...` | Evaluate `cb`; while top is `true`, execute `bb` |
| 25 | `iCheck arms` | `CK` (`ARM <v>` `B <b>`* `DO` `body` `END`)* `END` | `S, vChoice _ v vs -> ...` | Match variant `v`, bind payload `vs` to `bs`, execute `body` |

---

## 4. Compilation & Universal Full-UTF-8 Codec Soundness

### 4.1 Structured Compilation (`Compiler.lean`)
`compileExpr` emits postfix stack instructions (`compileExpr l ++ compileExpr r ++ [.iBinOp op]`), `compileStmt` emits statement instructions with nested structured blocks, and `compileProgram` maps `compileFn` across all functions. Because `VM.execInstrs` executes the exact same `applyUnOp`/`applyBinOp` semantics and threads the exact same `Env` and `IOState` as `Semantics.evalProgram`, `Soundness.compileProgram_sound` proves:

$$\forall\, p : \mathrm{Program},\; \forall\, \mathrm{fuel} : \mathbb{N},\; \forall\, \mathrm{io} : \mathrm{IOState},\quad \mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}.$$

### 4.2 Universal Full Multi-Byte UTF-8 Single-String Codec Round-Trip (`CodecSoundness.lean`)
Every `VMProgram` whose identifiers are non-empty space-free ASCII words (`IsSafeWord`)—with **unrestricted arbitrary multi-byte UTF-8 `Text` literals** in every `iPushText` instruction—satisfies `WellFormedVMProgram p`. Under zero axioms, `CodecSoundness` proves both line-level (`decodeLines_encodeLines_universal`) and full single-string `.sftbc` wire inversion (`splitLines_encodeProgram_universal`, `decodeProgram_encodeProgram_universal`):

$$\forall\, p : \mathrm{VMProgram},\quad \mathrm{WellFormedVMProgram}\;p \implies \mathrm{decodeProgram}(\mathrm{encodeProgram}\;p) = \mathrm{Except.ok}\;p.$$

Composing this with `Soundness.compileProgram_sound` yields the end-to-end single-string theorem `CodecSoundness.compile_encodeProgram_decodeProgram_run_sound`: compiling any well-formed FoldProse program, serializing it to a single `.sftbc` file string, decoding it back via `decodeProgram`, and executing it on the SFT-VM yields the exact reference evaluation outcome `evalProgram p fuel io`—with zero axioms anywhere in the chain.
