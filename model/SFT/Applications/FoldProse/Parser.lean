import SFT.Applications.FoldProse.Lexer

/-!
# FoldProse Layer 5: Unambiguous Fuel-Bounded Fluid Prose Parser

Zero-axiom constructive Lean 4.35.0 recursive-descent parser:
- Zero colons, zero indentation sensitivity; sentences end in `.` and blocks close with `Done.`.
- Validated `part <c1> over <c2>` literals check `c1 ≤ c2` at parse time and construct exact
  `SFT.Foundation.ExactPartCarrier.Part` values.
- Validated `ratio <c1> over <c2>` literals construct exact `PositiveFraction` values.
- Explicit constructor matches, structural fuel descent, strictly 0 axioms.
-/

namespace SFT.Applications.FoldProse.Parser

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer

def isWordTok (w : String) : Token → Bool
  | .tWord s => strEq s w
  | .tCount _ => false
  | .tText _ => false
  | .tDot => false
  | .tComma => false
  | .tLParen => false
  | .tRParen => false
  | .tAposS => false

def expectWord (w : String) : List Token → Except String (List Token)
  | [] => .error (strApp "unexpected end of input, expected '" (strApp w "'"))
  | tok :: rest =>
    if isWordTok w tok then .ok rest
    else .error (strApp "expected keyword '" (strApp w "'"))

def expectDot : List Token → Except String (List Token)
  | [] => .error "unexpected end of input, expected '.'"
  | .tDot :: rest => .ok rest
  | .tWord _ :: _ => .error "expected '.' at end of sentence"
  | .tCount _ :: _ => .error "expected '.' at end of sentence"
  | .tText _ :: _ => .error "expected '.' at end of sentence"
  | .tComma :: _ => .error "expected '.' at end of sentence"
  | .tLParen :: _ => .error "expected '.' at end of sentence"
  | .tRParen :: _ => .error "expected '.' at end of sentence"
  | .tAposS :: _ => .error "expected '.' at end of sentence"

def expectRParen : List Token → Except String (List Token)
  | [] => .error "unexpected end of input, expected ')'"
  | .tRParen :: rest => .ok rest
  | .tWord _ :: _ => .error "expected ')'"
  | .tCount _ :: _ => .error "expected ')'"
  | .tText _ :: _ => .error "expected ')'"
  | .tDot :: _ => .error "expected ')'"
  | .tComma :: _ => .error "expected ')'"
  | .tLParen :: _ => .error "expected ')'"
  | .tAposS :: _ => .error "expected ')'"

def expectIdent : List Token → Except String (String × List Token)
  | [] => .error "unexpected end of input, expected identifier"
  | .tWord s :: rest => .ok (s, rest)
  | .tCount _ :: _ => .error "expected identifier, got count"
  | .tText _ :: _ => .error "expected identifier, got text"
  | .tDot :: _ => .error "expected identifier, got '.'"
  | .tComma :: _ => .error "expected identifier, got ','"
  | .tLParen :: _ => .error "expected identifier, got '('"
  | .tRParen :: _ => .error "expected identifier, got ')'"
  | .tAposS :: _ => .error "expected identifier, got possessive"

def expectCountTok : List Token → Except String (Count × List Token)
  | [] => .error "unexpected end of input, expected positive count"
  | .tCount c :: rest => .ok (c, rest)
  | .tWord _ :: _ => .error "expected positive count"
  | .tText _ :: _ => .error "expected positive count"
  | .tDot :: _ => .error "expected positive count"
  | .tComma :: _ => .error "expected positive count"
  | .tLParen :: _ => .error "expected positive count"
  | .tRParen :: _ => .error "expected positive count"
  | .tAposS :: _ => .error "expected positive count"

def parseTypeAux : Nat → List Token → Except String (FType × List Token)
  | 0, _ => .error "type nesting limit exceeded"
  | fuel + 1, ts =>
    match ts with
    | [] => .error "unexpected end of input while parsing type"
    | .tWord s :: rest =>
      if strEq s "Count" then .ok (.tCount, rest)
      else if strEq s "Part" then .ok (.tPart, rest)
      else if strEq s "Ratio" then .ok (.tRatio, rest)
      else if strEq s "Scalar" then .ok (.tScalar, rest)
      else if strEq s "Bool" then .ok (.tBool, rest)
      else if strEq s "Text" then .ok (.tText, rest)
      else if strEq s "List" then
        match expectWord "of" rest with
        | .error e => .error e
        | .ok r1 =>
          match parseTypeAux fuel r1 with
          | .error e => .error e
          | .ok (inner, r2) => .ok (.tList inner, r2)
      else .ok (.tRecord s, rest) -- resolved to Record or Choice in Checker
    | .tCount _ :: _ => .error "expected type name"
    | .tText _ :: _ => .error "expected type name"
    | .tDot :: _ => .error "expected type name"
    | .tComma :: _ => .error "expected type name"
    | .tLParen :: _ => .error "expected type name"
    | .tRParen :: _ => .error "expected type name"
    | .tAposS :: _ => .error "expected type name"

def parseUnaryWord? (s : String) : Option (UnOp × Bool) :=
  -- Bool = true means keyword is followed by mandatory "of"
  if strEq s "not" then some (.uNot, false)
  else if strEq s "fold" then some (.uFold, true)
  else if strEq s "lower_preimage" then some (.uLowerPreimage, true)
  else if strEq s "upper_preimage" then some (.uUpperPreimage, true)
  else if strEq s "mirror" then some (.uMirror, true)
  else if strEq s "is_proper" then some (.uIsProper, true)
  else if strEq s "part_num" then some (.uPartNum, true)
  else if strEq s "part_den" then some (.uPartDen, true)
  else if strEq s "part_to_ratio" then some (.uPartToRatio, true)
  else if strEq s "ratio_num" then some (.uRatioNum, true)
  else if strEq s "ratio_den" then some (.uRatioDen, true)
  else if strEq s "reciprocal" then some (.uReciprocal, true)
  else if strEq s "forward" then some (.uForward, false)
  else if strEq s "counter" then some (.uCounter, false)
  else if strEq s "negate" then some (.uNegate, true)
  else if strEq s "is_empty_one" then some (.uIsEmptyOne, true)
  else if strEq s "show" then some (.uShow, false)
  else if strEq s "text_empty" then some (.uTextEmpty, true)
  else if strEq s "list_empty" then some (.uListEmpty, true)
  else if strEq s "char_from_code" then some (.uCharFromCode, false)
  else if strEq s "list_head" then some (.uListHead, true)
  else if strEq s "list_tail" then some (.uListTail, true)
  else if strEq s "list_reverse" then some (.uListReverse, true)
  else if strEq s "text_join" then some (.uTextJoin, true)
  else none

def parseMulOp? : List Token → Option (BinOp × List Token)
  | .tWord s :: rest =>
    if strEq s "times" then some (.bMul, rest)
    else if strEq s "divided_by" then some (.bDiv, rest)
    else if strEq s "quotient_by" then some (.bQuo, rest)
    else if strEq s "held_remainder_by" then some (.bHeldRem, rest)
    else none
  | [] => none
  | .tCount _ :: _ => none
  | .tText _ :: _ => none
  | .tDot :: _ => none
  | .tComma :: _ => none
  | .tLParen :: _ => none
  | .tRParen :: _ => none
  | .tAposS :: _ => none

def parseAddOp? : List Token → Option (BinOp × List Token)
  | .tWord s :: rest =>
    if strEq s "plus" then some (.bAdd, rest)
    else if strEq s "minus" then some (.bSub, rest)
    else if strEq s "joined_with" then some (.bJoin, rest)
    else none
  | [] => none
  | .tCount _ :: _ => none
  | .tText _ :: _ => none
  | .tDot :: _ => none
  | .tComma :: _ => none
  | .tLParen :: _ => none
  | .tRParen :: _ => none
  | .tAposS :: _ => none

def parseCmpOp? : List Token → Option (BinOp × List Token)
  | .tWord s :: rest =>
    if strEq s "equals" then some (.bEq, rest)
    else if strEq s "differs_from" then some (.bNeq, rest)
    else if strEq s "is_below" then some (.bLt, rest)
    else if strEq s "is_above" then some (.bGt, rest)
    else if strEq s "is_at_most" then some (.bLe, rest)
    else if strEq s "is_at_least" then some (.bGe, rest)
    else if strEq s "is_multiple_of" then some (.bIsMultiple, rest)
    else none
  | [] => none
  | .tCount _ :: _ => none
  | .tText _ :: _ => none
  | .tDot :: _ => none
  | .tComma :: _ => none
  | .tLParen :: _ => none
  | .tRParen :: _ => none
  | .tAposS :: _ => none

/-! ### Mutual Fuel-Bounded Expression Parser -/

mutual
  def parseExprAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "expression parser fuel exhausted"
    | fuel + 1, ts => parseOrAux fuel ts

  def parseOrAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "or parser fuel exhausted"
    | fuel + 1, ts =>
      match parseAndAux fuel ts with
      | .error e => .error e
      | .ok (lhs, rest) => parseOrTail fuel lhs rest

  def parseOrTail : Nat → Expr → List Token → Except String (Expr × List Token)
    | 0, _, _ => .error "or tail parser fuel exhausted"
    | fuel + 1, lhs, rest =>
      match rest with
      | .tWord s :: r1 =>
        if strEq s "or_else" then
          match parseAndAux fuel r1 with
          | .error e => .error e
          | .ok (rhs, r2) => parseOrTail fuel (.eBin .bOr lhs rhs) r2
        else .ok (lhs, rest)
      | [] => .ok (lhs, [])
      | .tCount _ :: _ => .ok (lhs, rest)
      | .tText _ :: _ => .ok (lhs, rest)
      | .tDot :: _ => .ok (lhs, rest)
      | .tComma :: _ => .ok (lhs, rest)
      | .tLParen :: _ => .ok (lhs, rest)
      | .tRParen :: _ => .ok (lhs, rest)
      | .tAposS :: _ => .ok (lhs, rest)

  def parseAndAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "and parser fuel exhausted"
    | fuel + 1, ts =>
      match parseCmpAux fuel ts with
      | .error e => .error e
      | .ok (lhs, rest) => parseAndTail fuel lhs rest

  def parseAndTail : Nat → Expr → List Token → Except String (Expr × List Token)
    | 0, _, _ => .error "and tail parser fuel exhausted"
    | fuel + 1, lhs, rest =>
      match rest with
      | .tWord s :: r1 =>
        if strEq s "and_also" then
          match parseCmpAux fuel r1 with
          | .error e => .error e
          | .ok (rhs, r2) => parseAndTail fuel (.eBin .bAnd lhs rhs) r2
        else .ok (lhs, rest)
      | [] => .ok (lhs, [])
      | .tCount _ :: _ => .ok (lhs, rest)
      | .tText _ :: _ => .ok (lhs, rest)
      | .tDot :: _ => .ok (lhs, rest)
      | .tComma :: _ => .ok (lhs, rest)
      | .tLParen :: _ => .ok (lhs, rest)
      | .tRParen :: _ => .ok (lhs, rest)
      | .tAposS :: _ => .ok (lhs, rest)

  def parseCmpAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "comparison parser fuel exhausted"
    | fuel + 1, ts =>
      match parseAddAux fuel ts with
      | .error e => .error e
      | .ok (lhs, rest) =>
        match parseCmpOp? rest with
        | none => .ok (lhs, rest)
        | some (op, r1) =>
          match parseAddAux fuel r1 with
          | .error e => .error e
          | .ok (rhs, r2) => .ok (.eBin op lhs rhs, r2)

  def parseAddAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "add parser fuel exhausted"
    | fuel + 1, ts =>
      match parseMulAux fuel ts with
      | .error e => .error e
      | .ok (lhs, rest) => parseAddTail fuel lhs rest

  def parseAddTail : Nat → Expr → List Token → Except String (Expr × List Token)
    | 0, _, _ => .error "add tail parser fuel exhausted"
    | fuel + 1, lhs, rest =>
      match parseAddOp? rest with
      | none => .ok (lhs, rest)
      | some (op, r1) =>
        match parseMulAux fuel r1 with
        | .error e => .error e
        | .ok (rhs, r2) => parseAddTail fuel (.eBin op lhs rhs) r2

  def parseMulAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "mul parser fuel exhausted"
    | fuel + 1, ts =>
      match parseUnaryAux fuel ts with
      | .error e => .error e
      | .ok (lhs, rest) => parseMulTail fuel lhs rest

  def parseMulTail : Nat → Expr → List Token → Except String (Expr × List Token)
    | 0, _, _ => .error "mul tail parser fuel exhausted"
    | fuel + 1, lhs, rest =>
      match parseMulOp? rest with
      | none => .ok (lhs, rest)
      | some (op, r1) =>
        match parseUnaryAux fuel r1 with
        | .error e => .error e
        | .ok (rhs, r2) => parseMulTail fuel (.eBin op lhs rhs) r2

  def parseUnaryAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "unary parser fuel exhausted"
    | fuel + 1, ts =>
      match ts with
      | .tWord s :: rest =>
        match parseUnaryWord? s with
        | some (op, needsOf) =>
          if needsOf then
            match expectWord "of" rest with
            | .error e => .error e
            | .ok r1 =>
              match parseUnaryAux fuel r1 with
              | .error e => .error e
              | .ok (arg, r2) => .ok (.eUn op arg, r2)
          else
            match parseUnaryAux fuel rest with
            | .error e => .error e
            | .ok (arg, r2) => .ok (.eUn op arg, r2)
        | none => parsePostfixAux fuel ts
      | [] => .error "unexpected end of input in expression"
      | .tCount _ :: _ => parsePostfixAux fuel ts
      | .tText _ :: _ => parsePostfixAux fuel ts
      | .tLParen :: _ => parsePostfixAux fuel ts
      | .tDot :: _ => .error "unexpected '.' in expression"
      | .tComma :: _ => .error "unexpected ',' in expression"
      | .tRParen :: _ => .error "unexpected ')' in expression"
      | .tAposS :: _ => .error "unexpected possessive in expression"

  def parsePostfixAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "postfix parser fuel exhausted"
    | fuel + 1, ts =>
      match parseAtomAux fuel ts with
      | .error e => .error e
      | .ok (base, rest) => parsePostfixTail fuel base rest

  def parsePostfixTail : Nat → Expr → List Token → Except String (Expr × List Token)
    | 0, _, _ => .error "postfix tail parser fuel exhausted"
    | fuel + 1, base, rest =>
      match rest with
      | .tAposS :: r1 =>
        match expectIdent r1 with
        | .error e => .error e
        | .ok (fname, r2) => parsePostfixTail fuel (.eField base fname) r2
      | [] => .ok (base, [])
      | .tWord _ :: _ => .ok (base, rest)
      | .tCount _ :: _ => .ok (base, rest)
      | .tText _ :: _ => .ok (base, rest)
      | .tDot :: _ => .ok (base, rest)
      | .tComma :: _ => .ok (base, rest)
      | .tLParen :: _ => .ok (base, rest)
      | .tRParen :: _ => .ok (base, rest)

  def parseAtomAux : Nat → List Token → Except String (Expr × List Token)
    | 0, _ => .error "atom parser fuel exhausted"
    | fuel + 1, ts =>
      match ts with
      | [] => .error "unexpected end of input in expression"
      | .tCount c :: rest => .ok (.eCount c, rest)
      | .tText s :: rest => .ok (.eText s, rest)
      | .tLParen :: rest =>
        match parseExprAux fuel rest with
        | .error e => .error e
        | .ok (inner, r1) =>
          match expectRParen r1 with
          | .error e => .error e
          | .ok r2 => .ok (inner, r2)
      | .tWord s :: rest =>
        if strEq s "true" then .ok (.eBool true, rest)
        else if strEq s "false" then .ok (.eBool false, rest)
        else if strEq s "empty_one" then .ok (.eEmptyOne, rest)
        else if strEq s "read_line" then .ok (.eReadLine, rest)
        else if strEq s "read_source" then .ok (.eReadSource, rest)
        else if strEq s "part" then
          match expectCountTok rest with
          | .error e => .error e
          | .ok (c1, r1) =>
            match expectWord "over" r1 with
            | .error e => .error e
            | .ok r2 =>
              match expectCountTok r2 with
              | .error e => .error e
              | .ok (c2, r3) =>
                match partFromCounts c1 c2 with
                | .error e => .error e
                | .ok p => .ok (.ePart p, r3)
        else if strEq s "ratio" then
          match expectCountTok rest with
          | .error e => .error e
          | .ok (c1, r1) =>
            match expectWord "over" r1 with
            | .error e => .error e
            | .ok r2 =>
              match expectCountTok r2 with
              | .error e => .error e
              | .ok (c2, r3) => .ok (.eRatio (ratioFromCounts c1 c2), r3)
        else if strEq s "empty" then
          match expectWord "list" rest with
          | .error e => .error e
          | .ok r1 =>
            match expectWord "of" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseTypeAux (fuel + 1) r2 with
              | .error e => .error e
              | .ok (ty, r3) => .ok (.eEmptyList ty, r3)
        else if strEq s "a" then
          match expectWord "new" rest with
          | .error e => .error e
          | .ok r1 =>
            match expectIdent r1 with
            | .error e => .error e
            | .ok (rname, r2) =>
              match expectWord "with" r2 with
              | .error e => .error e
              | .ok r3 =>
                match parseRecordArgs fuel r3 [] with
                | .error e => .error e
                | .ok (fargs, r4) => .ok (.eRecord rname fargs, r4)
        else if strEq s "choice" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (cname, r1) =>
            match expectIdent r1 with
            | .error e => .error e
            | .ok (vname, r2) =>
              match r2 with
              | .tWord w :: r3 =>
                if strEq w "with" then
                  match parseAndExprList fuel r3 [] with
                  | .error e => .error e
                  | .ok (args, r4) => .ok (.eChoice cname vname args, r4)
                else .ok (.eChoice cname vname [], r2)
              | [] => .ok (.eChoice cname vname [], [])
              | .tCount _ :: _ => .ok (.eChoice cname vname [], r2)
              | .tText _ :: _ => .ok (.eChoice cname vname [], r2)
              | .tDot :: _ => .ok (.eChoice cname vname [], r2)
              | .tComma :: _ => .ok (.eChoice cname vname [], r2)
              | .tLParen :: _ => .ok (.eChoice cname vname [], r2)
              | .tRParen :: _ => .ok (.eChoice cname vname [], r2)
              | .tAposS :: _ => .ok (.eChoice cname vname [], r2)
        else if strEq s "call" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (fname, r1) =>
            match r1 with
            | .tWord w :: r2 =>
              if strEq w "with" then
                match parseAndExprList fuel r2 [] with
                | .error e => .error e
                | .ok (args, r3) => .ok (.eCall fname args, r3)
              else .ok (.eCall fname [], r1)
            | [] => .ok (.eCall fname [], [])
            | .tCount _ :: _ => .ok (.eCall fname [], r1)
            | .tText _ :: _ => .ok (.eCall fname [], r1)
            | .tDot :: _ => .ok (.eCall fname [], r1)
            | .tComma :: _ => .ok (.eCall fname [], r1)
            | .tLParen :: _ => .ok (.eCall fname [], r1)
            | .tRParen :: _ => .ok (.eCall fname [], r1)
            | .tAposS :: _ => .ok (.eCall fname [], r1)
        else if strEq s "field" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (fname, r1) =>
            match expectWord "of" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (target, r3) => .ok (.eField target fname, r3)
        else if strEq s "take" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (small, r1) =>
            match expectWord "from" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (large, r3) => .ok (.eBin .bTake large small, r3)
        else if strEq s "make_part" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (e1, r1) =>
            match expectWord "over" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (e2, r3) => .ok (.eBin .bMakePart e1 e2, r3)
        else if strEq s "make_ratio" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (e1, r1) =>
            match expectWord "over" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (e2, r3) => .ok (.eBin .bMakeRatio e1 e2, r3)
        else if strEq s "text_has" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (e1, r1) =>
            match expectWord "at" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (e2, r3) => .ok (.eBin .bTextHas e1 e2, r3)
        else if strEq s "char_code" then
          match expectWord "of" rest with
          | .error e => .error e
          | .ok r0 =>
            match parseUnaryAux fuel r0 with
            | .error e => .error e
            | .ok (e1, r1) =>
              match expectWord "at" r1 with
              | .error e => .error e
              | .ok r2 =>
                match parseUnaryAux fuel r2 with
                | .error e => .error e
                | .ok (e2, r3) => .ok (.eBin .bCharCode e1 e2, r3)
        else if strEq s "text_slice" then
          match expectWord "of" rest with
          | .error e => .error e
          | .ok r0 =>
            match parseUnaryAux fuel r0 with
            | .error e => .error e
            | .ok (e1, r1) =>
              match expectWord "from" r1 with
              | .error e => .error e
              | .ok r2 =>
                match parseUnaryAux fuel r2 with
                | .error e => .error e
                | .ok (e2, r3) =>
                  match expectWord "for" r3 with
                  | .error e => .error e
                  | .ok r4 =>
                    match parseUnaryAux fuel r4 with
                    | .error e => .error e
                    | .ok (e3, r5) => .ok (.eTextSlice e1 e2 e3, r5)
        else if strEq s "list_has" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (e1, r1) =>
            match expectWord "at" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (e2, r3) => .ok (.eBin .bListHas e1 e2, r3)
        else if strEq s "item" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (pos, r1) =>
            match expectWord "of" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (xs, r3) => .ok (.eBin .bListGet xs pos, r3)
        else if strEq s "list_push" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (xs, r1) =>
            match expectWord "with" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (v, r3) => .ok (.eBin .bListPush xs v, r3)
        else if strEq s "list_prepend" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (xs, r1) =>
            match expectWord "with" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (v, r3) => .ok (.eBin .bListPrepend xs v, r3)
        else if strEq s "list_set" then
          match parseUnaryAux fuel rest with
          | .error e => .error e
          | .ok (xs, r1) =>
            match expectWord "at" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseUnaryAux fuel r2 with
              | .error e => .error e
              | .ok (pos, r3) =>
                match expectWord "to" r3 with
                | .error e => .error e
                | .ok r4 =>
                  match parseUnaryAux fuel r4 with
                  | .error e => .error e
                  | .ok (v, r5) => .ok (.eListSet xs pos v, r5)
        else
          .ok (.eVar s, rest)
      | .tDot :: _ => .error "unexpected '.' in atom"
      | .tComma :: _ => .error "unexpected ',' in atom"
      | .tRParen :: _ => .error "unexpected ')' in atom"
      | .tAposS :: _ => .error "unexpected possessive in atom"

  def parseAndExprList : Nat → List Token → List Expr → Except String (List Expr × List Token)
    | 0, _, _ => .error "argument list parser fuel exhausted"
    | fuel + 1, ts, acc =>
      match parseUnaryAux fuel ts with
      | .error e => .error e
      | .ok (e, r1) =>
        match r1 with
        | .tWord w :: r2 =>
          if strEq w "and" then parseAndExprList fuel r2 (e :: acc)
          else .ok ((e :: acc).reverse, r1)
        | [] => .ok ((e :: acc).reverse, [])
        | .tCount _ :: _ => .ok ((e :: acc).reverse, r1)
        | .tText _ :: _ => .ok ((e :: acc).reverse, r1)
        | .tDot :: _ => .ok ((e :: acc).reverse, r1)
        | .tComma :: _ => .ok ((e :: acc).reverse, r1)
        | .tLParen :: _ => .ok ((e :: acc).reverse, r1)
        | .tRParen :: _ => .ok ((e :: acc).reverse, r1)
        | .tAposS :: _ => .ok ((e :: acc).reverse, r1)

  def parseRecordArgs : Nat → List Token → List (String × Expr) → Except String (List (String × Expr) × List Token)
    | 0, _, _ => .error "record constructor parser fuel exhausted"
    | fuel + 1, ts, acc =>
      match expectIdent ts with
      | .error e => .error e
      | .ok (fname, r1) =>
        match parseUnaryAux fuel r1 with
        | .error e => .error e
        | .ok (fval, r2) =>
          match r2 with
          | .tComma :: r3 =>
            match r3 with
            | .tWord w :: r4 =>
              if strEq w "and" then parseRecordArgs fuel r4 ((fname, fval) :: acc)
              else parseRecordArgs fuel r3 ((fname, fval) :: acc)
            | [] => .error "unexpected end after ',' in record constructor"
            | .tCount _ :: _ => parseRecordArgs fuel r3 ((fname, fval) :: acc)
            | .tText _ :: _ => parseRecordArgs fuel r3 ((fname, fval) :: acc)
            | .tDot :: _ => .error "unexpected '.' after ','"
            | .tComma :: _ => .error "unexpected ',' after ','"
            | .tLParen :: _ => .error "unexpected '(' after ','"
            | .tRParen :: _ => .error "unexpected ')' after ','"
            | .tAposS :: _ => .error "unexpected possessive after ','"
          | .tWord w :: r3 =>
            if strEq w "and" then parseRecordArgs fuel r3 ((fname, fval) :: acc)
            else .ok (((fname, fval) :: acc).reverse, r2)
          | [] => .ok (((fname, fval) :: acc).reverse, [])
          | .tCount _ :: _ => .ok (((fname, fval) :: acc).reverse, r2)
          | .tText _ :: _ => .ok (((fname, fval) :: acc).reverse, r2)
          | .tDot :: _ => .ok (((fname, fval) :: acc).reverse, r2)
          | .tLParen :: _ => .ok (((fname, fval) :: acc).reverse, r2)
          | .tRParen :: _ => .ok (((fname, fval) :: acc).reverse, r2)
          | .tAposS :: _ => .ok (((fname, fval) :: acc).reverse, r2)
end

/-! ### Statement & Block Parser -/

def isBlockEndTok : List Token → Bool
  | .tWord s :: _ => strEq s "Done" || strEq s "Otherwise" || strEq s "When"
  | [] => true
  | .tCount _ :: _ => false
  | .tText _ :: _ => false
  | .tDot :: _ => false
  | .tComma :: _ => false
  | .tLParen :: _ => false
  | .tRParen :: _ => false
  | .tAposS :: _ => false

def parseBinderList : Nat → List Token → List String → Except String (List String × List Token)
  | 0, _, _ => .error "binder list fuel exhausted"
  | fuel + 1, ts, acc =>
    match expectIdent ts with
    | .error e => .error e
    | .ok (b, r1) =>
      match r1 with
      | .tWord w :: r2 =>
        if strEq w "and" then parseBinderList fuel r2 (b :: acc)
        else .ok ((b :: acc).reverse, r1)
      | [] => .ok ((b :: acc).reverse, [])
      | .tCount _ :: _ => .ok ((b :: acc).reverse, r1)
      | .tText _ :: _ => .ok ((b :: acc).reverse, r1)
      | .tDot :: _ => .ok ((b :: acc).reverse, r1)
      | .tComma :: _ => .ok ((b :: acc).reverse, r1)
      | .tLParen :: _ => .ok ((b :: acc).reverse, r1)
      | .tRParen :: _ => .ok ((b :: acc).reverse, r1)
      | .tAposS :: _ => .ok ((b :: acc).reverse, r1)

mutual
  def parseStmtsAux : Nat → List Token → List Stmt → Except String (List Stmt × List Token)
    | 0, _, _ => .error "statement block fuel exhausted"
    | fuel + 1, ts, acc =>
      if isBlockEndTok ts then .ok (acc.reverse, ts)
      else
        match parseStmtAux fuel ts with
        | .error e => .error e
        | .ok (st, rest) => parseStmtsAux fuel rest (st :: acc)

  def parseStmtAux : Nat → List Token → Except String (Stmt × List Token)
    | 0, _ => .error "statement parser fuel exhausted"
    | fuel + 1, ts =>
      match ts with
      | [] => .error "unexpected end of input in statement"
      | .tWord s :: rest =>
        if strEq s "Let" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (v, r1) =>
            match expectWord "be" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseExprAux (fuel + 1) r2 with
              | .error e => .error e
              | .ok (e, r3) =>
                match expectDot r3 with
                | .error err => .error err
                | .ok r4 => .ok (.sLet v e, r4)
        else if strEq s "Set" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (v, r1) =>
            match expectWord "to" r1 with
            | .error e => .error e
            | .ok r2 =>
              match parseExprAux (fuel + 1) r2 with
              | .error e => .error e
              | .ok (e, r3) =>
                match expectDot r3 with
                | .error err => .error err
                | .ok r4 => .ok (.sSet v e, r4)
        else if strEq s "Say" then
          match parseExprAux (fuel + 1) rest with
          | .error e => .error e
          | .ok (e, r1) =>
            match expectDot r1 with
            | .error err => .error err
            | .ok r2 => .ok (.sSay e, r2)
        else if strEq s "Give" then
          match expectWord "back" rest with
          | .error e => .error e
          | .ok r1 =>
            match parseExprAux (fuel + 1) r1 with
            | .error e => .error e
            | .ok (e, r2) =>
              match expectDot r2 with
              | .error err => .error err
              | .ok r3 => .ok (.sReturn e, r3)
        else if strEq s "If" then
          match parseExprAux (fuel + 1) rest with
          | .error e => .error e
          | .ok (cond, r1) =>
            match expectDot r1 with
            | .error err => .error err
            | .ok r2 =>
              match parseStmtsAux fuel r2 [] with
              | .error err => .error err
              | .ok (thenBody, r3) =>
                match r3 with
                | .tWord w :: r4 =>
                  if strEq w "Otherwise" then
                    match expectDot r4 with
                    | .error err => .error err
                    | .ok r5 =>
                      match parseStmtsAux fuel r5 [] with
                      | .error err => .error err
                      | .ok (elseBody, r6) =>
                        match expectWord "Done" r6 with
                        | .error err => .error err
                        | .ok r7 =>
                          match expectDot r7 with
                          | .error err => .error err
                          | .ok r8 => .ok (.sIf cond thenBody elseBody, r8)
                  else if strEq w "Done" then
                    match expectDot r4 with
                    | .error err => .error err
                    | .ok r5 => .ok (.sIf cond thenBody [], r5)
                  else .error "expected 'Otherwise.' or 'Done.' to close If block"
                | [] => .error "unterminated If block (expected 'Done.')"
                | .tCount _ :: _ => .error "expected 'Done.' to close If block"
                | .tText _ :: _ => .error "expected 'Done.' to close If block"
                | .tDot :: _ => .error "expected 'Done.' to close If block"
                | .tComma :: _ => .error "expected 'Done.' to close If block"
                | .tLParen :: _ => .error "expected 'Done.' to close If block"
                | .tRParen :: _ => .error "expected 'Done.' to close If block"
                | .tAposS :: _ => .error "expected 'Done.' to close If block"
        else if strEq s "While" then
          match parseExprAux (fuel + 1) rest with
          | .error e => .error e
          | .ok (cond, r1) =>
            match expectDot r1 with
            | .error err => .error err
            | .ok r2 =>
              match parseStmtsAux fuel r2 [] with
              | .error err => .error err
              | .ok (body, r3) =>
                match expectWord "Done" r3 with
                | .error err => .error err
                | .ok r4 =>
                  match expectDot r4 with
                  | .error err => .error err
                  | .ok r5 => .ok (.sWhile cond body, r5)
        else if strEq s "Check" then
          match parseExprAux (fuel + 1) rest with
          | .error e => .error e
          | .ok (scrut, r1) =>
            match expectDot r1 with
            | .error err => .error err
            | .ok r2 =>
              match parseCheckArms fuel r2 [] with
              | .error err => .error err
              | .ok (arms, r3) =>
                match expectWord "Done" r3 with
                | .error err => .error err
                | .ok r4 =>
                  match expectDot r4 with
                  | .error err => .error err
                  | .ok r5 => .ok (.sCheck scrut arms, r5)
        else
          .error (strApp "unknown statement starter '" (strApp s "'"))
      | .tCount _ :: _ => .error "expected statement starter word"
      | .tText _ :: _ => .error "expected statement starter word"
      | .tDot :: _ => .error "unexpected empty statement '.'"
      | .tComma :: _ => .error "unexpected ',' in statement"
      | .tLParen :: _ => .error "unexpected '(' in statement"
      | .tRParen :: _ => .error "unexpected ')' in statement"
      | .tAposS :: _ => .error "unexpected possessive in statement"

  def parseCheckArms : Nat → List Token → List (String × List String × List Stmt) →
      Except String (List (String × List String × List Stmt) × List Token)
    | 0, _, _ => .error "check arms fuel exhausted"
    | fuel + 1, ts, acc =>
      match ts with
      | .tWord w :: rest =>
        if strEq w "When" then
          match expectIdent rest with
          | .error e => .error e
          | .ok (vname, r1) =>
            match r1 with
            | .tWord w2 :: r2 =>
              if strEq w2 "with" then
                match parseBinderList (fuel + 1) r2 [] with
                | .error e => .error e
                | .ok (bs, r3) =>
                  match expectDot r3 with
                  | .error e => .error e
                  | .ok r4 =>
                    match parseStmtsAux fuel r4 [] with
                    | .error e => .error e
                    | .ok (body, r5) => parseCheckArms fuel r5 ((vname, bs, body) :: acc)
              else .error "expected 'with' or '.' after When variant"
            | .tDot :: r2 =>
              match parseStmtsAux fuel r2 [] with
              | .error e => .error e
              | .ok (body, r3) => parseCheckArms fuel r3 ((vname, [], body) :: acc)
            | [] => .error "unexpected end in When arm"
            | .tCount _ :: _ => .error "expected 'with' or '.' in When arm"
            | .tText _ :: _ => .error "expected 'with' or '.' in When arm"
            | .tComma :: _ => .error "expected 'with' or '.' in When arm"
            | .tLParen :: _ => .error "expected 'with' or '.' in When arm"
            | .tRParen :: _ => .error "expected 'with' or '.' in When arm"
            | .tAposS :: _ => .error "expected 'with' or '.' in When arm"
        else .ok (acc.reverse, ts)
      | [] => .ok (acc.reverse, [])
      | .tCount _ :: _ => .ok (acc.reverse, ts)
      | .tText _ :: _ => .ok (acc.reverse, ts)
      | .tDot :: _ => .ok (acc.reverse, ts)
      | .tComma :: _ => .ok (acc.reverse, ts)
      | .tLParen :: _ => .ok (acc.reverse, ts)
      | .tRParen :: _ => .ok (acc.reverse, ts)
      | .tAposS :: _ => .ok (acc.reverse, ts)
end

/-! ### Top-Level Declarations Parser -/

def parseFieldDecls : Nat → List Token → List (String × FType) → Except String (List (String × FType) × List Token)
  | 0, _, _ => .error "field list fuel exhausted"
  | fuel + 1, ts, acc =>
    match expectIdent ts with
    | .error e => .error e
    | .ok (fname, r1) =>
      match expectWord "as" r1 with
      | .error e => .error e
      | .ok r2 =>
        match parseTypeAux (fuel + 1) r2 with
        | .error e => .error e
        | .ok (fty, r3) =>
          match r3 with
          | .tComma :: r4 =>
            match r4 with
            | .tWord w :: r5 =>
              if strEq w "or" then .ok (((fname, fty) :: acc).reverse, r3)
              else if strEq w "and" then parseFieldDecls fuel r5 ((fname, fty) :: acc)
              else parseFieldDecls fuel r4 ((fname, fty) :: acc)
            | [] => .error "unexpected end after ',' in field list"
            | .tCount _ :: _ => .error "expected field name after ','"
            | .tText _ :: _ => .error "expected field name after ','"
            | .tDot :: _ => .error "expected field name after ','"
            | .tComma :: _ => .error "expected field name after ','"
            | .tLParen :: _ => .error "expected field name after ','"
            | .tRParen :: _ => .error "expected field name after ','"
            | .tAposS :: _ => .error "expected field name after ','"
          | .tWord w :: r4 =>
            if strEq w "and" then parseFieldDecls fuel r4 ((fname, fty) :: acc)
            else .ok (((fname, fty) :: acc).reverse, r3)
          | [] => .ok (((fname, fty) :: acc).reverse, [])
          | .tCount _ :: _ => .ok (((fname, fty) :: acc).reverse, r3)
          | .tText _ :: _ => .ok (((fname, fty) :: acc).reverse, r3)
          | .tDot :: _ => .ok (((fname, fty) :: acc).reverse, r3)
          | .tLParen :: _ => .ok (((fname, fty) :: acc).reverse, r3)
          | .tRParen :: _ => .ok (((fname, fty) :: acc).reverse, r3)
          | .tAposS :: _ => .ok (((fname, fty) :: acc).reverse, r3)

def parseVariantDecls : Nat → List Token → List VariantDef → Except String (List VariantDef × List Token)
  | 0, _, _ => .error "variant list fuel exhausted"
  | fuel + 1, ts, acc =>
    match expectIdent ts with
    | .error e => .error e
    | .ok (vname, r1) =>
      let resPay : Except String (List (String × FType) × List Token) :=
        match r1 with
        | .tWord w :: r2 =>
          if strEq w "with" then parseFieldDecls (fuel + 1) r2 []
          else .ok ([], r1)
        | [] => .ok ([], [])
        | .tCount _ :: _ => .ok ([], r1)
        | .tText _ :: _ => .ok ([], r1)
        | .tDot :: _ => .ok ([], r1)
        | .tComma :: _ => .ok ([], r1)
        | .tLParen :: _ => .ok ([], r1)
        | .tRParen :: _ => .ok ([], r1)
        | .tAposS :: _ => .ok ([], r1)
      match resPay with
      | .error e => .error e
      | .ok (pay, r2) =>
        let vd : VariantDef := ⟨vname, pay⟩
        match r2 with
        | .tComma :: r3 =>
          match r3 with
          | .tWord w :: r4 =>
            if strEq w "or" then parseVariantDecls fuel r4 (vd :: acc)
            else parseVariantDecls fuel r3 (vd :: acc)
          | [] => .error "unexpected end after ',' in choice"
          | .tCount _ :: _ => .error "expected variant after ','"
          | .tText _ :: _ => .error "expected variant after ','"
          | .tDot :: _ => .error "expected variant after ','"
          | .tComma :: _ => .error "expected variant after ','"
          | .tLParen :: _ => .error "expected variant after ','"
          | .tRParen :: _ => .error "expected variant after ','"
          | .tAposS :: _ => .error "expected variant after ','"
        | .tWord w :: r3 =>
          if strEq w "or" then parseVariantDecls fuel r3 (vd :: acc)
          else .ok ((vd :: acc).reverse, r2)
        | [] => .ok ((vd :: acc).reverse, [])
        | .tCount _ :: _ => .ok ((vd :: acc).reverse, r2)
        | .tText _ :: _ => .ok ((vd :: acc).reverse, r2)
        | .tDot :: _ => .ok ((vd :: acc).reverse, r2)
        | .tLParen :: _ => .ok ((vd :: acc).reverse, r2)
        | .tRParen :: _ => .ok ((vd :: acc).reverse, r2)
        | .tAposS :: _ => .ok ((vd :: acc).reverse, r2)

def parseProgramAux : Nat → List Token → List RecordDef → List ChoiceDef → List FnDef → Except String Program
  | 0, [], recs, chs, fns => .ok ⟨recs.reverse, chs.reverse, fns.reverse⟩
  | 0, _ :: _, _, _, _ => .error "program parser fuel exhausted"
  | fuel + 1, ts, recs, chs, fns =>
    match ts with
    | [] => .ok ⟨recs.reverse, chs.reverse, fns.reverse⟩
    | .tWord s :: rest =>
      if strEq s "A" || strEq s "An" then
        match expectIdent rest with
        | .error e => .error e
        | .ok (tname, r1) =>
          match r1 with
          | .tWord w :: r2 =>
            if strEq w "has" then
              match parseFieldDecls (fuel + 1) r2 [] with
              | .error e => .error e
              | .ok (fields, r3) =>
                match expectDot r3 with
                | .error e => .error e
                | .ok r4 => parseProgramAux fuel r4 (⟨tname, fields⟩ :: recs) chs fns
            else if strEq w "can" then
              match expectWord "be" r2 with
              | .error e => .error e
              | .ok r3 =>
                match parseVariantDecls (fuel + 1) r3 [] with
                | .error e => .error e
                | .ok (vars, r4) =>
                  match expectDot r4 with
                  | .error e => .error e
                  | .ok r5 => parseProgramAux fuel r5 recs (⟨tname, vars⟩ :: chs) fns
            else .error "expected 'has' or 'can be' after type name"
          | [] => .error "unexpected end after type name"
          | .tCount _ :: _ => .error "expected 'has' or 'can be'"
          | .tText _ :: _ => .error "expected 'has' or 'can be'"
          | .tDot :: _ => .error "expected 'has' or 'can be'"
          | .tComma :: _ => .error "expected 'has' or 'can be'"
          | .tLParen :: _ => .error "expected 'has' or 'can be'"
          | .tRParen :: _ => .error "expected 'has' or 'can be'"
          | .tAposS :: _ => .error "expected 'has' or 'can be'"
      else if strEq s "To" then
        match expectIdent rest with
        | .error e => .error e
        | .ok (fname, r1) =>
          let paramsRes : Except String (List (String × FType) × List Token) :=
            match r1 with
            | .tWord w :: r2 =>
              if strEq w "with" then parseFieldDecls (fuel + 1) r2 []
              else .ok ([], r1)
            | [] => .ok ([], [])
            | .tCount _ :: _ => .ok ([], r1)
            | .tText _ :: _ => .ok ([], r1)
            | .tDot :: _ => .ok ([], r1)
            | .tComma :: _ => .ok ([], r1)
            | .tLParen :: _ => .ok ([], r1)
            | .tRParen :: _ => .ok ([], r1)
            | .tAposS :: _ => .ok ([], r1)
          match paramsRes with
          | .error e => .error e
          | .ok (params, r2) =>
            match expectWord "returning" r2 with
            | .error e => .error e
            | .ok r3 =>
              match parseTypeAux (fuel + 1) r3 with
              | .error e => .error e
              | .ok (retTy, r4) =>
                match expectDot r4 with
                | .error e => .error e
                | .ok r5 =>
                  match parseStmtsAux (fuel + 1) r5 [] with
                  | .error e => .error e
                  | .ok (body, r6) =>
                    match expectWord "Done" r6 with
                    | .error e => .error e
                    | .ok r7 =>
                      match expectDot r7 with
                      | .error e => .error e
                      | .ok r8 =>
                        parseProgramAux fuel r8 recs chs (⟨fname, params, retTy, body⟩ :: fns)
      else .error (strApp "expected top-level 'A', 'An', or 'To', got '" (strApp s "'"))
    | .tCount _ :: _ => .error "expected top-level declaration"
    | .tText _ :: _ => .error "expected top-level declaration"
    | .tDot :: _ => .error "unexpected '.' at top level"
    | .tComma :: _ => .error "unexpected ',' at top level"
    | .tLParen :: _ => .error "unexpected '(' at top level"
    | .tRParen :: _ => .error "unexpected ')' at top level"
    | .tAposS :: _ => .error "unexpected possessive at top level"

def parseTokens (ts : List Token) : Except String Program :=
  parseProgramAux (ts.length * 4 + 16) ts [] [] []

def parseSource (source : String) : Except String Program :=
  match lex source with
  | .error e => .error e
  | .ok ts => parseTokens ts

end SFT.Applications.FoldProse.Parser
