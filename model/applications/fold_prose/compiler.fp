# ==============================================================================
# FoldProse Self-Hosted Compiler (compiler.fp)
# Written 100% in Plain-English Fluid Prose under Zero-Axiom SFT Constraints
#
# Compiles any FoldProse (.fp) source file (including itself!) to the exact
# canonical prefix-free SFT-VM bytecode (.sftbc), matching the Lean 4.35.0
# verified reference compiler byte-for-byte:
#   SHA256(stage1.sftbc) == SHA256(stage2.sftbc) == SHA256(stage3.sftbc)
#
# Hard SFT invariants:
# - Zero floats, zero signed ints, zero semantic zero ('0' is never a Count).
# - Exact Part (0, 1] and Ratio normalization via native SFT operations.
# - Exhaustive Check matching, 1-based indexing, explicit Done. closures.
# ==============================================================================

# ------------------------------------------------------------------------------
# Section 1: Core Data Schemas (Tokens, Types, AST, Results)
# ------------------------------------------------------------------------------

A Tok can be TWord with text as Text, or TCount with val as Count, or TText with text as Text, or TDot, or TComma, or TLParen, or TRParen, or TAposS.

A LexRes can be LexOk with toks as List of Tok, or LexErr with msg as Text.

A FType can be TyCount, or TyPart, or TyRatio, or TyScalar, or TyBool, or TyText, or TyList with inner as FType, or TyRecord with name as Text, or TyChoice with name as Text.

A FieldDecl has name as Text, ty as FType.
A RecordDef has name as Text, fields as List of FieldDecl.
A VariantDef has name as Text, payload as List of FieldDecl.
A ChoiceDef has name as Text, variants as List of VariantDef.

A FieldExpr has name as Text, val as Expr.
A CheckArm has variant as Text, binders as List of Text, body as List of Stmt.

A Expr can be ECount with val as Count, or EPart with val as Part, or ERatio with val as Ratio, or EEmptyOne, or EBool with val as Bool, or EText with val as Text, or EEmptyList with elem_ty as FType, or EVar with name as Text, or EUn with op as Text and arg as Expr, or EBin with op as Text and lhs as Expr and rhs as Expr, or EListSet with xs as Expr and pos as Expr and val as Expr, or ETextSlice with txt as Expr and start_pos as Expr and len as Expr, or ERecord with rname as Text and fields as List of FieldExpr, or EField with target as Expr and fname as Text, or EChoice with cname as Text and vname as Text and args as List of Expr, or ECall with fname as Text and args as List of Expr, or EReadLine, or EReadSource.

A Stmt can be SLet with name as Text and val as Expr, or SSet with name as Text and val as Expr, or SSay with val as Expr, or SReturn with val as Expr, or SIf with cond as Expr and then_b as List of Stmt and else_b as List of Stmt, or SWhile with cond as Expr and body as List of Stmt, or SCheck with scrut as Expr and arms as List of CheckArm.

A FnDef has name as Text, params as List of FieldDecl, ret_ty as FType, body as List of Stmt.
A Prog has records as List of RecordDef, choices as List of ChoiceDef, functions as List of FnDef.

# Parser Result Choices
A RestRes can be RestOk with rest as List of Tok, or RestErr with msg as Text.
A IdentRes can be IdentOk with name as Text and rest as List of Tok, or IdentErr with msg as Text.
A CountRes can be CountOk with val as Count and rest as List of Tok, or CountErr with msg as Text.
A TypeRes can be TypeOk with ty as FType and rest as List of Tok, or TypeErr with msg as Text.
A ExprRes can be ExprOk with expr as Expr and rest as List of Tok, or ExprErr with msg as Text.
A ExprListRes can be ExprListOk with exprs as List of Expr and rest as List of Tok, or ExprListErr with msg as Text.
A FieldExprListRes can be FieldExprListOk with fields as List of FieldExpr and rest as List of Tok, or FieldExprListErr with msg as Text.
A StmtRes can be StmtOk with stmt as Stmt and rest as List of Tok, or StmtErr with msg as Text.
A StmtListRes can be StmtListOk with stmts as List of Stmt and rest as List of Tok, or StmtListErr with msg as Text.
A ArmListRes can be ArmListOk with arms as List of CheckArm and rest as List of Tok, or ArmListErr with msg as Text.
A StrListRes can be StrListOk with strs as List of Text and rest as List of Tok, or StrListErr with msg as Text.
A FieldDeclListRes can be FieldDeclListOk with decls as List of FieldDecl and rest as List of Tok, or FieldDeclListErr with msg as Text.
A VariantListRes can be VariantListOk with variants as List of VariantDef and rest as List of Tok, or VariantListErr with msg as Text.
A ProgRes can be ProgOk with prog as Prog, or ProgErr with msg as Text.

# Checker Result Choices & Context
A OptRecord can be SomeRecord with rec as RecordDef, or NoRecord.
A OptChoice can be SomeChoice with ch as ChoiceDef, or NoChoice.
A OptVariant can be SomeVariant with vr as VariantDef, or NoVariant.
A OptFn can be SomeFn with fn as FnDef, or NoFn.
A OptType can be SomeType with ty as FType, or NoType.

A UnitRes can be UnitOk, or UnitErr with msg as Text.
A TyRes can be TyOk with ty as FType, or TyErr with msg as Text.
A FieldDeclsRes can be FieldDeclsOk with decls as List of FieldDecl, or FieldDeclsErr with msg as Text.
A RecsRes can be RecsOk with recs as List of RecordDef, or RecsErr with msg as Text.
A VarsRes can be VarsOk with vars as List of VariantDef, or VarsErr with msg as Text.
A ChoicesRes can be ChoicesOk with choices as List of ChoiceDef, or ChoicesErr with msg as Text.
A NormExprRes can be NormExprOk with expr as Expr, or NormExprErr with msg as Text.
A NormExprListRes can be NormExprListOk with exprs as List of Expr, or NormExprListErr with msg as Text.
A NormFieldExprsRes can be NormFieldExprsOk with fields as List of FieldExpr, or NormFieldExprsErr with msg as Text.
A NormStmtRes can be NormStmtOk with stmt as Stmt, or NormStmtErr with msg as Text.
A NormStmtsRes can be NormStmtsOk with stmts as List of Stmt, or NormStmtsErr with msg as Text.
A NormArmsRes can be NormArmsOk with arms as List of CheckArm, or NormArmsErr with msg as Text.
A NormFnRes can be NormFnOk with fn as FnDef, or NormFnErr with msg as Text.
A NormFnsRes can be NormFnsOk with fns as List of FnDef, or NormFnsErr with msg as Text.

A EnvEntry has name as Text, ty as FType.
A CheckCtx has records as List of RecordDef, choices as List of ChoiceDef, functions as List of FnDef, ret_ty as FType.
A CheckStmtRes can be CheckStmtOk with env as List of EnvEntry and did_ret as Bool, or CheckStmtErr with msg as Text.
A BoolRes can be BoolOk with flag as Bool, or BoolErr with msg as Text.

# ------------------------------------------------------------------------------
# Section 2: Fluid Prose Lexer (Exact Parity with Lexer.lean)
# ------------------------------------------------------------------------------

To is_space_byte with b as Count returning Bool.
  Give back (b equals 32) or_else (b equals 9) or_else (b equals 10) or_else (b equals 13).
Done.

To is_digit_byte with b as Count returning Bool.
  Give back (b is_at_least 48) and_also (b is_at_most 57).
Done.

To is_alpha_byte with b as Count returning Bool.
  Let upper be (b is_at_least 65) and_also (b is_at_most 90).
  Let lower be (b is_at_least 97) and_also (b is_at_most 122).
  Give back upper or_else lower or_else (b equals 95).
Done.

To is_word_byte with b as Count returning Bool.
  Give back (call is_alpha_byte with b) or_else (call is_digit_byte with b).
Done.

To lex_source with src as Text returning LexRes.
  Let pos be 1.
  Let acc be empty list of Tok.

  While text_has src at pos.
    Let b be char_code of src at pos.

    If call is_space_byte with b.
      Set pos to pos plus 1.
    Otherwise.
      If b equals 35.
        # Skip '#' line comment until newline (10)
        Set pos to pos plus 1.
        Let in_cmt be true.
        While in_cmt and_also (text_has src at pos).
          Let cb be char_code of src at pos.
          Set pos to pos plus 1.
          If cb equals 10.
            Set in_cmt to false.
          Done.
        Done.
      Otherwise.
        If b equals 46.
          Set acc to list_prepend acc with (choice Tok TDot).
          Set pos to pos plus 1.
        Otherwise.
          If b equals 44.
            Set acc to list_prepend acc with (choice Tok TComma).
            Set pos to pos plus 1.
          Otherwise.
            If b equals 40.
              Set acc to list_prepend acc with (choice Tok TLParen).
              Set pos to pos plus 1.
            Otherwise.
              If b equals 41.
                Set acc to list_prepend acc with (choice Tok TRParen).
                Set pos to pos plus 1.
              Otherwise.
                If b equals 39.
                  # Possessive 's (exact parity with Lexer.lean)
                  Let p1 be pos plus 1.
                  If text_has src at p1.
                    Let b1 be char_code of src at p1.
                    If b1 equals 115.
                      Set acc to list_prepend acc with (choice Tok TAposS).
                      Set pos to pos plus 2.
                    Otherwise.
                      Give back choice LexRes LexErr with "expected 's after apostrophe".
                    Done.
                  Otherwise.
                    Give back choice LexRes LexErr with "expected 's after apostrophe".
                  Done.
                Otherwise.
                  If b equals 45.
                    Give back choice LexRes LexErr with "SFT forbids negative numeric sign '-'".
                  Otherwise.
                    If b equals 34.
                      # String literal "..." with full UTF-8 byte-slice preservation (exact parity with Lexer.lean)
                      Set pos to pos plus 1.
                      Let parts be empty list of Text.
                      Let seg_start be pos.
                      Let closed be false.
                      While (not closed) and_also (text_has src at pos).
                        Let sb be char_code of src at pos.
                        If sb equals 34.
                          If pos is_above seg_start.
                            Set parts to list_prepend parts with (text_slice of src from seg_start for (pos minus seg_start)).
                          Done.
                          Set closed to true.
                          Set pos to pos plus 1.
                        Otherwise.
                          If sb equals 92.
                            If pos is_above seg_start.
                              Set parts to list_prepend parts with (text_slice of src from seg_start for (pos minus seg_start)).
                            Done.
                            Let np be pos plus 1.
                            If not (text_has src at np).
                              Give back choice LexRes LexErr with "unterminated string escape".
                            Done.
                            Let eb be char_code of src at np.
                            If eb equals 110.
                              Set parts to list_prepend parts with (char_from_code 10).
                            Otherwise.
                              If eb equals 116.
                                Set parts to list_prepend parts with (char_from_code 9).
                              Otherwise.
                                If eb equals 34.
                                  Set parts to list_prepend parts with (char_from_code 34).
                                Otherwise.
                                  If eb equals 92.
                                    Set parts to list_prepend parts with (char_from_code 92).
                                  Otherwise.
                                    Give back choice LexRes LexErr with "unsupported escape sequence in string literal".
                                  Done.
                                Done.
                              Done.
                            Done.
                            Set pos to pos plus 2.
                            Set seg_start to pos.
                          Otherwise.
                            Set pos to pos plus 1.
                          Done.
                        Done.
                      Done.
                      If not closed.
                        Give back choice LexRes LexErr with "unterminated string literal".
                      Done.
                      Let lit_txt be text_join of (list_reverse of parts).
                      Set acc to list_prepend acc with (choice Tok TText with lit_txt).
                    Otherwise.
                      If call is_digit_byte with b.
                        If b equals 48.
                          Give back choice LexRes LexErr with "SFT forbids semantic zero or leading-zero literal".
                        Done.
                        Let num_val be b minus 48.
                        Set pos to pos plus 1.
                        Let reading_num be true.
                        While reading_num and_also (text_has src at pos).
                          Let db be char_code of src at pos.
                          If call is_digit_byte with db.
                            If db equals 48.
                              Set num_val to num_val times 10.
                            Otherwise.
                              Set num_val to (num_val times 10) plus (db minus 48).
                            Done.
                            Set pos to pos plus 1.
                          Otherwise.
                            Set reading_num to false.
                          Done.
                        Done.
                        # Reject floating-point literal like 3.14
                        If text_has src at pos.
                          Let maybe_dot be char_code of src at pos.
                          If maybe_dot equals 46.
                            Let after_dot be pos plus 1.
                            If text_has src at after_dot.
                              Let frac_b be char_code of src at after_dot.
                              If call is_digit_byte with frac_b.
                                Give back choice LexRes LexErr with "SFT forbids floating-point literals".
                              Done.
                            Done.
                          Done.
                        Done.
                        Set acc to list_prepend acc with (choice Tok TCount with num_val).
                      Otherwise.
                        If call is_alpha_byte with b.
                          Let start_p be pos.
                          Set pos to pos plus 1.
                          Let reading_w be true.
                          While reading_w and_also (text_has src at pos).
                            Let wb be char_code of src at pos.
                            If call is_word_byte with wb.
                              Set pos to pos plus 1.
                            Otherwise.
                              Set reading_w to false.
                            Done.
                          Done.
                          Let wlen be pos minus start_p.
                          Let word_txt be text_slice of src from start_p for wlen.
                          Set acc to list_prepend acc with (choice Tok TWord with word_txt).
                        Otherwise.
                          Give back choice LexRes LexErr with "unexpected character in FoldProse source".
                        Done.
                      Done.
                    Done.
                  Done.
                Done.
              Done.
            Done.
          Done.
        Done.
      Done.
    Done.
  Done.

  Give back choice LexRes LexOk with (list_reverse of acc).
Done.

# ------------------------------------------------------------------------------
# Section 3: Unambiguous Fluid Prose Parser (Exact Parity with Parser.lean)
# ------------------------------------------------------------------------------

To tok_is_word with tok as Tok and target as Text returning Bool.
  Check tok.
    When TWord with s.
      Give back s equals target.
    When TCount with v.
      Give back false.
    When TText with s.
      Give back false.
    When TDot.
      Give back false.
    When TComma.
      Give back false.
    When TLParen.
      Give back false.
    When TRParen.
      Give back false.
    When TAposS.
      Give back false.
  Done.
Done.

To expect_word with target as Text and toks as List of Tok returning RestRes.
  If list_empty of toks.
    Give back choice RestRes RestErr with ("unexpected end of input, expected " joined_with target).
  Done.
  Let hd be list_head of toks.
  If call tok_is_word with hd and target.
    Give back choice RestRes RestOk with (list_tail of toks).
  Done.
  Give back choice RestRes RestErr with ("expected keyword " joined_with target).
Done.

To expect_dot with toks as List of Tok returning RestRes.
  If list_empty of toks.
    Give back choice RestRes RestErr with "unexpected end of input, expected '.'".
  Done.
  Let hd be list_head of toks.
  Check hd.
    When TDot.
      Give back choice RestRes RestOk with (list_tail of toks).
    When TWord with s.
      Give back choice RestRes RestErr with ("expected '.' at end of sentence, got " joined_with s).
    When TCount with v.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
    When TText with s.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
    When TComma.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
    When TLParen.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
    When TRParen.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
    When TAposS.
      Give back choice RestRes RestErr with "expected '.' at end of sentence".
  Done.
Done.

To expect_rparen with toks as List of Tok returning RestRes.
  If list_empty of toks.
    Give back choice RestRes RestErr with "unexpected end of input, expected ')'".
  Done.
  Let hd be list_head of toks.
  Check hd.
    When TRParen.
      Give back choice RestRes RestOk with (list_tail of toks).
    When TWord with s.
      Give back choice RestRes RestErr with "expected ')'".
    When TCount with v.
      Give back choice RestRes RestErr with "expected ')'".
    When TText with s.
      Give back choice RestRes RestErr with "expected ')'".
    When TDot.
      Give back choice RestRes RestErr with "expected ')'".
    When TComma.
      Give back choice RestRes RestErr with "expected ')'".
    When TLParen.
      Give back choice RestRes RestErr with "expected ')'".
    When TAposS.
      Give back choice RestRes RestErr with "expected ')'".
  Done.
Done.

To expect_ident with toks as List of Tok returning IdentRes.
  If list_empty of toks.
    Give back choice IdentRes IdentErr with "unexpected end of input, expected identifier".
  Done.
  Let hd be list_head of toks.
  Check hd.
    When TWord with s.
      Give back choice IdentRes IdentOk with s and (list_tail of toks).
    When TCount with v.
      Give back choice IdentRes IdentErr with "expected identifier, got count".
    When TText with s.
      Give back choice IdentRes IdentErr with "expected identifier, got text".
    When TDot.
      Give back choice IdentRes IdentErr with "expected identifier, got '.'".
    When TComma.
      Give back choice IdentRes IdentErr with "expected identifier, got ','".
    When TLParen.
      Give back choice IdentRes IdentErr with "expected identifier, got '('".
    When TRParen.
      Give back choice IdentRes IdentErr with "expected identifier, got ')'".
    When TAposS.
      Give back choice IdentRes IdentErr with "expected identifier, got possessive".
  Done.
Done.

To expect_count with toks as List of Tok returning CountRes.
  If list_empty of toks.
    Give back choice CountRes CountErr with "unexpected end of input, expected positive count".
  Done.
  Let hd be list_head of toks.
  Check hd.
    When TCount with v.
      Give back choice CountRes CountOk with v and (list_tail of toks).
    When TWord with s.
      Give back choice CountRes CountErr with "expected positive count".
    When TText with s.
      Give back choice CountRes CountErr with "expected positive count".
    When TDot.
      Give back choice CountRes CountErr with "expected positive count".
    When TComma.
      Give back choice CountRes CountErr with "expected positive count".
    When TLParen.
      Give back choice CountRes CountErr with "expected positive count".
    When TRParen.
      Give back choice CountRes CountErr with "expected positive count".
    When TAposS.
      Give back choice CountRes CountErr with "expected positive count".
  Done.
Done.

To parse_type with toks as List of Tok returning TypeRes.
  If list_empty of toks.
    Give back choice TypeRes TypeErr with "unexpected end of input while parsing type".
  Done.
  Let idr be call expect_ident with toks.
  Check idr.
    When IdentErr with msg.
      Give back choice TypeRes TypeErr with msg.
    When IdentOk with w and rest.
      If w equals "Count".
        Give back choice TypeRes TypeOk with (choice FType TyCount) and rest.
      Done.
      If w equals "Part".
        Give back choice TypeRes TypeOk with (choice FType TyPart) and rest.
      Done.
      If w equals "Ratio".
        Give back choice TypeRes TypeOk with (choice FType TyRatio) and rest.
      Done.
      If w equals "Scalar".
        Give back choice TypeRes TypeOk with (choice FType TyScalar) and rest.
      Done.
      If w equals "Bool".
        Give back choice TypeRes TypeOk with (choice FType TyBool) and rest.
      Done.
      If w equals "Text".
        Give back choice TypeRes TypeOk with (choice FType TyText) and rest.
      Done.
      If w equals "List".
        Let r1 be call expect_word with "of" and rest.
        Check r1.
          When RestErr with em.
            Give back choice TypeRes TypeErr with em.
          When RestOk with tail1.
            Let inner_r be call parse_type with tail1.
            Check inner_r.
              When TypeErr with em2.
                Give back choice TypeRes TypeErr with em2.
              When TypeOk with inner_ty and tail2.
                Give back choice TypeRes TypeOk with (choice FType TyList with inner_ty) and tail2.
            Done.
        Done.
      Done.
      Give back choice TypeRes TypeOk with (choice FType TyRecord with w) and rest.
  Done.
Done.

To unary_tag_of with w as Text returning Text.
  If w equals "not".
    Give back "NOT".
  Done.
  If w equals "fold".
    Give back "FLD".
  Done.
  If w equals "lower_preimage".
    Give back "LPR".
  Done.
  If w equals "upper_preimage".
    Give back "UPR".
  Done.
  If w equals "mirror".
    Give back "MIR".
  Done.
  If w equals "is_proper".
    Give back "PRP".
  Done.
  If w equals "part_num".
    Give back "PNM".
  Done.
  If w equals "part_den".
    Give back "PDN".
  Done.
  If w equals "part_to_ratio".
    Give back "PTR".
  Done.
  If w equals "ratio_num".
    Give back "RNM".
  Done.
  If w equals "ratio_den".
    Give back "RDN".
  Done.
  If w equals "reciprocal".
    Give back "RCP".
  Done.
  If w equals "forward".
    Give back "FWD".
  Done.
  If w equals "counter".
    Give back "CTR".
  Done.
  If w equals "negate".
    Give back "NEG".
  Done.
  If w equals "is_empty_one".
    Give back "IEO".
  Done.
  If w equals "show".
    Give back "SHW".
  Done.
  If w equals "text_empty".
    Give back "TEM".
  Done.
  If w equals "list_empty".
    Give back "LEM".
  Done.
  If w equals "char_from_code".
    Give back "CFC".
  Done.
  If w equals "list_head".
    Give back "LHD".
  Done.
  If w equals "list_tail".
    Give back "LTL".
  Done.
  If w equals "list_reverse".
    Give back "LRV".
  Done.
  If w equals "text_join".
    Give back "TJN".
  Done.
  Give back "".
Done.

To unary_needs_of with w as Text returning Bool.
  If (w equals "not") or_else (w equals "forward") or_else (w equals "counter") or_else (w equals "show") or_else (w equals "char_from_code").
    Give back false.
  Done.
  Give back true.
Done.

To mul_tag_of with w as Text returning Text.
  If w equals "times".
    Give back "MUL".
  Done.
  If w equals "divided_by".
    Give back "DIV".
  Done.
  If w equals "quotient_by".
    Give back "QUO".
  Done.
  If w equals "held_remainder_by".
    Give back "HRM".
  Done.
  Give back "".
Done.

To add_tag_of with w as Text returning Text.
  If w equals "plus".
    Give back "ADD".
  Done.
  If w equals "minus".
    Give back "SUB".
  Done.
  If w equals "joined_with".
    Give back "JON".
  Done.
  Give back "".
Done.

To cmp_tag_of with w as Text returning Text.
  If w equals "equals".
    Give back "EQ".
  Done.
  If w equals "differs_from".
    Give back "NEQ".
  Done.
  If w equals "is_below".
    Give back "LT".
  Done.
  If w equals "is_above".
    Give back "GT".
  Done.
  If w equals "is_at_most".
    Give back "LE".
  Done.
  If w equals "is_at_least".
    Give back "GE".
  Done.
  If w equals "is_multiple_of".
    Give back "IMU".
  Done.
  Give back "".
Done.

To peek_word with toks as List of Tok returning Text.
  If list_empty of toks.
    Give back "".
  Done.
  Let hd be list_head of toks.
  Check hd.
    When TWord with s.
      Give back s.
    When TCount with v.
      Give back "".
    When TText with s.
      Give back "".
    When TDot.
      Give back "".
    When TComma.
      Give back "".
    When TLParen.
      Give back "".
    When TRParen.
      Give back "".
    When TAposS.
      Give back "".
  Done.
Done.

To parse_expr with toks as List of Tok returning ExprRes.
  Give back call parse_or with toks.
Done.

To parse_or with toks as List of Tok returning ExprRes.
  Let r0 be call parse_and with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with lhs_init and rest_init.
      Let lhs be lhs_init.
      Let cur be rest_init.
      Let keep be true.
      While keep.
        Let w be call peek_word with cur.
        If w equals "or_else".
          Let r1 be call parse_and with (list_tail of cur).
          Check r1.
            When ExprErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When ExprOk with rhs and tail2.
              Set lhs to choice Expr EBin with "OR" and lhs and rhs.
              Set cur to tail2.
          Done.
        Otherwise.
          Set keep to false.
        Done.
      Done.
      Give back choice ExprRes ExprOk with lhs and cur.
  Done.
Done.

To parse_and with toks as List of Tok returning ExprRes.
  Let r0 be call parse_cmp with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with lhs_init and rest_init.
      Let lhs be lhs_init.
      Let cur be rest_init.
      Let keep be true.
      While keep.
        Let w be call peek_word with cur.
        If w equals "and_also".
          Let r1 be call parse_cmp with (list_tail of cur).
          Check r1.
            When ExprErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When ExprOk with rhs and tail2.
              Set lhs to choice Expr EBin with "AND" and lhs and rhs.
              Set cur to tail2.
          Done.
        Otherwise.
          Set keep to false.
        Done.
      Done.
      Give back choice ExprRes ExprOk with lhs and cur.
  Done.
Done.

To parse_cmp with toks as List of Tok returning ExprRes.
  Let r0 be call parse_add with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with lhs and rest.
      Let w be call peek_word with rest.
      Let tag be call cmp_tag_of with w.
      If text_empty of tag.
        Give back choice ExprRes ExprOk with lhs and rest.
      Done.
      Let r1 be call parse_add with (list_tail of rest).
      Check r1.
        When ExprErr with em2.
          Give back choice ExprRes ExprErr with em2.
        When ExprOk with rhs and tail2.
          Give back choice ExprRes ExprOk with (choice Expr EBin with tag and lhs and rhs) and tail2.
      Done.
  Done.
Done.

To parse_add with toks as List of Tok returning ExprRes.
  Let r0 be call parse_mul with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with lhs_init and rest_init.
      Let lhs be lhs_init.
      Let cur be rest_init.
      Let keep be true.
      While keep.
        Let w be call peek_word with cur.
        Let tag be call add_tag_of with w.
        If not (text_empty of tag).
          Let r1 be call parse_mul with (list_tail of cur).
          Check r1.
            When ExprErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When ExprOk with rhs and tail2.
              Set lhs to choice Expr EBin with tag and lhs and rhs.
              Set cur to tail2.
          Done.
        Otherwise.
          Set keep to false.
        Done.
      Done.
      Give back choice ExprRes ExprOk with lhs and cur.
  Done.
Done.

To parse_mul with toks as List of Tok returning ExprRes.
  Let r0 be call parse_unary with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with lhs_init and rest_init.
      Let lhs be lhs_init.
      Let cur be rest_init.
      Let keep be true.
      While keep.
        Let w be call peek_word with cur.
        Let tag be call mul_tag_of with w.
        If not (text_empty of tag).
          Let r1 be call parse_unary with (list_tail of cur).
          Check r1.
            When ExprErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When ExprOk with rhs and tail2.
              Set lhs to choice Expr EBin with tag and lhs and rhs.
              Set cur to tail2.
          Done.
        Otherwise.
          Set keep to false.
        Done.
      Done.
      Give back choice ExprRes ExprOk with lhs and cur.
  Done.
Done.

To parse_unary with toks as List of Tok returning ExprRes.
  If list_empty of toks.
    Give back choice ExprRes ExprErr with "unexpected end of input in expression".
  Done.
  Let w be call peek_word with toks.
  If not (text_empty of w).
    Let tag be call unary_tag_of with w.
    If not (text_empty of tag).
      Let after_op be list_tail of toks.
      If call unary_needs_of with w.
        Let rof be call expect_word with "of" and after_op.
        Check rof.
          When RestErr with em.
            Give back choice ExprRes ExprErr with em.
          When RestOk with after_of.
            Let rarg be call parse_unary with after_of.
            Check rarg.
              When ExprErr with em2.
                Give back choice ExprRes ExprErr with em2.
              When ExprOk with arg_e and tail2.
                Give back choice ExprRes ExprOk with (choice Expr EUn with tag and arg_e) and tail2.
            Done.
        Done.
      Otherwise.
        Let rarg2 be call parse_unary with after_op.
        Check rarg2.
          When ExprErr with em3.
            Give back choice ExprRes ExprErr with em3.
          When ExprOk with arg_e2 and tail3.
            Give back choice ExprRes ExprOk with (choice Expr EUn with tag and arg_e2) and tail3.
        Done.
      Done.
    Done.
  Done.
  Give back call parse_postfix with toks.
Done.

To parse_postfix with toks as List of Tok returning ExprRes.
  Let r0 be call parse_atom with toks.
  Check r0.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with base_init and rest_init.
      Let base be base_init.
      Let cur be rest_init.
      Let keep be true.
      While keep and_also (not (list_empty of cur)).
        Let hd be list_head of cur.
        Check hd.
          When TAposS.
            Let fid be call expect_ident with (list_tail of cur).
            Check fid.
              When IdentErr with em2.
                Give back choice ExprRes ExprErr with em2.
              When IdentOk with fname and tail2.
                Set base to choice Expr EField with base and fname.
                Set cur to tail2.
            Done.
          When TWord with s.
            Set keep to false.
          When TCount with v.
            Set keep to false.
          When TText with s.
            Set keep to false.
          When TDot.
            Set keep to false.
          When TComma.
            Set keep to false.
          When TLParen.
            Set keep to false.
          When TRParen.
            Set keep to false.
        Done.
      Done.
      Give back choice ExprRes ExprOk with base and cur.
  Done.
Done.

To parse_and_expr_list with toks as List of Tok returning ExprListRes.
  Let acc be empty list of Expr.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let re be call parse_unary with cur.
    Check re.
      When ExprErr with em.
        Give back choice ExprListRes ExprListErr with em.
      When ExprOk with ev and rest.
        Set acc to list_prepend acc with ev.
        Let nw be call peek_word with rest.
        If nw equals "and".
          Set cur to list_tail of rest.
        Otherwise.
          Set cur to rest.
          Set keep to false.
        Done.
    Done.
  Done.
  Give back choice ExprListRes ExprListOk with (list_reverse of acc) and cur.
Done.

To parse_record_args with toks as List of Tok returning FieldExprListRes.
  Let acc be empty list of FieldExpr.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let fnr be call expect_ident with cur.
    Check fnr.
      When IdentErr with em.
        Give back choice FieldExprListRes FieldExprListErr with em.
      When IdentOk with fname and r1.
        Let er be call parse_unary with r1.
        Check er.
          When ExprErr with em2.
            Give back choice FieldExprListRes FieldExprListErr with em2.
          When ExprOk with ev and r2.
            Let fe be a new FieldExpr with name fname, val ev.
            Set acc to list_prepend acc with fe.
            If list_empty of r2.
              Set cur to r2.
              Set keep to false.
            Otherwise.
              Let nxt be list_head of r2.
              Check nxt.
                When TComma.
                  Let r3 be list_tail of r2.
                  If list_empty of r3.
                    Give back choice FieldExprListRes FieldExprListErr with "unexpected end after ',' in record constructor".
                  Done.
                  Let nxt2 be list_head of r3.
                  Check nxt2.
                    When TWord with w2.
                      If w2 equals "and".
                        Set cur to list_tail of r3.
                      Otherwise.
                        Set cur to r3.
                      Done.
                    When TCount with v2.
                      Set cur to r3.
                    When TText with s2.
                      Set cur to r3.
                    When TDot.
                      Give back choice FieldExprListRes FieldExprListErr with "unexpected '.' after ','".
                    When TComma.
                      Give back choice FieldExprListRes FieldExprListErr with "unexpected ',' after ','".
                    When TLParen.
                      Give back choice FieldExprListRes FieldExprListErr with "unexpected '(' after ','".
                    When TRParen.
                      Give back choice FieldExprListRes FieldExprListErr with "unexpected ')' after ','".
                    When TAposS.
                      Give back choice FieldExprListRes FieldExprListErr with "unexpected possessive after ','".
                  Done.
                When TWord with s.
                  If s equals "and".
                    Set cur to list_tail of r2.
                  Otherwise.
                    Set cur to r2.
                    Set keep to false.
                  Done.
                When TCount with v.
                  Set cur to r2.
                  Set keep to false.
                When TText with s.
                  Set cur to r2.
                  Set keep to false.
                When TDot.
                  Set cur to r2.
                  Set keep to false.
                When TLParen.
                  Set cur to r2.
                  Set keep to false.
                When TRParen.
                  Set cur to r2.
                  Set keep to false.
                When TAposS.
                  Set cur to r2.
                  Set keep to false.
              Done.
            Done.
        Done.
    Done.
  Done.
  Give back choice FieldExprListRes FieldExprListOk with (list_reverse of acc) and cur.
Done.

To parse_atom with toks as List of Tok returning ExprRes.
  If list_empty of toks.
    Give back choice ExprRes ExprErr with "unexpected end of input in atom".
  Done.
  Let hd be list_head of toks.
  Let rest be list_tail of toks.
  Check hd.
    When TCount with c.
      Give back choice ExprRes ExprOk with (choice Expr ECount with c) and rest.
    When TText with txt.
      Give back choice ExprRes ExprOk with (choice Expr EText with txt) and rest.
    When TLParen.
      Let inner_r be call parse_expr with rest.
      Check inner_r.
        When ExprErr with em.
          Give back choice ExprRes ExprErr with em.
        When ExprOk with ev and r1.
          Let rp be call expect_rparen with r1.
          Check rp.
            When RestErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When RestOk with r2.
              Give back choice ExprRes ExprOk with ev and r2.
          Done.
      Done.
    When TWord with s.
      Give back call parse_word_atom with s and rest.
    When TDot.
      Give back choice ExprRes ExprErr with "unexpected '.' in atom".
    When TComma.
      Give back choice ExprRes ExprErr with "unexpected ',' in atom".
    When TRParen.
      Give back choice ExprRes ExprErr with "unexpected ')' in atom".
    When TAposS.
      Give back choice ExprRes ExprErr with "unexpected possessive in atom".
  Done.
Done.

To parse_word_atom with w as Text and rest as List of Tok returning ExprRes.
  If w equals "true".
    Give back choice ExprRes ExprOk with (choice Expr EBool with true) and rest.
  Done.
  If w equals "false".
    Give back choice ExprRes ExprOk with (choice Expr EBool with false) and rest.
  Done.
  If w equals "empty_one".
    Give back choice ExprRes ExprOk with (choice Expr EEmptyOne) and rest.
  Done.
  If w equals "read_line".
    Give back choice ExprRes ExprOk with (choice Expr EReadLine) and rest.
  Done.
  If w equals "read_source".
    Give back choice ExprRes ExprOk with (choice Expr EReadSource) and rest.
  Done.
  If w equals "part".
    Let c1r be call expect_count with rest.
    Check c1r.
      When CountErr with em.
        Give back choice ExprRes ExprErr with em.
      When CountOk with c1 and r1.
        Let ov be call expect_word with "over" and r1.
        Check ov.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let c2r be call expect_count with r2.
            Check c2r.
              When CountErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When CountOk with c2 and r3.
                If c1 is_above c2.
                  Give back choice ExprRes ExprErr with "an SFT part cannot exceed the One".
                Done.
                Let pval be make_part c1 over c2.
                Give back choice ExprRes ExprOk with (choice Expr EPart with pval) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "ratio".
    Let c1r be call expect_count with rest.
    Check c1r.
      When CountErr with em.
        Give back choice ExprRes ExprErr with em.
      When CountOk with c1 and r1.
        Let ov be call expect_word with "over" and r1.
        Check ov.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let c2r be call expect_count with r2.
            Check c2r.
              When CountErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When CountOk with c2 and r3.
                Let rval be make_ratio c1 over c2.
                Give back choice ExprRes ExprOk with (choice Expr ERatio with rval) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "empty".
    Let rl be call expect_word with "list" and rest.
    Check rl.
      When RestErr with em.
        Give back choice ExprRes ExprErr with em.
      When RestOk with r1.
        Let rof be call expect_word with "of" and r1.
        Check rof.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let tr be call parse_type with r2.
            Check tr.
              When TypeErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When TypeOk with ety and r3.
                Give back choice ExprRes ExprOk with (choice Expr EEmptyList with ety) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "a".
    Let rn be call expect_word with "new" and rest.
    Check rn.
      When RestErr with em.
        Give back choice ExprRes ExprErr with em.
      When RestOk with r1.
        Let idr be call expect_ident with r1.
        Check idr.
          When IdentErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When IdentOk with rname and r2.
            Let rw be call expect_word with "with" and r2.
            Check rw.
              When RestErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When RestOk with r3.
                Let far be call parse_record_args with r3.
                Check far.
                  When FieldExprListErr with em4.
                    Give back choice ExprRes ExprErr with em4.
                  When FieldExprListOk with fargs and r4.
                    Give back choice ExprRes ExprOk with (choice Expr ERecord with rname and fargs) and r4.
                Done.
            Done.
        Done.
    Done.
  Done.
  If w equals "choice".
    Let cr be call expect_ident with rest.
    Check cr.
      When IdentErr with em.
        Give back choice ExprRes ExprErr with em.
      When IdentOk with cname and r1.
        Let vr be call expect_ident with r1.
        Check vr.
          When IdentErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When IdentOk with vname and r2.
            Let nw be call peek_word with r2.
            If nw equals "with".
              Let alr be call parse_and_expr_list with (list_tail of r2).
              Check alr.
                When ExprListErr with em3.
                  Give back choice ExprRes ExprErr with em3.
                When ExprListOk with args and r3.
                  Give back choice ExprRes ExprOk with (choice Expr EChoice with cname and vname and args) and r3.
              Done.
            Done.
            Give back choice ExprRes ExprOk with (choice Expr EChoice with cname and vname and (empty list of Expr)) and r2.
        Done.
    Done.
  Done.
  If w equals "call".
    Let fnr be call expect_ident with rest.
    Check fnr.
      When IdentErr with em.
        Give back choice ExprRes ExprErr with em.
      When IdentOk with fname and r1.
        Let nw be call peek_word with r1.
        If nw equals "with".
          Let alr be call parse_and_expr_list with (list_tail of r1).
          Check alr.
            When ExprListErr with em2.
              Give back choice ExprRes ExprErr with em2.
            When ExprListOk with args and r2.
              Give back choice ExprRes ExprOk with (choice Expr ECall with fname and args) and r2.
          Done.
        Done.
        Give back choice ExprRes ExprOk with (choice Expr ECall with fname and (empty list of Expr)) and r1.
    Done.
  Done.
  If w equals "field".
    Let fnr be call expect_ident with rest.
    Check fnr.
      When IdentErr with em.
        Give back choice ExprRes ExprErr with em.
      When IdentOk with fname and r1.
        Let rof be call expect_word with "of" and r1.
        Check rof.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let tr be call parse_unary with r2.
            Check tr.
              When ExprErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When ExprOk with target and r3.
                Give back choice ExprRes ExprOk with (choice Expr EField with target and fname) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "take".
    Let sr be call parse_unary with rest.
    Check sr.
      When ExprErr with em.
        Give back choice ExprRes ExprErr with em.
      When ExprOk with small_e and r1.
        Let rf be call expect_word with "from" and r1.
        Check rf.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let lr be call parse_unary with r2.
            Check lr.
              When ExprErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When ExprOk with large_e and r3.
                Give back choice ExprRes ExprOk with (choice Expr EBin with "TAK" and large_e and small_e) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "make_part".
    Give back call parse_prefix_bin with "MKP" and "over" and rest.
  Done.
  If w equals "make_ratio".
    Give back call parse_prefix_bin with "MKR" and "over" and rest.
  Done.
  If w equals "text_has".
    Give back call parse_prefix_bin with "THS" and "at" and rest.
  Done.
  If w equals "char_code".
    Let rof be call expect_word with "of" and rest.
    Check rof.
      When RestErr with em.
        Give back choice ExprRes ExprErr with em.
      When RestOk with r1.
        Give back call parse_prefix_bin with "CHC" and "at" and r1.
    Done.
  Done.
  If w equals "text_slice".
    Let rof be call expect_word with "of" and rest.
    Check rof.
      When RestErr with em.
        Give back choice ExprRes ExprErr with em.
      When RestOk with r0.
        Let e1r be call parse_unary with r0.
        Check e1r.
          When ExprErr with em1.
            Give back choice ExprRes ExprErr with em1.
          When ExprOk with e1 and r1.
            Let rfr be call expect_word with "from" and r1.
            Check rfr.
              When RestErr with em2.
                Give back choice ExprRes ExprErr with em2.
              When RestOk with r2.
                Let e2r be call parse_unary with r2.
                Check e2r.
                  When ExprErr with em3.
                    Give back choice ExprRes ExprErr with em3.
                  When ExprOk with e2 and r3.
                    Let rfor be call expect_word with "for" and r3.
                    Check rfor.
                      When RestErr with em4.
                        Give back choice ExprRes ExprErr with em4.
                      When RestOk with r4.
                        Let e3r be call parse_unary with r4.
                        Check e3r.
                          When ExprErr with em5.
                            Give back choice ExprRes ExprErr with em5.
                          When ExprOk with e3 and r5.
                            Give back choice ExprRes ExprOk with (choice Expr ETextSlice with e1 and e2 and e3) and r5.
                        Done.
                    Done.
                Done.
            Done.
        Done.
    Done.
  Done.
  If w equals "list_has".
    Give back call parse_prefix_bin with "LHS" and "at" and rest.
  Done.
  If w equals "item".
    Let pr be call parse_unary with rest.
    Check pr.
      When ExprErr with em.
        Give back choice ExprRes ExprErr with em.
      When ExprOk with pos_e and r1.
        Let rof be call expect_word with "of" and r1.
        Check rof.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let xsr be call parse_unary with r2.
            Check xsr.
              When ExprErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When ExprOk with xs_e and r3.
                Give back choice ExprRes ExprOk with (choice Expr EBin with "LGT" and xs_e and pos_e) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "list_push".
    Give back call parse_prefix_bin with "LPS" and "with" and rest.
  Done.
  If w equals "list_prepend".
    Give back call parse_prefix_bin with "LPP" and "with" and rest.
  Done.
  If w equals "list_set".
    Let xsr be call parse_unary with rest.
    Check xsr.
      When ExprErr with em.
        Give back choice ExprRes ExprErr with em.
      When ExprOk with xs_e and r1.
        Let rat be call expect_word with "at" and r1.
        Check rat.
          When RestErr with em2.
            Give back choice ExprRes ExprErr with em2.
          When RestOk with r2.
            Let pr be call parse_unary with r2.
            Check pr.
              When ExprErr with em3.
                Give back choice ExprRes ExprErr with em3.
              When ExprOk with pos_e and r3.
                Let rto be call expect_word with "to" and r3.
                Check rto.
                  When RestErr with em4.
                    Give back choice ExprRes ExprErr with em4.
                  When RestOk with r4.
                    Let vr be call parse_unary with r4.
                    Check vr.
                      When ExprErr with em5.
                        Give back choice ExprRes ExprErr with em5.
                      When ExprOk with val_e and r5.
                        Give back choice ExprRes ExprOk with (choice Expr EListSet with xs_e and pos_e and val_e) and r5.
                    Done.
                Done.
            Done.
        Done.
    Done.
  Done.
  Give back choice ExprRes ExprOk with (choice Expr EVar with w) and rest.
Done.

To parse_prefix_bin with tag as Text and mid_kw as Text and toks as List of Tok returning ExprRes.
  Let e1r be call parse_unary with toks.
  Check e1r.
    When ExprErr with em.
      Give back choice ExprRes ExprErr with em.
    When ExprOk with e1 and r1.
      Let rmid be call expect_word with mid_kw and r1.
      Check rmid.
        When RestErr with em2.
          Give back choice ExprRes ExprErr with em2.
        When RestOk with r2.
          Let e2r be call parse_unary with r2.
          Check e2r.
            When ExprErr with em3.
              Give back choice ExprRes ExprErr with em3.
            When ExprOk with e2 and r3.
              Give back choice ExprRes ExprOk with (choice Expr EBin with tag and e1 and e2) and r3.
          Done.
      Done.
  Done.
Done.

To parse_binders with toks as List of Tok returning StrListRes.
  Let acc be empty list of Text.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let idr be call expect_ident with cur.
    Check idr.
      When IdentErr with em.
        Give back choice StrListRes StrListErr with em.
      When IdentOk with bname and r1.
        Set acc to list_prepend acc with bname.
        Let nw be call peek_word with r1.
        If nw equals "and".
          Set cur to list_tail of r1.
        Otherwise.
          Set cur to r1.
          Set keep to false.
        Done.
    Done.
  Done.
  Give back choice StrListRes StrListOk with (list_reverse of acc) and cur.
Done.

To parse_stmts with toks as List of Tok returning StmtListRes.
  Let acc be empty list of Stmt.
  Let cur be toks.
  Let keep be true.
  While keep and_also (not (list_empty of cur)).
    Let w be call peek_word with cur.
    If (w equals "Done") or_else (w equals "Otherwise") or_else (w equals "When").
      Set keep to false.
    Otherwise.
      Let sr be call parse_stmt with cur.
      Check sr.
        When StmtErr with em.
          Give back choice StmtListRes StmtListErr with em.
        When StmtOk with st and rest.
          Set acc to list_prepend acc with st.
          Set cur to rest.
      Done.
    Done.
  Done.
  Give back choice StmtListRes StmtListOk with (list_reverse of acc) and cur.
Done.

To parse_check_arms with toks as List of Tok returning ArmListRes.
  Let acc be empty list of CheckArm.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let w be call peek_word with cur.
    If w equals "When".
      Let vr be call expect_ident with (list_tail of cur).
      Check vr.
        When IdentErr with em.
          Give back choice ArmListRes ArmListErr with em.
        When IdentOk with vname and r1.
          If list_empty of r1.
            Give back choice ArmListRes ArmListErr with "unexpected end in When arm".
          Done.
          Let h1 be list_head of r1.
          Check h1.
            When TWord with w2.
              If w2 equals "with".
                Let br be call parse_binders with (list_tail of r1).
                Check br.
                  When StrListErr with em2.
                    Give back choice ArmListRes ArmListErr with em2.
                  When StrListOk with bs and r2.
                    Let rdot be call expect_dot with r2.
                    Check rdot.
                      When RestErr with em3.
                        Give back choice ArmListRes ArmListErr with em3.
                      When RestOk with r3.
                        Let body_r be call parse_stmts with r3.
                        Check body_r.
                          When StmtListErr with em4.
                            Give back choice ArmListRes ArmListErr with em4.
                          When StmtListOk with arm_body and r4.
                            Let arm be a new CheckArm with variant vname, binders bs, body arm_body.
                            Set acc to list_prepend acc with arm.
                            Set cur to r4.
                        Done.
                    Done.
                Done.
              Otherwise.
                Give back choice ArmListRes ArmListErr with "expected 'with' or '.' after When variant".
              Done.
            When TDot.
              Let body_r2 be call parse_stmts with (list_tail of r1).
              Check body_r2.
                When StmtListErr with em4.
                  Give back choice ArmListRes ArmListErr with em4.
                When StmtListOk with arm_body2 and r4.
                  Let arm2 be a new CheckArm with variant vname, binders (empty list of Text), body arm_body2.
                  Set acc to list_prepend acc with arm2.
                  Set cur to r4.
              Done.
            When TCount with v.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
            When TText with s.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
            When TComma.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
            When TLParen.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
            When TRParen.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
            When TAposS.
              Give back choice ArmListRes ArmListErr with "expected 'with' or '.' in When arm".
          Done.
      Done.
    Otherwise.
      Set keep to false.
    Done.
  Done.
  Give back choice ArmListRes ArmListOk with (list_reverse of acc) and cur.
Done.

To parse_stmt with toks as List of Tok returning StmtRes.
  If list_empty of toks.
    Give back choice StmtRes StmtErr with "unexpected end of input in statement".
  Done.
  Let w be call peek_word with toks.
  Let rest be list_tail of toks.
  If w equals "Let".
    Let idr be call expect_ident with rest.
    Check idr.
      When IdentErr with em.
        Give back choice StmtRes StmtErr with em.
      When IdentOk with vname and r1.
        Let rbe be call expect_word with "be" and r1.
        Check rbe.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Let er be call parse_expr with r2.
            Check er.
              When ExprErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When ExprOk with ev and r3.
                Let rd be call expect_dot with r3.
                Check rd.
                  When RestErr with em4.
                    Give back choice StmtRes StmtErr with em4.
                  When RestOk with r4.
                    Give back choice StmtRes StmtOk with (choice Stmt SLet with vname and ev) and r4.
                Done.
            Done.
        Done.
    Done.
  Done.
  If w equals "Set".
    Let idr be call expect_ident with rest.
    Check idr.
      When IdentErr with em.
        Give back choice StmtRes StmtErr with em.
      When IdentOk with vname and r1.
        Let rto be call expect_word with "to" and r1.
        Check rto.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Let er be call parse_expr with r2.
            Check er.
              When ExprErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When ExprOk with ev and r3.
                Let rd be call expect_dot with r3.
                Check rd.
                  When RestErr with em4.
                    Give back choice StmtRes StmtErr with em4.
                  When RestOk with r4.
                    Give back choice StmtRes StmtOk with (choice Stmt SSet with vname and ev) and r4.
                Done.
            Done.
        Done.
    Done.
  Done.
  If w equals "Say".
    Let er be call parse_expr with rest.
    Check er.
      When ExprErr with em.
        Give back choice StmtRes StmtErr with em.
      When ExprOk with ev and r1.
        Let rd be call expect_dot with r1.
        Check rd.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Give back choice StmtRes StmtOk with (choice Stmt SSay with ev) and r2.
        Done.
    Done.
  Done.
  If w equals "Give".
    Let rb be call expect_word with "back" and rest.
    Check rb.
      When RestErr with em.
        Give back choice StmtRes StmtErr with em.
      When RestOk with r1.
        Let er be call parse_expr with r1.
        Check er.
          When ExprErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When ExprOk with ev and r2.
            Let rd be call expect_dot with r2.
            Check rd.
              When RestErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When RestOk with r3.
                Give back choice StmtRes StmtOk with (choice Stmt SReturn with ev) and r3.
            Done.
        Done.
    Done.
  Done.
  If w equals "If".
    Let cr be call parse_expr with rest.
    Check cr.
      When ExprErr with em.
        Give back choice StmtRes StmtErr with em.
      When ExprOk with cond_e and r1.
        Let rd1 be call expect_dot with r1.
        Check rd1.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Let tbr be call parse_stmts with r2.
            Check tbr.
              When StmtListErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When StmtListOk with tb and r3.
                Let nw be call peek_word with r3.
                If nw equals "Otherwise".
                  Let rd2 be call expect_dot with (list_tail of r3).
                  Check rd2.
                    When RestErr with em4.
                      Give back choice StmtRes StmtErr with em4.
                    When RestOk with r4.
                      Let ebr be call parse_stmts with r4.
                      Check ebr.
                        When StmtListErr with em5.
                          Give back choice StmtRes StmtErr with em5.
                        When StmtListOk with eb and r5.
                          Let rdone be call expect_word with "Done" and r5.
                          Check rdone.
                            When RestErr with em6.
                              Give back choice StmtRes StmtErr with em6.
                            When RestOk with r6.
                              Let rd3 be call expect_dot with r6.
                              Check rd3.
                                When RestErr with em7.
                                  Give back choice StmtRes StmtErr with em7.
                                When RestOk with r7.
                                  Give back choice StmtRes StmtOk with (choice Stmt SIf with cond_e and tb and eb) and r7.
                              Done.
                          Done.
                      Done.
                  Done.
                Done.
                If nw equals "Done".
                  Let rd4 be call expect_dot with (list_tail of r3).
                  Check rd4.
                    When RestErr with em8.
                      Give back choice StmtRes StmtErr with em8.
                    When RestOk with r8.
                      Give back choice StmtRes StmtOk with (choice Stmt SIf with cond_e and tb and (empty list of Stmt)) and r8.
                  Done.
                Done.
                Give back choice StmtRes StmtErr with "expected Otherwise. or Done. to close If".
            Done.
        Done.
    Done.
  Done.
  If w equals "While".
    Let cr be call parse_expr with rest.
    Check cr.
      When ExprErr with em.
        Give back choice StmtRes StmtErr with em.
      When ExprOk with cond_e and r1.
        Let rd1 be call expect_dot with r1.
        Check rd1.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Let br be call parse_stmts with r2.
            Check br.
              When StmtListErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When StmtListOk with body_s and r3.
                Let rdone be call expect_word with "Done" and r3.
                Check rdone.
                  When RestErr with em4.
                    Give back choice StmtRes StmtErr with em4.
                  When RestOk with r4.
                    Let rd2 be call expect_dot with r4.
                    Check rd2.
                      When RestErr with em5.
                        Give back choice StmtRes StmtErr with em5.
                      When RestOk with r5.
                        Give back choice StmtRes StmtOk with (choice Stmt SWhile with cond_e and body_s) and r5.
                    Done.
                Done.
            Done.
        Done.
    Done.
  Done.
  If w equals "Check".
    Let sr be call parse_expr with rest.
    Check sr.
      When ExprErr with em.
        Give back choice StmtRes StmtErr with em.
      When ExprOk with scrut_e and r1.
        Let rd1 be call expect_dot with r1.
        Check rd1.
          When RestErr with em2.
            Give back choice StmtRes StmtErr with em2.
          When RestOk with r2.
            Let ar be call parse_check_arms with r2.
            Check ar.
              When ArmListErr with em3.
                Give back choice StmtRes StmtErr with em3.
              When ArmListOk with arms and r3.
                Let rdone be call expect_word with "Done" and r3.
                Check rdone.
                  When RestErr with em4.
                    Give back choice StmtRes StmtErr with em4.
                  When RestOk with r4.
                    Let rd2 be call expect_dot with r4.
                    Check rd2.
                      When RestErr with em5.
                        Give back choice StmtRes StmtErr with em5.
                      When RestOk with r5.
                        Give back choice StmtRes StmtOk with (choice Stmt SCheck with scrut_e and arms) and r5.
                    Done.
                Done.
            Done.
        Done.
    Done.
  Done.
  Give back choice StmtRes StmtErr with ("unexpected token at start of statement: " joined_with w).
Done.

To parse_field_decls with toks as List of Tok returning FieldDeclListRes.
  Let acc be empty list of FieldDecl.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let idr be call expect_ident with cur.
    Check idr.
      When IdentErr with em.
        Give back choice FieldDeclListRes FieldDeclListErr with em.
      When IdentOk with fname and r1.
        Let ras be call expect_word with "as" and r1.
        Check ras.
          When RestErr with em2.
            Give back choice FieldDeclListRes FieldDeclListErr with em2.
          When RestOk with r2.
            Let tr be call parse_type with r2.
            Check tr.
              When TypeErr with em3.
                Give back choice FieldDeclListRes FieldDeclListErr with em3.
              When TypeOk with fty and r3.
                Let fd be a new FieldDecl with name fname, ty fty.
                Set acc to list_prepend acc with fd.
                If list_empty of r3.
                  Set cur to r3.
                  Set keep to false.
                Otherwise.
                  Let nxt be list_head of r3.
                  Check nxt.
                    When TComma.
                      Let r4 be list_tail of r3.
                      If list_empty of r4.
                        Give back choice FieldDeclListRes FieldDeclListErr with "unexpected end after ',' in field list".
                      Done.
                      Let nxt2 be list_head of r4.
                      Check nxt2.
                        When TWord with w2.
                          If w2 equals "or".
                            Set cur to r3.
                            Set keep to false.
                          Otherwise.
                            If w2 equals "and".
                              Set cur to list_tail of r4.
                            Otherwise.
                              Set cur to r4.
                            Done.
                          Done.
                        When TCount with v2.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TText with s2.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TDot.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TComma.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TLParen.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TRParen.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                        When TAposS.
                          Give back choice FieldDeclListRes FieldDeclListErr with "expected field name after ','".
                      Done.
                    When TWord with s.
                      If s equals "and".
                        Set cur to list_tail of r3.
                      Otherwise.
                        Set cur to r3.
                        Set keep to false.
                      Done.
                    When TCount with v.
                      Set cur to r3.
                      Set keep to false.
                    When TText with s.
                      Set cur to r3.
                      Set keep to false.
                    When TDot.
                      Set cur to r3.
                      Set keep to false.
                    When TLParen.
                      Set cur to r3.
                      Set keep to false.
                    When TRParen.
                      Set cur to r3.
                      Set keep to false.
                    When TAposS.
                      Set cur to r3.
                      Set keep to false.
                  Done.
                Done.
            Done.
        Done.
    Done.
  Done.
  Give back choice FieldDeclListRes FieldDeclListOk with (list_reverse of acc) and cur.
Done.

To parse_variants with toks as List of Tok returning VariantListRes.
  Let acc be empty list of VariantDef.
  Let cur be toks.
  Let keep be true.
  While keep.
    Let vr be call expect_ident with cur.
    Check vr.
      When IdentErr with em.
        Give back choice VariantListRes VariantListErr with em.
      When IdentOk with vname and r1.
        Let payload be empty list of FieldDecl.
        Let after_v be r1.
        Let nw be call peek_word with r1.
        If nw equals "with".
          Let plr be call parse_field_decls with (list_tail of r1).
          Check plr.
            When FieldDeclListErr with em2.
              Give back choice VariantListRes VariantListErr with em2.
            When FieldDeclListOk with pds and r2.
              Set payload to pds.
              Set after_v to r2.
          Done.
        Done.
        Let vdef be a new VariantDef with name vname, payload payload.
        Set acc to list_prepend acc with vdef.
        If list_empty of after_v.
          Set cur to after_v.
          Set keep to false.
        Otherwise.
          Let nxt be list_head of after_v.
          Check nxt.
            When TComma.
              Let r3 be list_tail of after_v.
              If list_empty of r3.
                Give back choice VariantListRes VariantListErr with "unexpected end after ',' in choice".
              Done.
              Let nxt2 be list_head of r3.
              Check nxt2.
                When TWord with w2.
                  If w2 equals "or".
                    Set cur to list_tail of r3.
                  Otherwise.
                    Set cur to r3.
                  Done.
                When TCount with v2.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TText with s2.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TDot.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TComma.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TLParen.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TRParen.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
                When TAposS.
                  Give back choice VariantListRes VariantListErr with "expected variant after ','".
              Done.
            When TWord with s.
              If s equals "or".
                Set cur to list_tail of after_v.
              Otherwise.
                Set cur to after_v.
                Set keep to false.
              Done.
            When TCount with v.
              Set cur to after_v.
              Set keep to false.
            When TText with s.
              Set cur to after_v.
              Set keep to false.
            When TDot.
              Set cur to after_v.
              Set keep to false.
            When TLParen.
              Set cur to after_v.
              Set keep to false.
            When TRParen.
              Set cur to after_v.
              Set keep to false.
            When TAposS.
              Set cur to after_v.
              Set keep to false.
          Done.
        Done.
    Done.
  Done.
  Give back choice VariantListRes VariantListOk with (list_reverse of acc) and cur.
Done.

To parse_program with toks as List of Tok returning ProgRes.
  Let recs be empty list of RecordDef.
  Let chs be empty list of ChoiceDef.
  Let fns be empty list of FnDef.
  Let cur be toks.

  While not (list_empty of cur).
    Let w be call peek_word with cur.
    If (w equals "A") or_else (w equals "An").
      Let nr be call expect_ident with (list_tail of cur).
      Check nr.
        When IdentErr with em.
          Give back choice ProgRes ProgErr with em.
        When IdentOk with tname and r1.
          Let kw be call peek_word with r1.
          If kw equals "has".
            Let fdr be call parse_field_decls with (list_tail of r1).
            Check fdr.
              When FieldDeclListErr with em2.
                Give back choice ProgRes ProgErr with em2.
              When FieldDeclListOk with fds and r2.
                Let rd be call expect_dot with r2.
                Check rd.
                  When RestErr with em3.
                    Give back choice ProgRes ProgErr with em3.
                  When RestOk with r3.
                    Let rdef be a new RecordDef with name tname, fields fds.
                    Set recs to list_prepend recs with rdef.
                    Set cur to r3.
                Done.
            Done.
          Otherwise.
            If kw equals "can".
              Let rbe be call expect_word with "be" and (list_tail of r1).
              Check rbe.
                When RestErr with em4.
                  Give back choice ProgRes ProgErr with em4.
                When RestOk with r2.
                  Let vsr be call parse_variants with r2.
                  Check vsr.
                    When VariantListErr with em5.
                      Give back choice ProgRes ProgErr with em5.
                    When VariantListOk with vs and r3.
                      Let rd be call expect_dot with r3.
                      Check rd.
                        When RestErr with em6.
                          Give back choice ProgRes ProgErr with em6.
                        When RestOk with r4.
                          Let cdef be a new ChoiceDef with name tname, variants vs.
                          Set chs to list_prepend chs with cdef.
                          Set cur to r4.
                      Done.
                  Done.
              Done.
            Otherwise.
              Give back choice ProgRes ProgErr with ("expected 'has' or 'can be' after A " joined_with tname).
            Done.
          Done.
      Done.
    Otherwise.
      If w equals "To".
        Let fnr be call expect_ident with (list_tail of cur).
        Check fnr.
          When IdentErr with em.
            Give back choice ProgRes ProgErr with em.
          When IdentOk with fname and r1.
            Let params be empty list of FieldDecl.
            Let after_p be r1.
            Let nw be call peek_word with r1.
            If nw equals "with".
              Let pr be call parse_field_decls with (list_tail of r1).
              Check pr.
                When FieldDeclListErr with em2.
                  Give back choice ProgRes ProgErr with em2.
                When FieldDeclListOk with pds and r2.
                  Set params to pds.
                  Set after_p to r2.
              Done.
            Done.
            Let rret be call expect_word with "returning" and after_p.
            Check rret.
              When RestErr with em3.
                Give back choice ProgRes ProgErr with em3.
              When RestOk with r3.
                Let rtr be call parse_type with r3.
                Check rtr.
                  When TypeErr with em4.
                    Give back choice ProgRes ProgErr with em4.
                  When TypeOk with rty and r4.
                    Let rd1 be call expect_dot with r4.
                    Check rd1.
                      When RestErr with em5.
                        Give back choice ProgRes ProgErr with em5.
                      When RestOk with r5.
                        Let br be call parse_stmts with r5.
                        Check br.
                          When StmtListErr with em6.
                            Give back choice ProgRes ProgErr with em6.
                          When StmtListOk with body_s and r6.
                            Let rdone be call expect_word with "Done" and r6.
                            Check rdone.
                              When RestErr with em7.
                                Give back choice ProgRes ProgErr with em7.
                              When RestOk with r7.
                                Let rd2 be call expect_dot with r7.
                                Check rd2.
                                  When RestErr with em8.
                                    Give back choice ProgRes ProgErr with em8.
                                  When RestOk with r8.
                                    Let fdef be a new FnDef with name fname, params params, ret_ty rty, body body_s.
                                    Set fns to list_prepend fns with fdef.
                                    Set cur to r8.
                                Done.
                            Done.
                        Done.
                    Done.
                Done.
            Done.
        Done.
      Otherwise.
        Give back choice ProgRes ProgErr with ("expected top-level A or To, got " joined_with w).
      Done.
    Done.
  Done.

  Let out_prog be a new Prog with records (list_reverse of recs), choices (list_reverse of chs), functions (list_reverse of fns).
  Give back choice ProgRes ProgOk with out_prog.
Done.

# ------------------------------------------------------------------------------
# Section 4: SFT Type, Scope, Return-Path & Exhaustiveness Checker
# ------------------------------------------------------------------------------

To str_in_list with target as Text and xs as List of Text returning Bool.
  Let cur be xs.
  While not (list_empty of cur).
    If (list_head of cur) equals target.
      Give back true.
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back false.
Done.

To check_unique_strs with kind as Text and xs as List of Text returning UnitRes.
  Let seen be empty list of Text.
  Let cur be xs.
  While not (list_empty of cur).
    Let hd be list_head of cur.
    If call str_in_list with hd and seen.
      Give back choice UnitRes UnitErr with ("duplicate " joined_with (kind joined_with (" name: " joined_with hd))).
    Done.
    Set seen to list_prepend seen with hd.
    Set cur to list_tail of cur.
  Done.
  Give back choice UnitRes UnitOk.
Done.

To check_disjoint_strs with xs as List of Text and ys as List of Text returning UnitRes.
  Let cur be xs.
  While not (list_empty of cur).
    Let hd be list_head of cur.
    If call str_in_list with hd and ys.
      Give back choice UnitRes UnitErr with ("type name declared as both Record and Choice: " joined_with hd).
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice UnitRes UnitOk.
Done.

To lookup_record with recs as List of RecordDef and rname as Text returning OptRecord.
  Let cur be recs.
  While not (list_empty of cur).
    Let r be list_head of cur.
    If (r's name) equals rname.
      Give back choice OptRecord SomeRecord with r.
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptRecord NoRecord.
Done.

To lookup_choice with chs as List of ChoiceDef and cname as Text returning OptChoice.
  Let cur be chs.
  While not (list_empty of cur).
    Let c be list_head of cur.
    If (c's name) equals cname.
      Give back choice OptChoice SomeChoice with c.
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptChoice NoChoice.
Done.

To lookup_variant with vars as List of VariantDef and vname as Text returning OptVariant.
  Let cur be vars.
  While not (list_empty of cur).
    Let v be list_head of cur.
    If (v's name) equals vname.
      Give back choice OptVariant SomeVariant with v.
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptVariant NoVariant.
Done.

To lookup_fn with fns as List of FnDef and fname as Text returning OptFn.
  Let cur be fns.
  While not (list_empty of cur).
    Let f be list_head of cur.
    If (f's name) equals fname.
      Give back choice OptFn SomeFn with f.
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptFn NoFn.
Done.

To lookup_field_decl with fds as List of FieldDecl and fname as Text returning OptType.
  Let cur be fds.
  While not (list_empty of cur).
    Let fd be list_head of cur.
    If (fd's name) equals fname.
      Give back choice OptType SomeType with (fd's ty).
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptType NoType.
Done.

To lookup_env with env as List of EnvEntry and vname as Text returning OptType.
  Let cur be env.
  While not (list_empty of cur).
    Let ent be list_head of cur.
    If (ent's name) equals vname.
      Give back choice OptType SomeType with (ent's ty).
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice OptType NoType.
Done.

To ftype_eq with t1 as FType and t2 as FType returning Bool.
  Give back t1 equals t2.
Done.

To resolve_type with recs as List of RecordDef and chs as List of ChoiceDef and t as FType returning TyRes.
  Check t.
    When TyCount.
      Give back choice TyRes TyOk with (choice FType TyCount).
    When TyPart.
      Give back choice TyRes TyOk with (choice FType TyPart).
    When TyRatio.
      Give back choice TyRes TyOk with (choice FType TyRatio).
    When TyScalar.
      Give back choice TyRes TyOk with (choice FType TyScalar).
    When TyBool.
      Give back choice TyRes TyOk with (choice FType TyBool).
    When TyText.
      Give back choice TyRes TyOk with (choice FType TyText).
    When TyList with inner.
      Let ri be call resolve_type with recs and chs and inner.
      Check ri.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with inner2.
          Give back choice TyRes TyOk with (choice FType TyList with inner2).
      Done.
    When TyRecord with rname.
      Let lr be call lookup_record with recs and rname.
      Check lr.
        When SomeRecord with r.
          Give back choice TyRes TyOk with (choice FType TyRecord with rname).
        When NoRecord.
          Let lc be call lookup_choice with chs and rname.
          Check lc.
            When SomeChoice with c.
              Give back choice TyRes TyOk with (choice FType TyChoice with rname).
            When NoChoice.
              Give back choice TyRes TyErr with ("unknown type name: " joined_with rname).
          Done.
      Done.
    When TyChoice with cname.
      Let lc2 be call lookup_choice with chs and cname.
      Check lc2.
        When SomeChoice with c.
          Give back choice TyRes TyOk with (choice FType TyChoice with cname).
        When NoChoice.
          Give back choice TyRes TyErr with ("unknown choice type: " joined_with cname).
      Done.
  Done.
Done.

To resolve_field_decls with recs as List of RecordDef and chs as List of ChoiceDef and fds as List of FieldDecl returning FieldDeclsRes.
  Let acc be empty list of FieldDecl.
  Let cur be fds.
  While not (list_empty of cur).
    Let fd be list_head of cur.
    Let rt be call resolve_type with recs and chs and (fd's ty).
    Check rt.
      When TyErr with em.
        Give back choice FieldDeclsRes FieldDeclsErr with em.
      When TyOk with ty2.
        Let fd2 be a new FieldDecl with name (fd's name), ty ty2.
        Set acc to list_prepend acc with fd2.
        Set cur to list_tail of cur.
    Done.
  Done.
  Give back choice FieldDeclsRes FieldDeclsOk with (list_reverse of acc).
Done.

To decl_names with fds as List of FieldDecl returning List of Text.
  Let acc be empty list of Text.
  Let cur be fds.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s name).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To resolve_records with recs as List of RecordDef and chs as List of ChoiceDef returning RecsRes.
  Let acc be empty list of RecordDef.
  Let cur be recs.
  While not (list_empty of cur).
    Let r be list_head of cur.
    Let uq be call check_unique_strs with "field" and (call decl_names with (r's fields)).
    Check uq.
      When UnitErr with em.
        Give back choice RecsRes RecsErr with em.
      When UnitOk.
        Let fdr be call resolve_field_decls with recs and chs and (r's fields).
        Check fdr.
          When FieldDeclsErr with em2.
            Give back choice RecsRes RecsErr with em2.
          When FieldDeclsOk with fs2.
            Let r2 be a new RecordDef with name (r's name), fields fs2.
            Set acc to list_prepend acc with r2.
            Set cur to list_tail of cur.
        Done.
    Done.
  Done.
  Give back choice RecsRes RecsOk with (list_reverse of acc).
Done.

To resolve_variants with recs as List of RecordDef and chs as List of ChoiceDef and vs as List of VariantDef returning VarsRes.
  Let acc be empty list of VariantDef.
  Let cur be vs.
  While not (list_empty of cur).
    Let v be list_head of cur.
    Let uq be call check_unique_strs with "payload field" and (call decl_names with (v's payload)).
    Check uq.
      When UnitErr with em.
        Give back choice VarsRes VarsErr with em.
      When UnitOk.
        Let plr be call resolve_field_decls with recs and chs and (v's payload).
        Check plr.
          When FieldDeclsErr with em2.
            Give back choice VarsRes VarsErr with em2.
          When FieldDeclsOk with ps2.
            Let v2 be a new VariantDef with name (v's name), payload ps2.
            Set acc to list_prepend acc with v2.
            Set cur to list_tail of cur.
        Done.
    Done.
  Done.
  Give back choice VarsRes VarsOk with (list_reverse of acc).
Done.

To variant_names with vs as List of VariantDef returning List of Text.
  Let acc be empty list of Text.
  Let cur be vs.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s name).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To resolve_choices with recs as List of RecordDef and chs as List of ChoiceDef returning ChoicesRes.
  Let acc be empty list of ChoiceDef.
  Let cur be chs.
  While not (list_empty of cur).
    Let c be list_head of cur.
    Let uq be call check_unique_strs with "variant" and (call variant_names with (c's variants)).
    Check uq.
      When UnitErr with em.
        Give back choice ChoicesRes ChoicesErr with em.
      When UnitOk.
        Let vr be call resolve_variants with recs and chs and (c's variants).
        Check vr.
          When VarsErr with em2.
            Give back choice ChoicesRes ChoicesErr with em2.
          When VarsOk with vs2.
            Let c2 be a new ChoiceDef with name (c's name), variants vs2.
            Set acc to list_prepend acc with c2.
            Set cur to list_tail of cur.
        Done.
    Done.
  Done.
  Give back choice ChoicesRes ChoicesOk with (list_reverse of acc).
Done.

To norm_expr_list with recs as List of RecordDef and chs as List of ChoiceDef and es as List of Expr returning NormExprListRes.
  Let acc be empty list of Expr.
  Let cur be es.
  While not (list_empty of cur).
    Let er be call norm_expr with recs and chs and (list_head of cur).
    Check er.
      When NormExprErr with em.
        Give back choice NormExprListRes NormExprListErr with em.
      When NormExprOk with e2.
        Set acc to list_prepend acc with e2.
        Set cur to list_tail of cur.
    Done.
  Done.
  Give back choice NormExprListRes NormExprListOk with (list_reverse of acc).
Done.

To norm_field_exprs with recs as List of RecordDef and chs as List of ChoiceDef and fes as List of FieldExpr returning NormFieldExprsRes.
  Let acc be empty list of FieldExpr.
  Let cur be fes.
  While not (list_empty of cur).
    Let fe be list_head of cur.
    Let er be call norm_expr with recs and chs and (fe's val).
    Check er.
      When NormExprErr with em.
        Give back choice NormFieldExprsRes NormFieldExprsErr with em.
      When NormExprOk with e2.
        Let fe2 be a new FieldExpr with name (fe's name), val e2.
        Set acc to list_prepend acc with fe2.
        Set cur to list_tail of cur.
    Done.
  Done.
  Give back choice NormFieldExprsRes NormFieldExprsOk with (list_reverse of acc).
Done.

To norm_expr with recs as List of RecordDef and chs as List of ChoiceDef and e as Expr returning NormExprRes.
  Check e.
    When ECount with c.
      Give back choice NormExprRes NormExprOk with e.
    When EPart with p.
      Give back choice NormExprRes NormExprOk with e.
    When ERatio with r.
      Give back choice NormExprRes NormExprOk with e.
    When EEmptyOne.
      Give back choice NormExprRes NormExprOk with e.
    When EBool with b.
      Give back choice NormExprRes NormExprOk with e.
    When EText with s.
      Give back choice NormExprRes NormExprOk with e.
    When EEmptyList with ety.
      Let tr be call resolve_type with recs and chs and ety.
      Check tr.
        When TyErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When TyOk with ety2.
          Give back choice NormExprRes NormExprOk with (choice Expr EEmptyList with ety2).
      Done.
    When EVar with v.
      Give back choice NormExprRes NormExprOk with e.
    When EUn with op and arg.
      Let ar be call norm_expr with recs and chs and arg.
      Check ar.
        When NormExprErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprOk with arg2.
          Give back choice NormExprRes NormExprOk with (choice Expr EUn with op and arg2).
      Done.
    When EBin with op and l and r.
      Let lr be call norm_expr with recs and chs and l.
      Check lr.
        When NormExprErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprOk with l2.
          Let rr be call norm_expr with recs and chs and r.
          Check rr.
            When NormExprErr with em2.
              Give back choice NormExprRes NormExprErr with em2.
            When NormExprOk with r2.
              Give back choice NormExprRes NormExprOk with (choice Expr EBin with op and l2 and r2).
          Done.
      Done.
    When EListSet with xs and pos and val.
      Let r1 be call norm_expr with recs and chs and xs.
      Check r1.
        When NormExprErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprOk with xs2.
          Let r2 be call norm_expr with recs and chs and pos.
          Check r2.
            When NormExprErr with em2.
              Give back choice NormExprRes NormExprErr with em2.
            When NormExprOk with pos2.
              Let r3 be call norm_expr with recs and chs and val.
              Check r3.
                When NormExprErr with em3.
                  Give back choice NormExprRes NormExprErr with em3.
                When NormExprOk with val2.
                  Give back choice NormExprRes NormExprOk with (choice Expr EListSet with xs2 and pos2 and val2).
              Done.
          Done.
      Done.
    When ETextSlice with txt and st and ln.
      Let r1 be call norm_expr with recs and chs and txt.
      Check r1.
        When NormExprErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprOk with txt2.
          Let r2 be call norm_expr with recs and chs and st.
          Check r2.
            When NormExprErr with em2.
              Give back choice NormExprRes NormExprErr with em2.
            When NormExprOk with st2.
              Let r3 be call norm_expr with recs and chs and ln.
              Check r3.
                When NormExprErr with em3.
                  Give back choice NormExprRes NormExprErr with em3.
                When NormExprOk with ln2.
                  Give back choice NormExprRes NormExprOk with (choice Expr ETextSlice with txt2 and st2 and ln2).
              Done.
          Done.
      Done.
    When ERecord with rname and fes.
      Let fr be call norm_field_exprs with recs and chs and fes.
      Check fr.
        When NormFieldExprsErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormFieldExprsOk with fes2.
          Give back choice NormExprRes NormExprOk with (choice Expr ERecord with rname and fes2).
      Done.
    When EField with target and fname.
      Let tr be call norm_expr with recs and chs and target.
      Check tr.
        When NormExprErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprOk with t2.
          Give back choice NormExprRes NormExprOk with (choice Expr EField with t2 and fname).
      Done.
    When EChoice with cname and vname and args.
      Let ar be call norm_expr_list with recs and chs and args.
      Check ar.
        When NormExprListErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprListOk with args2.
          Give back choice NormExprRes NormExprOk with (choice Expr EChoice with cname and vname and args2).
      Done.
    When ECall with fname and args.
      Let ar be call norm_expr_list with recs and chs and args.
      Check ar.
        When NormExprListErr with em.
          Give back choice NormExprRes NormExprErr with em.
        When NormExprListOk with args2.
          Give back choice NormExprRes NormExprOk with (choice Expr ECall with fname and args2).
      Done.
    When EReadLine.
      Give back choice NormExprRes NormExprOk with e.
    When EReadSource.
      Give back choice NormExprRes NormExprOk with e.
  Done.
Done.

To norm_stmts with recs as List of RecordDef and chs as List of ChoiceDef and ss as List of Stmt returning NormStmtsRes.
  Let acc be empty list of Stmt.
  Let cur be ss.
  While not (list_empty of cur).
    Let sr be call norm_stmt with recs and chs and (list_head of cur).
    Check sr.
      When NormStmtErr with em.
        Give back choice NormStmtsRes NormStmtsErr with em.
      When NormStmtOk with s2.
        Set acc to list_prepend acc with s2.
        Set cur to list_tail of cur.
    Done.
  Done.
  Give back choice NormStmtsRes NormStmtsOk with (list_reverse of acc).
Done.

To norm_arms with recs as List of RecordDef and chs as List of ChoiceDef and arms as List of CheckArm returning NormArmsRes.
  Let acc be empty list of CheckArm.
  Let cur be arms.
  While not (list_empty of cur).
    Let arm be list_head of cur.
    Let br be call norm_stmts with recs and chs and (arm's body).
    Check br.
      When NormStmtsErr with em.
        Give back choice NormArmsRes NormArmsErr with em.
      When NormStmtsOk with b2.
        Let arm2 be a new CheckArm with variant (arm's variant), binders (arm's binders), body b2.
        Set acc to list_prepend acc with arm2.
        Set cur to list_tail of cur.
    Done.
  Done.
  Give back choice NormArmsRes NormArmsOk with (list_reverse of acc).
Done.

To norm_stmt with recs as List of RecordDef and chs as List of ChoiceDef and s as Stmt returning NormStmtRes.
  Check s.
    When SLet with vname and ev.
      Let er be call norm_expr with recs and chs and ev.
      Check er.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with e2.
          Give back choice NormStmtRes NormStmtOk with (choice Stmt SLet with vname and e2).
      Done.
    When SSet with vname and ev.
      Let er be call norm_expr with recs and chs and ev.
      Check er.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with e2.
          Give back choice NormStmtRes NormStmtOk with (choice Stmt SSet with vname and e2).
      Done.
    When SSay with ev.
      Let er be call norm_expr with recs and chs and ev.
      Check er.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with e2.
          Give back choice NormStmtRes NormStmtOk with (choice Stmt SSay with e2).
      Done.
    When SReturn with ev.
      Let er be call norm_expr with recs and chs and ev.
      Check er.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with e2.
          Give back choice NormStmtRes NormStmtOk with (choice Stmt SReturn with e2).
      Done.
    When SIf with cond and tb and eb.
      Let cr be call norm_expr with recs and chs and cond.
      Check cr.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with c2.
          Let tbr be call norm_stmts with recs and chs and tb.
          Check tbr.
            When NormStmtsErr with em2.
              Give back choice NormStmtRes NormStmtErr with em2.
            When NormStmtsOk with tb2.
              Let ebr be call norm_stmts with recs and chs and eb.
              Check ebr.
                When NormStmtsErr with em3.
                  Give back choice NormStmtRes NormStmtErr with em3.
                When NormStmtsOk with eb2.
                  Give back choice NormStmtRes NormStmtOk with (choice Stmt SIf with c2 and tb2 and eb2).
              Done.
          Done.
      Done.
    When SWhile with cond and body.
      Let cr be call norm_expr with recs and chs and cond.
      Check cr.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with c2.
          Let br be call norm_stmts with recs and chs and body.
          Check br.
            When NormStmtsErr with em2.
              Give back choice NormStmtRes NormStmtErr with em2.
            When NormStmtsOk with b2.
              Give back choice NormStmtRes NormStmtOk with (choice Stmt SWhile with c2 and b2).
          Done.
      Done.
    When SCheck with scrut and arms.
      Let sr be call norm_expr with recs and chs and scrut.
      Check sr.
        When NormExprErr with em.
          Give back choice NormStmtRes NormStmtErr with em.
        When NormExprOk with s2.
          Let ar be call norm_arms with recs and chs and arms.
          Check ar.
            When NormArmsErr with em2.
              Give back choice NormStmtRes NormStmtErr with em2.
            When NormArmsOk with arms2.
              Give back choice NormStmtRes NormStmtOk with (choice Stmt SCheck with s2 and arms2).
          Done.
      Done.
  Done.
Done.

To norm_fns with recs as List of RecordDef and chs as List of ChoiceDef and fns as List of FnDef returning NormFnsRes.
  Let acc be empty list of FnDef.
  Let cur be fns.
  While not (list_empty of cur).
    Let f be list_head of cur.
    Let uq be call check_unique_strs with "parameter" and (call decl_names with (f's params)).
    Check uq.
      When UnitErr with em.
        Give back choice NormFnsRes NormFnsErr with em.
      When UnitOk.
        Let pr be call resolve_field_decls with recs and chs and (f's params).
        Check pr.
          When FieldDeclsErr with em2.
            Give back choice NormFnsRes NormFnsErr with em2.
          When FieldDeclsOk with ps2.
            Let rtr be call resolve_type with recs and chs and (f's ret_ty).
            Check rtr.
              When TyErr with em3.
                Give back choice NormFnsRes NormFnsErr with em3.
              When TyOk with rt2.
                Let br be call norm_stmts with recs and chs and (f's body).
                Check br.
                  When NormStmtsErr with em4.
                    Give back choice NormFnsRes NormFnsErr with em4.
                  When NormStmtsOk with body2.
                    Let f2 be a new FnDef with name (f's name), params ps2, ret_ty rt2, body body2.
                    Set acc to list_prepend acc with f2.
                    Set cur to list_tail of cur.
                Done.
            Done.
        Done.
    Done.
  Done.
  Give back choice NormFnsRes NormFnsOk with (list_reverse of acc).
Done.

To rec_names with recs as List of RecordDef returning List of Text.
  Let acc be empty list of Text.
  Let cur be recs.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s name).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To choice_names with chs as List of ChoiceDef returning List of Text.
  Let acc be empty list of Text.
  Let cur be chs.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s name).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To fn_names with fns as List of FnDef returning List of Text.
  Let acc be empty list of Text.
  Let cur be fns.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s name).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To normalize_program with p as Prog returning ProgRes.
  Let rns be call rec_names with (p's records).
  Let cns be call choice_names with (p's choices).
  Let fns be call fn_names with (p's functions).

  Let u1 be call check_unique_strs with "record" and rns.
  Check u1.
    When UnitErr with em.
      Give back choice ProgRes ProgErr with em.
    When UnitOk.
      Let u2 be call check_unique_strs with "choice" and cns.
      Check u2.
        When UnitErr with em2.
          Give back choice ProgRes ProgErr with em2.
        When UnitOk.
          Let d1 be call check_disjoint_strs with rns and cns.
          Check d1.
            When UnitErr with em3.
              Give back choice ProgRes ProgErr with em3.
            When UnitOk.
              Let u3 be call check_unique_strs with "function" and fns.
              Check u3.
                When UnitErr with em4.
                  Give back choice ProgRes ProgErr with em4.
                When UnitOk.
                  Let rr be call resolve_records with (p's records) and (p's choices).
                  Check rr.
                    When RecsErr with em5.
                      Give back choice ProgRes ProgErr with em5.
                    When RecsOk with recs2.
                      Let cr be call resolve_choices with recs2 and (p's choices).
                      Check cr.
                        When ChoicesErr with em6.
                          Give back choice ProgRes ProgErr with em6.
                        When ChoicesOk with chs2.
                          Let fr be call norm_fns with recs2 and chs2 and (p's functions).
                          Check fr.
                            When NormFnsErr with em7.
                              Give back choice ProgRes ProgErr with em7.
                            When NormFnsOk with fns2.
                              Give back choice ProgRes ProgOk with (a new Prog with records recs2, choices chs2, functions fns2).
                          Done.
                      Done.
                  Done.
              Done.
          Done.
      Done.
  Done.
Done.

To check_unop with op as Text and arg_ty as FType returning TyRes.
  If op equals "SHW".
    Give back choice TyRes TyOk with (choice FType TyText).
  Done.
  If op equals "NOT".
    If arg_ty equals (choice FType TyBool).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "not requires Bool".
  Done.
  If (op equals "FLD") or_else (op equals "LPR") or_else (op equals "UPR") or_else (op equals "MIR").
    If arg_ty equals (choice FType TyPart).
      Give back choice TyRes TyOk with (choice FType TyPart).
    Done.
    Give back choice TyRes TyErr with (op joined_with " requires Part").
  Done.
  If op equals "PRP".
    If arg_ty equals (choice FType TyPart).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "is_proper requires Part".
  Done.
  If (op equals "PNM") or_else (op equals "PDN").
    If arg_ty equals (choice FType TyPart).
      Give back choice TyRes TyOk with (choice FType TyCount).
    Done.
    Give back choice TyRes TyErr with "part_num/part_den requires Part".
  Done.
  If op equals "PTR".
    If arg_ty equals (choice FType TyPart).
      Give back choice TyRes TyOk with (choice FType TyRatio).
    Done.
    Give back choice TyRes TyErr with "part_to_ratio requires Part".
  Done.
  If (op equals "RNM") or_else (op equals "RDN").
    If arg_ty equals (choice FType TyRatio).
      Give back choice TyRes TyOk with (choice FType TyCount).
    Done.
    Give back choice TyRes TyErr with "ratio_num/ratio_den requires Ratio".
  Done.
  If op equals "RCP".
    If arg_ty equals (choice FType TyRatio).
      Give back choice TyRes TyOk with (choice FType TyRatio).
    Done.
    Give back choice TyRes TyErr with "reciprocal requires Ratio".
  Done.
  If (op equals "FWD") or_else (op equals "CTR").
    If arg_ty equals (choice FType TyRatio).
      Give back choice TyRes TyOk with (choice FType TyScalar).
    Done.
    Give back choice TyRes TyErr with "forward/counter requires Ratio".
  Done.
  If op equals "NEG".
    If arg_ty equals (choice FType TyScalar).
      Give back choice TyRes TyOk with (choice FType TyScalar).
    Done.
    Give back choice TyRes TyErr with "negate requires Scalar".
  Done.
  If op equals "IEO".
    If arg_ty equals (choice FType TyScalar).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "is_empty_one requires Scalar".
  Done.
  If op equals "TEM".
    If arg_ty equals (choice FType TyText).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "text_empty requires Text".
  Done.
  If op equals "CFC".
    If arg_ty equals (choice FType TyCount).
      Give back choice TyRes TyOk with (choice FType TyText).
    Done.
    Give back choice TyRes TyErr with "char_from_code requires Count".
  Done.
  If op equals "TJN".
    If arg_ty equals (choice FType TyList with (choice FType TyText)).
      Give back choice TyRes TyOk with (choice FType TyText).
    Done.
    Give back choice TyRes TyErr with "text_join requires List of Text".
  Done.
  Check arg_ty.
    When TyList with inner.
      If op equals "LEM".
        Give back choice TyRes TyOk with (choice FType TyBool).
      Done.
      If op equals "LHD".
        Give back choice TyRes TyOk with inner.
      Done.
      If (op equals "LTL") or_else (op equals "LRV").
        Give back choice TyRes TyOk with (choice FType TyList with inner).
      Done.
      Give back choice TyRes TyErr with ("unknown unary op: " joined_with op).
    When TyCount.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyPart.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyRatio.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyScalar.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyBool.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyText.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyRecord with rn.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyChoice with cn.
      Give back choice TyRes TyErr with (op joined_with " requires List").
  Done.
Done.

To check_binop with op as Text and lt as FType and rt as FType returning TyRes.
  If (op equals "EQ") or_else (op equals "NEQ").
    If lt equals rt.
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "equals/differs_from operands must have matching types".
  Done.
  If (op equals "LT") or_else (op equals "GT") or_else (op equals "LE") or_else (op equals "GE").
    If (lt equals rt) and_also ((lt equals (choice FType TyCount)) or_else (lt equals (choice FType TyPart)) or_else (lt equals (choice FType TyRatio))).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "order comparison requires matching Count, Part, or Ratio".
  Done.
  If op equals "ADD".
    If (lt equals rt) and_also ((lt equals (choice FType TyCount)) or_else (lt equals (choice FType TyRatio)) or_else (lt equals (choice FType TyScalar))).
      Give back choice TyRes TyOk with lt.
    Done.
    Give back choice TyRes TyErr with "plus requires matching Count, Ratio, or Scalar".
  Done.
  If op equals "SUB".
    If (lt equals rt) and_also ((lt equals (choice FType TyCount)) or_else (lt equals (choice FType TyScalar))).
      Give back choice TyRes TyOk with lt.
    Done.
    Give back choice TyRes TyErr with "minus requires matching Count or Scalar".
  Done.
  If op equals "MUL".
    If (lt equals rt) and_also ((lt equals (choice FType TyCount)) or_else (lt equals (choice FType TyRatio))).
      Give back choice TyRes TyOk with lt.
    Done.
    Give back choice TyRes TyErr with "times requires matching Count or Ratio".
  Done.
  If op equals "DIV".
    If (lt equals (choice FType TyRatio)) and_also (rt equals (choice FType TyRatio)).
      Give back choice TyRes TyOk with (choice FType TyRatio).
    Done.
    Give back choice TyRes TyErr with "divided_by requires Ratio".
  Done.
  If (op equals "QUO") or_else (op equals "HRM").
    If (lt equals (choice FType TyCount)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyCount).
    Done.
    Give back choice TyRes TyErr with "quotient_by/held_remainder_by requires Count".
  Done.
  If op equals "IMU".
    If (lt equals (choice FType TyCount)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "is_multiple_of requires Count".
  Done.
  If op equals "TAK".
    If (lt equals (choice FType TyPart)) and_also (rt equals (choice FType TyPart)).
      Give back choice TyRes TyOk with (choice FType TyPart).
    Done.
    Give back choice TyRes TyErr with "take requires Part".
  Done.
  If op equals "MKP".
    If (lt equals (choice FType TyCount)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyPart).
    Done.
    Give back choice TyRes TyErr with "make_part requires Count".
  Done.
  If op equals "MKR".
    If (lt equals (choice FType TyCount)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyRatio).
    Done.
    Give back choice TyRes TyErr with "make_ratio requires Count".
  Done.
  If (op equals "AND") or_else (op equals "OR").
    If (lt equals (choice FType TyBool)) and_also (rt equals (choice FType TyBool)).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "and_also/or_else requires Bool".
  Done.
  If op equals "JON".
    If (lt equals (choice FType TyText)) and_also (rt equals (choice FType TyText)).
      Give back choice TyRes TyOk with (choice FType TyText).
    Done.
    Give back choice TyRes TyErr with "joined_with requires Text".
  Done.
  If op equals "THS".
    If (lt equals (choice FType TyText)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyBool).
    Done.
    Give back choice TyRes TyErr with "text_has requires Text and Count".
  Done.
  If op equals "CHC".
    If (lt equals (choice FType TyText)) and_also (rt equals (choice FType TyCount)).
      Give back choice TyRes TyOk with (choice FType TyCount).
    Done.
    Give back choice TyRes TyErr with "char_code requires Text and Count".
  Done.
  Check lt.
    When TyList with inner.
      If op equals "LHS".
        If rt equals (choice FType TyCount).
          Give back choice TyRes TyOk with (choice FType TyBool).
        Done.
        Give back choice TyRes TyErr with "list_has requires Count index".
      Done.
      If op equals "LGT".
        If rt equals (choice FType TyCount).
          Give back choice TyRes TyOk with inner.
        Done.
        Give back choice TyRes TyErr with "item requires Count index".
      Done.
      If (op equals "LPS") or_else (op equals "LPP").
        If rt equals inner.
          Give back choice TyRes TyOk with (choice FType TyList with inner).
        Done.
        Give back choice TyRes TyErr with "list_push/list_prepend element type mismatch".
      Done.
      Give back choice TyRes TyErr with ("unknown binary op: " joined_with op).
    When TyCount.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyPart.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyRatio.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyScalar.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyBool.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyText.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyRecord with rn.
      Give back choice TyRes TyErr with (op joined_with " requires List").
    When TyChoice with cn.
      Give back choice TyRes TyErr with (op joined_with " requires List").
  Done.
Done.

To check_arg_types with ctx as CheckCtx and env as List of EnvEntry and label as Text and expected as List of FieldDecl and args as List of Expr returning UnitRes.
  Let cur_e be expected.
  Let cur_a be args.
  While (not (list_empty of cur_e)) and_also (not (list_empty of cur_a)).
    Let fd be list_head of cur_e.
    Let ae be list_head of cur_a.
    Let tr be call check_expr with ctx and env and ae.
    Check tr.
      When TyErr with em.
        Give back choice UnitRes UnitErr with em.
      When TyOk with aty.
        If not (aty equals (fd's ty)).
          Give back choice UnitRes UnitErr with ("argument type mismatch in " joined_with label).
        Done.
        Set cur_e to list_tail of cur_e.
        Set cur_a to list_tail of cur_a.
    Done.
  Done.
  If (not (list_empty of cur_e)) or_else (not (list_empty of cur_a)).
    Give back choice UnitRes UnitErr with ("argument count mismatch in " joined_with label).
  Done.
  Give back choice UnitRes UnitOk.
Done.

To check_record_fields with ctx as CheckCtx and env as List of EnvEntry and rname as Text and expected as List of FieldDecl and args as List of FieldExpr returning UnitRes.
  Let cur_e be expected.
  Let cur_a be args.
  While (not (list_empty of cur_e)) and_also (not (list_empty of cur_a)).
    Let fd be list_head of cur_e.
    Let fe be list_head of cur_a.
    If not ((fd's name) equals (fe's name)).
      Give back choice UnitRes UnitErr with ("record " joined_with (rname joined_with (" expected field " joined_with (fd's name)))).
    Done.
    Let tr be call check_expr with ctx and env and (fe's val).
    Check tr.
      When TyErr with em.
        Give back choice UnitRes UnitErr with em.
      When TyOk with aty.
        If not (aty equals (fd's ty)).
          Give back choice UnitRes UnitErr with ("field type mismatch in record " joined_with rname).
        Done.
        Set cur_e to list_tail of cur_e.
        Set cur_a to list_tail of cur_a.
    Done.
  Done.
  If (not (list_empty of cur_e)) or_else (not (list_empty of cur_a)).
    Give back choice UnitRes UnitErr with ("field count mismatch in record " joined_with rname).
  Done.
  Give back choice UnitRes UnitOk.
Done.

To check_expr with ctx as CheckCtx and env as List of EnvEntry and e as Expr returning TyRes.
  Check e.
    When ECount with c.
      Give back choice TyRes TyOk with (choice FType TyCount).
    When EPart with p.
      Give back choice TyRes TyOk with (choice FType TyPart).
    When ERatio with r.
      Give back choice TyRes TyOk with (choice FType TyRatio).
    When EEmptyOne.
      Give back choice TyRes TyOk with (choice FType TyScalar).
    When EBool with b.
      Give back choice TyRes TyOk with (choice FType TyBool).
    When EText with s.
      Give back choice TyRes TyOk with (choice FType TyText).
    When EEmptyList with ety.
      Give back choice TyRes TyOk with (choice FType TyList with ety).
    When EVar with vname.
      Let lk be call lookup_env with env and vname.
      Check lk.
        When SomeType with vty.
          Give back choice TyRes TyOk with vty.
        When NoType.
          Give back choice TyRes TyErr with ("undeclared variable: " joined_with vname).
      Done.
    When EUn with op and arg.
      Let ar be call check_expr with ctx and env and arg.
      Check ar.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with aty.
          Give back call check_unop with op and aty.
      Done.
    When EBin with op and l and r.
      Let lr be call check_expr with ctx and env and l.
      Check lr.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with lt.
          Let rr be call check_expr with ctx and env and r.
          Check rr.
            When TyErr with em2.
              Give back choice TyRes TyErr with em2.
            When TyOk with rt.
              Give back call check_binop with op and lt and rt.
          Done.
      Done.
    When EListSet with xs and pos and val.
      Let xsr be call check_expr with ctx and env and xs.
      Check xsr.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with xsty.
          Check xsty.
            When TyList with inner.
              Let pr be call check_expr with ctx and env and pos.
              Check pr.
                When TyErr with em2.
                  Give back choice TyRes TyErr with em2.
                When TyOk with pty.
                  If not (pty equals (choice FType TyCount)).
                    Give back choice TyRes TyErr with "list_set index requires Count".
                  Done.
                  Let vr be call check_expr with ctx and env and val.
                  Check vr.
                    When TyErr with em3.
                      Give back choice TyRes TyErr with em3.
                    When TyOk with vty.
                      If not (vty equals inner).
                        Give back choice TyRes TyErr with "list_set value type mismatch".
                      Done.
                      Give back choice TyRes TyOk with (choice FType TyList with inner).
                  Done.
              Done.
            When TyCount.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyPart.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyRatio.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyScalar.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyBool.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyText.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyRecord with rn.
              Give back choice TyRes TyErr with "list_set requires List".
            When TyChoice with cn.
              Give back choice TyRes TyErr with "list_set requires List".
          Done.
      Done.
    When ETextSlice with txt and st and ln.
      Let tr be call check_expr with ctx and env and txt.
      Check tr.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with tty.
          If not (tty equals (choice FType TyText)).
            Give back choice TyRes TyErr with "text_slice requires Text".
          Done.
          Let sr be call check_expr with ctx and env and st.
          Check sr.
            When TyErr with em2.
              Give back choice TyRes TyErr with em2.
            When TyOk with sty.
              If not (sty equals (choice FType TyCount)).
                Give back choice TyRes TyErr with "text_slice start requires Count".
              Done.
              Let lnr be call check_expr with ctx and env and ln.
              Check lnr.
                When TyErr with em3.
                  Give back choice TyRes TyErr with em3.
                When TyOk with lty.
                  If not (lty equals (choice FType TyCount)).
                    Give back choice TyRes TyErr with "text_slice length requires Count".
                  Done.
                  Give back choice TyRes TyOk with (choice FType TyText).
              Done.
          Done.
      Done.
    When ERecord with rname and fargs.
      Let lk be call lookup_record with (ctx's records) and rname.
      Check lk.
        When NoRecord.
          Give back choice TyRes TyErr with ("unknown record type: " joined_with rname).
        When SomeRecord with rdef.
          Let ur be call check_record_fields with ctx and env and rname and (rdef's fields) and fargs.
          Check ur.
            When UnitErr with em.
              Give back choice TyRes TyErr with em.
            When UnitOk.
              Give back choice TyRes TyOk with (choice FType TyRecord with rname).
          Done.
      Done.
    When EField with target and fname.
      Let tr be call check_expr with ctx and env and target.
      Check tr.
        When TyErr with em.
          Give back choice TyRes TyErr with em.
        When TyOk with tty.
          Check tty.
            When TyRecord with rname.
              Let lk be call lookup_record with (ctx's records) and rname.
              Check lk.
                When NoRecord.
                  Give back choice TyRes TyErr with ("unknown record type: " joined_with rname).
                When SomeRecord with rdef.
                  Let flk be call lookup_field_decl with (rdef's fields) and fname.
                  Check flk.
                    When NoType.
                      Give back choice TyRes TyErr with ("record " joined_with (rname joined_with (" has no field " joined_with fname))).
                    When SomeType with fty.
                      Give back choice TyRes TyOk with fty.
                  Done.
              Done.
            When TyCount.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyPart.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyRatio.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyScalar.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyBool.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyText.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyList with inner.
              Give back choice TyRes TyErr with "field access requires Record".
            When TyChoice with cn.
              Give back choice TyRes TyErr with "field access requires Record".
          Done.
      Done.
    When EChoice with cname and vname and args.
      Let clk be call lookup_choice with (ctx's choices) and cname.
      Check clk.
        When NoChoice.
          Give back choice TyRes TyErr with ("unknown choice type: " joined_with cname).
        When SomeChoice with cdef.
          Let vlk be call lookup_variant with (cdef's variants) and vname.
          Check vlk.
            When NoVariant.
              Give back choice TyRes TyErr with ("choice " joined_with (cname joined_with (" has no variant " joined_with vname))).
            When SomeVariant with vdef.
              Let ur be call check_arg_types with ctx and env and vname and (vdef's payload) and args.
              Check ur.
                When UnitErr with em.
                  Give back choice TyRes TyErr with em.
                When UnitOk.
                  Give back choice TyRes TyOk with (choice FType TyChoice with cname).
              Done.
          Done.
      Done.
    When ECall with fname and args.
      Let flk be call lookup_fn with (ctx's functions) and fname.
      Check flk.
        When NoFn.
          Give back choice TyRes TyErr with ("unknown function: " joined_with fname).
        When SomeFn with fdef.
          Let ur be call check_arg_types with ctx and env and fname and (fdef's params) and args.
          Check ur.
            When UnitErr with em.
              Give back choice TyRes TyErr with em.
            When UnitOk.
              Give back choice TyRes TyOk with (fdef's ret_ty).
          Done.
      Done.
    When EReadLine.
      Give back choice TyRes TyOk with (choice FType TyText).
    When EReadSource.
      Give back choice TyRes TyOk with (choice FType TyText).
  Done.
Done.

To arm_names with arms as List of CheckArm returning List of Text.
  Let acc be empty list of Text.
  Let cur be arms.
  While not (list_empty of cur).
    Set acc to list_prepend acc with ((list_head of cur)'s variant).
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To check_all_variants_covered with cname as Text and anames as List of Text and vs as List of VariantDef returning UnitRes.
  Let cur be vs.
  While not (list_empty of cur).
    Let v be list_head of cur.
    If not (call str_in_list with (v's name) and anames).
      Give back choice UnitRes UnitErr with ("non-exhaustive Check on " joined_with (cname joined_with (": missing variant " joined_with (v's name)))).
    Done.
    Set cur to list_tail of cur.
  Done.
  Give back choice UnitRes UnitOk.
Done.

To bind_arm_payload with env as List of EnvEntry and binders as List of Text and payload as List of FieldDecl returning CheckStmtRes.
  Let cur_env be env.
  Let cur_b be binders.
  Let cur_p be payload.
  While (not (list_empty of cur_b)) and_also (not (list_empty of cur_p)).
    Let bn be list_head of cur_b.
    Let fd be list_head of cur_p.
    Let lk be call lookup_env with cur_env and bn.
    Check lk.
      When SomeType with old_t.
        Give back choice CheckStmtRes CheckStmtErr with ("binder shadows existing variable: " joined_with bn).
      When NoType.
        Let ent be a new EnvEntry with name bn, ty (fd's ty).
        Set cur_env to list_prepend cur_env with ent.
        Set cur_b to list_tail of cur_b.
        Set cur_p to list_tail of cur_p.
    Done.
  Done.
  If (not (list_empty of cur_b)) or_else (not (list_empty of cur_p)).
    Give back choice CheckStmtRes CheckStmtErr with "binder count mismatch in When arm".
  Done.
  Give back choice CheckStmtRes CheckStmtOk with cur_env and false.
Done.

To check_stmts with ctx as CheckCtx and env as List of EnvEntry and ss as List of Stmt returning CheckStmtRes.
  Let cur_env be env.
  Let cur_ret be false.
  Let cur_ss be ss.
  While not (list_empty of cur_ss).
    Let sr be call check_stmt with ctx and cur_env and (list_head of cur_ss).
    Check sr.
      When CheckStmtErr with em.
        Give back choice CheckStmtRes CheckStmtErr with em.
      When CheckStmtOk with env2 and r1.
        Set cur_env to env2.
        If r1.
          Set cur_ret to true.
        Done.
        Set cur_ss to list_tail of cur_ss.
    Done.
  Done.
  Give back choice CheckStmtRes CheckStmtOk with cur_env and cur_ret.
Done.

To check_stmt with ctx as CheckCtx and env as List of EnvEntry and s as Stmt returning CheckStmtRes.
  Check s.
    When SLet with vname and ev.
      Let lk be call lookup_env with env and vname.
      Check lk.
        When SomeType with old_t.
          Give back choice CheckStmtRes CheckStmtErr with ("variable already declared in scope: " joined_with vname).
        When NoType.
          Let er be call check_expr with ctx and env and ev.
          Check er.
            When TyErr with em.
              Give back choice CheckStmtRes CheckStmtErr with em.
            When TyOk with ty.
              Let ent be a new EnvEntry with name vname, ty ty.
              Give back choice CheckStmtRes CheckStmtOk with (list_prepend env with ent) and false.
          Done.
      Done.
    When SSet with vname and ev.
      Let lk be call lookup_env with env and vname.
      Check lk.
        When NoType.
          Give back choice CheckStmtRes CheckStmtErr with ("cannot Set undeclared variable: " joined_with vname).
        When SomeType with expected_ty.
          Let er be call check_expr with ctx and env and ev.
          Check er.
            When TyErr with em.
              Give back choice CheckStmtRes CheckStmtErr with em.
            When TyOk with actual_ty.
              If not (expected_ty equals actual_ty).
                Give back choice CheckStmtRes CheckStmtErr with ("Set type mismatch for " joined_with vname).
              Done.
              Give back choice CheckStmtRes CheckStmtOk with env and false.
          Done.
      Done.
    When SSay with ev.
      Let er be call check_expr with ctx and env and ev.
      Check er.
        When TyErr with em.
          Give back choice CheckStmtRes CheckStmtErr with em.
        When TyOk with any_ty.
          Give back choice CheckStmtRes CheckStmtOk with env and false.
      Done.
    When SReturn with ev.
      Let er be call check_expr with ctx and env and ev.
      Check er.
        When TyErr with em.
          Give back choice CheckStmtRes CheckStmtErr with em.
        When TyOk with actual_ty.
          If not ((ctx's ret_ty) equals actual_ty).
            Give back choice CheckStmtRes CheckStmtErr with "Give back return type mismatch".
          Done.
          Give back choice CheckStmtRes CheckStmtOk with env and true.
      Done.
    When SIf with cond and tb and eb.
      Let cr be call check_expr with ctx and env and cond.
      Check cr.
        When TyErr with em.
          Give back choice CheckStmtRes CheckStmtErr with em.
        When TyOk with cty.
          If not (cty equals (choice FType TyBool)).
            Give back choice CheckStmtRes CheckStmtErr with "If condition requires Bool".
          Done.
          Let tbr be call check_stmts with ctx and env and tb.
          Check tbr.
            When CheckStmtErr with em2.
              Give back choice CheckStmtRes CheckStmtErr with em2.
            When CheckStmtOk with env_t and rt.
              Let ebr be call check_stmts with ctx and env and eb.
              Check ebr.
                When CheckStmtErr with em3.
                  Give back choice CheckStmtRes CheckStmtErr with em3.
                When CheckStmtOk with env_e and re.
                  Give back choice CheckStmtRes CheckStmtOk with env and (rt and_also re).
              Done.
          Done.
      Done.
    When SWhile with cond and body.
      Let cr be call check_expr with ctx and env and cond.
      Check cr.
        When TyErr with em.
          Give back choice CheckStmtRes CheckStmtErr with em.
        When TyOk with cty.
          If not (cty equals (choice FType TyBool)).
            Give back choice CheckStmtRes CheckStmtErr with "While condition requires Bool".
          Done.
          Let br be call check_stmts with ctx and env and body.
          Check br.
            When CheckStmtErr with em2.
              Give back choice CheckStmtRes CheckStmtErr with em2.
            When CheckStmtOk with env_b and rb.
              Give back choice CheckStmtRes CheckStmtOk with env and false.
          Done.
      Done.
    When SCheck with scrut and arms.
      Let sr be call check_expr with ctx and env and scrut.
      Check sr.
        When TyErr with em.
          Give back choice CheckStmtRes CheckStmtErr with em.
        When TyOk with sty.
          Check sty.
            When TyChoice with cname.
              Let clk be call lookup_choice with (ctx's choices) and cname.
              Check clk.
                When NoChoice.
                  Give back choice CheckStmtRes CheckStmtErr with ("unknown choice type: " joined_with cname).
                When SomeChoice with cdef.
                  Let anames be call arm_names with arms.
                  Let uq be call check_unique_strs with "When arm" and anames.
                  Check uq.
                    When UnitErr with em2.
                      Give back choice CheckStmtRes CheckStmtErr with em2.
                    When UnitOk.
                      Let cov be call check_all_variants_covered with cname and anames and (cdef's variants).
                      Check cov.
                        When UnitErr with em3.
                          Give back choice CheckStmtRes CheckStmtErr with em3.
                        When UnitOk.
                          Let all_ret be true.
                          Let cur_a be arms.
                          While not (list_empty of cur_a).
                            Let arm be list_head of cur_a.
                            Let vlk be call lookup_variant with (cdef's variants) and (arm's variant).
                            Check vlk.
                              When NoVariant.
                                Give back choice CheckStmtRes CheckStmtErr with ("unknown variant in Check: " joined_with (arm's variant)).
                              When SomeVariant with vdef.
                                Let uqb be call check_unique_strs with "When binder" and (arm's binders).
                                Check uqb.
                                  When UnitErr with em4.
                                    Give back choice CheckStmtRes CheckStmtErr with em4.
                                  When UnitOk.
                                    Let bnd be call bind_arm_payload with env and (arm's binders) and (vdef's payload).
                                    Check bnd.
                                      When CheckStmtErr with em5.
                                        Give back choice CheckStmtRes CheckStmtErr with em5.
                                      When CheckStmtOk with arm_env and dummy_r.
                                        Let arm_res be call check_stmts with ctx and arm_env and (arm's body).
                                        Check arm_res.
                                          When CheckStmtErr with em6.
                                            Give back choice CheckStmtRes CheckStmtErr with em6.
                                          When CheckStmtOk with env_arm and r_arm.
                                            If not r_arm.
                                              Set all_ret to false.
                                            Done.
                                            Set cur_a to list_tail of cur_a.
                                        Done.
                                    Done.
                                Done.
                            Done.
                          Done.
                          Give back choice CheckStmtRes CheckStmtOk with env and all_ret.
                      Done.
                  Done.
              Done.
            When TyCount.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyPart.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyRatio.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyScalar.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyBool.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyText.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyList with inner.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
            When TyRecord with rn.
              Give back choice CheckStmtRes CheckStmtErr with "Check requires a Choice value".
          Done.
      Done.
  Done.
Done.

To params_to_env with ps as List of FieldDecl returning List of EnvEntry.
  Let acc be empty list of EnvEntry.
  Let cur be ps.
  While not (list_empty of cur).
    Let fd be list_head of cur.
    Let ent be a new EnvEntry with name (fd's name), ty (fd's ty).
    Set acc to list_prepend acc with ent.
    Set cur to list_tail of cur.
  Done.
  Give back list_reverse of acc.
Done.

To check_program with p as Prog returning ProgRes.
  Let nr be call normalize_program with p.
  Check nr.
    When ProgErr with em.
      Give back choice ProgRes ProgErr with em.
    When ProgOk with p2.
      Let mlk be call lookup_fn with (p2's functions) and "main".
      Check mlk.
        When NoFn.
          Give back choice ProgRes ProgErr with "program must define a 'main' function".
        When SomeFn with mfn.
          If not (list_empty of (mfn's params)).
            Give back choice ProgRes ProgErr with "'main' function must take no parameters".
          Done.
          Let cur_f be p2's functions.
          While not (list_empty of cur_f).
            Let fn be list_head of cur_f.
            Let ctx be a new CheckCtx with records (p2's records), choices (p2's choices), functions (p2's functions), ret_ty (fn's ret_ty).
            Let penv be call params_to_env with (fn's params).
            Let res be call check_stmts with ctx and penv and (fn's body).
            Check res.
              When CheckStmtErr with em2.
                Give back choice ProgRes ProgErr with ("in function " joined_with ((fn's name) joined_with (": " joined_with em2))).
              When CheckStmtOk with end_env and did_ret.
                If not did_ret.
                  Give back choice ProgRes ProgErr with ("function " joined_with ((fn's name) joined_with " does not guarantee a Give back on all paths")).
                Done.
                Set cur_f to list_tail of cur_f.
            Done.
          Done.
          Give back choice ProgRes ProgOk with p2.
      Done.
  Done.
Done.

# ------------------------------------------------------------------------------
# Section 5: Prefix-Free SFT-VM Code Generator & Canonical .sftbc Serializer
# ------------------------------------------------------------------------------

To escape_text with s as Text returning Text.
  Let parts be empty list of Text.
  Set parts to list_prepend parts with "\"".
  Let pos be 1.
  Let seg_start be 1.
  While text_has s at pos.
    Let b be char_code of s at pos.
    If (b equals 10) or_else (b equals 9) or_else (b equals 13) or_else (b equals 34) or_else (b equals 92).
      If pos is_above seg_start.
        Set parts to list_prepend parts with (text_slice of s from seg_start for (pos minus seg_start)).
      Done.
      If b equals 10.
        Set parts to list_prepend parts with "\\n".
      Otherwise.
        If b equals 9.
          Set parts to list_prepend parts with "\\t".
        Otherwise.
          If b equals 13.
            Set parts to list_prepend parts with "\\r".
          Otherwise.
            If b equals 34.
              Set parts to list_prepend parts with "\\\"".
            Otherwise.
              Set parts to list_prepend parts with "\\\\".
            Done.
          Done.
        Done.
      Done.
      Set pos to pos plus 1.
      Set seg_start to pos.
    Otherwise.
      Set pos to pos plus 1.
    Done.
  Done.
  If pos is_above seg_start.
    Set parts to list_prepend parts with (text_slice of s from seg_start for (pos minus seg_start)).
  Done.
  Set parts to list_prepend parts with "\"".
  Give back text_join of (list_reverse of parts).
Done.

To encode_arity_of_exprs with args as List of Expr returning Text.
  If list_empty of args.
    Give back "EMPTY".
  Done.
  Let cnt be 1.
  Let cur be list_tail of args.
  While not (list_empty of cur).
    Set cnt to cnt plus 1.
    Set cur to list_tail of cur.
  Done.
  Give back "N " joined_with (show cnt).
Done.

To emit_expr with e as Expr and acc as List of Text returning List of Text.
  Check e.
    When ECount with c.
      Give back list_prepend acc with ("PC " joined_with (show c)).
    When EPart with p.
      Let line be "PP " joined_with ((show (part_num of p)) joined_with (" " joined_with (show (part_den of p)))).
      Give back list_prepend acc with line.
    When ERatio with r.
      Let line be "PR " joined_with ((show (ratio_num of r)) joined_with (" " joined_with (show (ratio_den of r)))).
      Give back list_prepend acc with line.
    When EEmptyOne.
      Give back list_prepend acc with "PE".
    When EBool with b.
      If b.
        Give back list_prepend acc with "PB T".
      Otherwise.
        Give back list_prepend acc with "PB F".
      Done.
    When EText with s.
      Let esc be call escape_text with s.
      Give back list_prepend acc with ("PT " joined_with esc).
    When EEmptyList with ety.
      Give back list_prepend acc with "PL".
    When EVar with vname.
      Give back list_prepend acc with ("LV " joined_with vname).
    When EUn with op and arg.
      Let a1 be call emit_expr with arg and acc.
      Give back list_prepend a1 with ("UO " joined_with op).
    When EBin with op and l and r.
      Let a1 be call emit_expr with l and acc.
      Let a2 be call emit_expr with r and a1.
      Give back list_prepend a2 with ("BO " joined_with op).
    When EListSet with xs and pos and val.
      Let a1 be call emit_expr with xs and acc.
      Let a2 be call emit_expr with pos and a1.
      Let a3 be call emit_expr with val and a2.
      Give back list_prepend a3 with "LS".
    When ETextSlice with txt and st and ln.
      Let a1 be call emit_expr with txt and acc.
      Let a2 be call emit_expr with st and a1.
      Let a3 be call emit_expr with ln and a2.
      Give back list_prepend a3 with "TS".
    When ERecord with rname and fargs.
      Let cur_acc be acc.
      Let cur_f be fargs.
      While not (list_empty of cur_f).
        Let fe be list_head of cur_f.
        Set cur_acc to call emit_expr with (fe's val) and cur_acc.
        Set cur_f to list_tail of cur_f.
      Done.
      Set cur_acc to list_prepend cur_acc with ("MR " joined_with rname).
      Let cur_fn be fargs.
      While not (list_empty of cur_fn).
        Let fe2 be list_head of cur_fn.
        Set cur_acc to list_prepend cur_acc with ("F " joined_with (fe2's name)).
        Set cur_fn to list_tail of cur_fn.
      Done.
      Give back list_prepend cur_acc with "END".
    When EField with target and fname.
      Let a1 be call emit_expr with target and acc.
      Give back list_prepend a1 with ("GF " joined_with fname).
    When EChoice with cname and vname and args.
      Let cur_acc be acc.
      Let cur_a be args.
      While not (list_empty of cur_a).
        Set cur_acc to call emit_expr with (list_head of cur_a) and cur_acc.
        Set cur_a to list_tail of cur_a.
      Done.
      Let ar_txt be call encode_arity_of_exprs with args.
      Let line be "MC " joined_with (cname joined_with (" " joined_with (vname joined_with (" " joined_with ar_txt)))).
      Give back list_prepend cur_acc with line.
    When ECall with fname and args.
      Let cur_acc be acc.
      Let cur_a be args.
      While not (list_empty of cur_a).
        Set cur_acc to call emit_expr with (list_head of cur_a) and cur_acc.
        Set cur_a to list_tail of cur_a.
      Done.
      Let ar_txt be call encode_arity_of_exprs with args.
      Let line be "CL " joined_with (fname joined_with (" " joined_with ar_txt)).
      Give back list_prepend cur_acc with line.
    When EReadLine.
      Give back list_prepend acc with "RL".
    When EReadSource.
      Give back list_prepend acc with "RS".
  Done.
Done.

To emit_stmts with ss as List of Stmt and acc as List of Text returning List of Text.
  Let cur_acc be acc.
  Let cur_s be ss.
  While not (list_empty of cur_s).
    Set cur_acc to call emit_stmt with (list_head of cur_s) and cur_acc.
    Set cur_s to list_tail of cur_s.
  Done.
  Give back cur_acc.
Done.

To emit_stmt with s as Stmt and acc as List of Text returning List of Text.
  Check s.
    When SLet with vname and ev.
      Let a1 be call emit_expr with ev and acc.
      Give back list_prepend a1 with ("LT " joined_with vname).
    When SSet with vname and ev.
      Let a1 be call emit_expr with ev and acc.
      Give back list_prepend a1 with ("ST " joined_with vname).
    When SSay with ev.
      Let a1 be call emit_expr with ev and acc.
      Give back list_prepend a1 with "SY".
    When SReturn with ev.
      Let a1 be call emit_expr with ev and acc.
      Give back list_prepend a1 with "RT".
    When SIf with cond and tb and eb.
      Let a1 be call emit_expr with cond and acc.
      Let a2 be list_prepend a1 with "IF".
      Let a3 be call emit_stmts with tb and a2.
      Let a4 be list_prepend a3 with "ELSE".
      Let a5 be call emit_stmts with eb and a4.
      Give back list_prepend a5 with "END".
    When SWhile with cond and body.
      Let a1 be list_prepend acc with "WH".
      Let a2 be call emit_expr with cond and a1.
      Let a3 be list_prepend a2 with "DO".
      Let a4 be call emit_stmts with body and a3.
      Give back list_prepend a4 with "END".
    When SCheck with scrut and arms.
      Let a1 be call emit_expr with scrut and acc.
      Let cur_acc be list_prepend a1 with "CK".
      Let cur_a be arms.
      While not (list_empty of cur_a).
        Let arm be list_head of cur_a.
        Set cur_acc to list_prepend cur_acc with ("ARM " joined_with (arm's variant)).
        Let cur_b be arm's binders.
        While not (list_empty of cur_b).
          Set cur_acc to list_prepend cur_acc with ("B " joined_with (list_head of cur_b)).
          Set cur_b to list_tail of cur_b.
        Done.
        Set cur_acc to list_prepend cur_acc with "DO".
        Set cur_acc to call emit_stmts with (arm's body) and cur_acc.
        Set cur_acc to list_prepend cur_acc with "END".
        Set cur_a to list_tail of cur_a.
      Done.
      Give back list_prepend cur_acc with "END".
  Done.
Done.

To join_lines_nl with lines as List of Text returning Text.
  If list_empty of lines.
    Give back "".
  Done.
  Let parts be empty list of Text.
  Set parts to list_prepend parts with (list_head of lines).
  Let cur be list_tail of lines.
  While not (list_empty of cur).
    Set parts to list_prepend parts with "\n".
    Set parts to list_prepend parts with (list_head of cur).
    Set cur to list_tail of cur.
  Done.
  Give back text_join of (list_reverse of parts).
Done.

To emit_program_bc with p as Prog returning Text.
  Let acc be empty list of Text.
  Set acc to list_prepend acc with "SFTBC 1".
  Let cur_f be p's functions.
  While not (list_empty of cur_f).
    Let fn be list_head of cur_f.
    Set acc to list_prepend acc with ("FN " joined_with (fn's name)).
    Let cur_p be fn's params.
    While not (list_empty of cur_p).
      Let pd be list_head of cur_p.
      Set acc to list_prepend acc with ("P " joined_with (pd's name)).
      Set cur_p to list_tail of cur_p.
    Done.
    Set acc to list_prepend acc with "DO".
    Set acc to call emit_stmts with (fn's body) and acc.
    Set acc to list_prepend acc with "END".
    Set cur_f to list_tail of cur_f.
  Done.
  Set acc to list_prepend acc with "HALT".
  Give back call join_lines_nl with (list_reverse of acc).
Done.

To main returning Count.
  Let src be read_source.
  Let lr be call lex_source with src.
  Check lr.
    When LexErr with em.
      Say ("COMPILE ERROR: " joined_with em).
      Give back 2.
    When LexOk with toks.
      Let pr be call parse_program with toks.
      Check pr.
        When ProgErr with em2.
          Say ("COMPILE ERROR: " joined_with em2).
          Give back 2.
        When ProgOk with ast.
          Let cr be call check_program with ast.
          Check cr.
            When ProgErr with em3.
              Say ("COMPILE ERROR: " joined_with em3).
              Give back 2.
            When ProgOk with checked_prog.
              Let bc be call emit_program_bc with checked_prog.
              Say bc.
              Give back 1.
          Done.
      Done.
  Done.
Done.
