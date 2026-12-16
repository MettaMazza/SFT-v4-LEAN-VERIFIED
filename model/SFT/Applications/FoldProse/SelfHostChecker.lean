import SFT.Applications.FoldProse.SelfHostBackend

/-!
# FoldProse Layer 12h: Self-Hosted Compiler Normalizer & Static Checker Equivalence (`SelfHostChecker`)

Proves with **zero axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`)
that Stage 4 of the self-hosted FoldProse compiler (`normalize_program`, `check_program`, and all
38 supporting lookup, resolution, and typing functions) produces the **exact** same normalized AST
as `Checker.checkProgram` across ALL accepted FoldProse programs!
-/

namespace SFT.Applications.FoldProse.SelfHostChecker

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Lexer
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.CheckerSoundness
open SFT.Applications.FoldProse.SelfHostCompiler
open SFT.Applications.FoldProse.SelfHostCore
open SFT.Applications.FoldProse.SelfHostBackend

/-! ### 1. `lookupFn` Receipts & Utility Helpers -/

private theorem lk_str_in_list : lookupFn selfHostFns "str_in_list" = some fn_str_in_list := lkFn_str_in_list
private theorem lk_check_unique_strs : lookupFn selfHostFns "check_unique_strs" = some fn_check_unique_strs := lkFn_check_unique_strs
private theorem lk_check_disjoint_strs : lookupFn selfHostFns "check_disjoint_strs" = some fn_check_disjoint_strs := lkFn_check_disjoint_strs
private theorem lk_lookup_record : lookupFn selfHostFns "lookup_record" = some fn_lookup_record := lkFn_lookup_record
private theorem lk_lookup_choice : lookupFn selfHostFns "lookup_choice" = some fn_lookup_choice := lkFn_lookup_choice
private theorem lk_lookup_variant : lookupFn selfHostFns "lookup_variant" = some fn_lookup_variant := lkFn_lookup_variant
private theorem lk_lookup_fn : lookupFn selfHostFns "lookup_fn" = some fn_lookup_fn := lkFn_lookup_fn
private theorem lk_lookup_field_decl : lookupFn selfHostFns "lookup_field_decl" = some fn_lookup_field_decl := lkFn_lookup_field_decl
private theorem lk_lookup_env : lookupFn selfHostFns "lookup_env" = some fn_lookup_env := lkFn_lookup_env
private theorem lk_resolve_type : lookupFn selfHostFns "resolve_type" = some fn_resolve_type := lkFn_resolve_type
private theorem lk_resolve_field_decls : lookupFn selfHostFns "resolve_field_decls" = some fn_resolve_field_decls := lkFn_resolve_field_decls
private theorem lk_decl_names : lookupFn selfHostFns "decl_names" = some fn_decl_names := lkFn_decl_names
private theorem lk_resolve_records : lookupFn selfHostFns "resolve_records" = some fn_resolve_records := lkFn_resolve_records
private theorem lk_resolve_variants : lookupFn selfHostFns "resolve_variants" = some fn_resolve_variants := lkFn_resolve_variants
private theorem lk_variant_names : lookupFn selfHostFns "variant_names" = some fn_variant_names := lkFn_variant_names
private theorem lk_resolve_choices : lookupFn selfHostFns "resolve_choices" = some fn_resolve_choices := lkFn_resolve_choices
private theorem lk_norm_expr_list : lookupFn selfHostFns "norm_expr_list" = some fn_norm_expr_list := lkFn_norm_expr_list
private theorem lk_norm_field_exprs : lookupFn selfHostFns "norm_field_exprs" = some fn_norm_field_exprs := lkFn_norm_field_exprs
private theorem lk_norm_expr : lookupFn selfHostFns "norm_expr" = some fn_norm_expr := lkFn_norm_expr
private theorem lk_norm_stmts : lookupFn selfHostFns "norm_stmts" = some fn_norm_stmts := lkFn_norm_stmts
private theorem lk_norm_arms : lookupFn selfHostFns "norm_arms" = some fn_norm_arms := lkFn_norm_arms
private theorem lk_norm_stmt : lookupFn selfHostFns "norm_stmt" = some fn_norm_stmt := lkFn_norm_stmt
private theorem lk_norm_fns : lookupFn selfHostFns "norm_fns" = some fn_norm_fns := lkFn_norm_fns
private theorem lk_rec_names : lookupFn selfHostFns "rec_names" = some fn_rec_names := lkFn_rec_names
private theorem lk_choice_names : lookupFn selfHostFns "choice_names" = some fn_choice_names := lkFn_choice_names
private theorem lk_fn_names : lookupFn selfHostFns "fn_names" = some fn_fn_names := lkFn_fn_names
private theorem lk_normalize_program : lookupFn selfHostFns "normalize_program" = some fn_normalize_program := lkFn_normalize_program
private theorem lk_check_unop : lookupFn selfHostFns "check_unop" = some fn_check_unop := lkFn_check_unop
private theorem lk_check_binop : lookupFn selfHostFns "check_binop" = some fn_check_binop := lkFn_check_binop
private theorem lk_check_arg_types : lookupFn selfHostFns "check_arg_types" = some fn_check_arg_types := lkFn_check_arg_types
private theorem lk_check_record_fields : lookupFn selfHostFns "check_record_fields" = some fn_check_record_fields := lkFn_check_record_fields
private theorem lk_check_expr : lookupFn selfHostFns "check_expr" = some fn_check_expr := lkFn_check_expr
private theorem lk_arm_names : lookupFn selfHostFns "arm_names" = some fn_arm_names := lkFn_arm_names
private theorem lk_check_all_variants_covered : lookupFn selfHostFns "check_all_variants_covered" = some fn_check_all_variants_covered := lkFn_check_all_variants_covered
private theorem lk_bind_arm_payload : lookupFn selfHostFns "bind_arm_payload" = some fn_bind_arm_payload := lkFn_bind_arm_payload
private theorem lk_check_stmts : lookupFn selfHostFns "check_stmts" = some fn_check_stmts := lkFn_check_stmts
private theorem lk_check_stmt : lookupFn selfHostFns "check_stmt" = some fn_check_stmt := lkFn_check_stmt
private theorem lk_params_to_env : lookupFn selfHostFns "params_to_env" = some fn_params_to_env := lkFn_params_to_env
private theorem lk_check_program : lookupFn selfHostFns "check_program" = some fn_check_program := lkFn_check_program

private theorem ftypeBeq_refl_chk : ∀ (t : FType), ftypeBeq t t = true
  | .tCount => rfl | .tPart => rfl | .tRatio => rfl | .tScalar => rfl | .tBool => rfl | .tText => rfl
  | .tList i => ftypeBeq_refl_chk i
  | .tRecord n => strEq_refl_val n
  | .tChoice n => strEq_refl_val n

/-! ### 2. `normalizeProgram` Preserves `ProgNoNul` -/

mutual
  theorem resolveExpr_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (e e' : Expr), resolveExpr recs chs e = Except.ok e' → ExprNoNul e → ExprNoNul e'
    | .eCount _, _, h, _ => by cases h; trivial
    | .ePart _, _, h, _ => by cases h; trivial
    | .eRatio _, _, h, _ => by cases h; trivial
    | .eEmptyOne, _, h, _ => by cases h; trivial
    | .eBool _, _, h, _ => by cases h; trivial
    | .eText _, _, h, hnn => by cases h; exact hnn
    | .eEmptyList ty, _, h, _ => by
      change (match resolveType recs chs ty with | Except.error e => Except.error e | Except.ok t' => Except.ok (Expr.eEmptyList t')) = _ at h
      cases ht : resolveType recs chs ty with
      | error _ => rw [ht] at h; cases h
      | ok _ => rw [ht] at h; cases h; trivial
    | .eVar _, _, h, _ => by cases h; trivial
    | .eUn _ a, _, h, hnn => by
      change (match resolveExpr recs chs a with | Except.error e => Except.error e | Except.ok a' => Except.ok (Expr.eUn _ a')) = _ at h
      cases ha : resolveExpr recs chs a with
      | error _ => rw [ha] at h; cases h
      | ok a' => rw [ha] at h; cases h; exact resolveExpr_preserves_noNul recs chs a a' ha hnn
    | .eBin _ l r, _, h, hnn => by
      change (match resolveExpr recs chs l with | Except.error e => Except.error e | Except.ok l' => match resolveExpr recs chs r with | Except.error e => Except.error e | Except.ok r' => Except.ok (Expr.eBin _ l' r')) = _ at h
      cases hl : resolveExpr recs chs l with
      | error _ => rw [hl] at h; cases h
      | ok l' =>
        rw [hl] at h
        cases hr : resolveExpr recs chs r with
        | error _ => rw [hr] at h; cases h
        | ok r' => rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs l l' hl hnn.1, resolveExpr_preserves_noNul recs chs r r' hr hnn.2⟩
    | .eListSet x p v, _, h, hnn => by
      change (match resolveExpr recs chs x with | Except.error e => Except.error e | Except.ok x' => match resolveExpr recs chs p with | Except.error e => Except.error e | Except.ok p' => match resolveExpr recs chs v with | Except.error e => Except.error e | Except.ok v' => Except.ok (Expr.eListSet x' p' v')) = _ at h
      cases h1 : resolveExpr recs chs x with
      | error _ => rw [h1] at h; cases h
      | ok x' =>
        rw [h1] at h
        cases h2 : resolveExpr recs chs p with
        | error _ => rw [h2] at h; cases h
        | ok p' =>
          rw [h2] at h
          cases h3 : resolveExpr recs chs v with
          | error _ => rw [h3] at h; cases h
          | ok v' => rw [h3] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs x x' h1 hnn.1, resolveExpr_preserves_noNul recs chs p p' h2 hnn.2.1, resolveExpr_preserves_noNul recs chs v v' h3 hnn.2.2⟩
    | .eTextSlice t s l, _, h, hnn => by
      change (match resolveExpr recs chs t with | Except.error e => Except.error e | Except.ok t' => match resolveExpr recs chs s with | Except.error e => Except.error e | Except.ok s' => match resolveExpr recs chs l with | Except.error e => Except.error e | Except.ok l' => Except.ok (Expr.eTextSlice t' s' l')) = _ at h
      cases h1 : resolveExpr recs chs t with
      | error _ => rw [h1] at h; cases h
      | ok t' =>
        rw [h1] at h
        cases h2 : resolveExpr recs chs s with
        | error _ => rw [h2] at h; cases h
        | ok s' =>
          rw [h2] at h
          cases h3 : resolveExpr recs chs l with
          | error _ => rw [h3] at h; cases h
          | ok l' => rw [h3] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs t t' h1 hnn.1, resolveExpr_preserves_noNul recs chs s s' h2 hnn.2.1, resolveExpr_preserves_noNul recs chs l l' h3 hnn.2.2⟩
    | .eRecord _ fs, _, h, hnn => by
      change (match resolveFieldExprs recs chs fs with | Except.error e => Except.error e | Except.ok fs' => Except.ok (Expr.eRecord _ fs')) = _ at h
      cases hf : resolveFieldExprs recs chs fs with
      | error _ => rw [hf] at h; cases h
      | ok fs' => rw [hf] at h; cases h; exact resolveFieldExprs_preserves_noNul recs chs fs fs' hf hnn
    | .eField t _, _, h, hnn => by
      change (match resolveExpr recs chs t with | Except.error e => Except.error e | Except.ok t' => Except.ok (Expr.eField t' _)) = _ at h
      cases ht : resolveExpr recs chs t with
      | error _ => rw [ht] at h; cases h
      | ok t' => rw [ht] at h; cases h; exact resolveExpr_preserves_noNul recs chs t t' ht hnn
    | .eChoice _ _ args, _, h, hnn => by
      change (match resolveExprList recs chs args with | Except.error e => Except.error e | Except.ok a' => Except.ok (Expr.eChoice _ _ a')) = _ at h
      cases ha : resolveExprList recs chs args with
      | error _ => rw [ha] at h; cases h
      | ok a' => rw [ha] at h; cases h; exact resolveExprList_preserves_noNul recs chs args a' ha hnn
    | .eCall _ args, _, h, hnn => by
      change (match resolveExprList recs chs args with | Except.error e => Except.error e | Except.ok a' => Except.ok (Expr.eCall _ a')) = _ at h
      cases ha : resolveExprList recs chs args with
      | error _ => rw [ha] at h; cases h
      | ok a' => rw [ha] at h; cases h; exact resolveExprList_preserves_noNul recs chs args a' ha hnn
    | .eReadLine, _, h, _ => by cases h; trivial
    | .eReadSource, _, h, _ => by cases h; trivial

  theorem resolveFieldExprs_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (fs fs' : List (String × Expr)), resolveFieldExprs recs chs fs = Except.ok fs' → FieldExprsNoNul fs → FieldExprsNoNul fs'
    | [], _, h, _ => by cases h; trivial
    | (_, e) :: rest, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveFieldExprs recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok ((_, e') :: r')) = _ at h
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at h; cases h
      | ok e' =>
        rw [he] at h
        cases hr : resolveFieldExprs recs chs rest with
        | error _ => rw [hr] at h; cases h
        | ok r' => rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs e e' he hnn.1, resolveFieldExprs_preserves_noNul recs chs rest r' hr hnn.2⟩

  theorem resolveExprList_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (es es' : List Expr), resolveExprList recs chs es = Except.ok es' → ExprListNoNul es → ExprListNoNul es'
    | [], _, h, _ => by cases h; trivial
    | e :: rest, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveExprList recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok (e' :: r')) = _ at h
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at h; cases h
      | ok e' =>
        rw [he] at h
        cases hr : resolveExprList recs chs rest with
        | error _ => rw [hr] at h; cases h
        | ok r' => rw [hr] at h; cases h; exact ⟨resolveExpr_preserves_noNul recs chs e e' he hnn.1, resolveExprList_preserves_noNul recs chs rest r' hr hnn.2⟩
end

mutual
  theorem resolveStmt_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (s s' : Stmt), resolveStmt recs chs s = Except.ok s' → StmtNoNul s → StmtNoNul s'
    | .sLet _ e, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sLet _ e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' he hnn
    | .sSet _ e, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sSet _ e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' he hnn
    | .sSay e, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sSay e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' he hnn
    | .sReturn e, _, h, hnn => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (Stmt.sReturn e')) = _ at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' => rw [he] at h; cases h; exact resolveExpr_preserves_noNul recs chs e e' he hnn
    | .sIf c tb eb, _, h, hnn => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs tb with | Except.error err => Except.error err | Except.ok tb' => match resolveStmts recs chs eb with | Except.error err => Except.error err | Except.ok eb' => Except.ok (Stmt.sIf c' tb' eb')) = _ at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h
        cases ht : resolveStmts recs chs tb with | error _ => rw [ht] at h; cases h | ok tb' =>
          rw [ht] at h
          cases he : resolveStmts recs chs eb with | error _ => rw [he] at h; cases h | ok eb' =>
            rw [he] at h; cases h
            exact ⟨resolveExpr_preserves_noNul recs chs c c' hc hnn.1, resolveStmts_preserves_noNul recs chs tb tb' ht hnn.2.1, resolveStmts_preserves_noNul recs chs eb eb' he hnn.2.2⟩
    | .sWhile c b, _, h, hnn => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs b with | Except.error err => Except.error err | Except.ok b' => Except.ok (Stmt.sWhile c' b')) = _ at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h
        cases hb : resolveStmts recs chs b with | error _ => rw [hb] at h; cases h | ok b' =>
          rw [hb] at h; cases h
          exact ⟨resolveExpr_preserves_noNul recs chs c c' hc hnn.1, resolveStmts_preserves_noNul recs chs b b' hb hnn.2⟩
    | .sCheck sc arms, _, h, hnn => by
      change (match resolveExpr recs chs sc with | Except.error err => Except.error err | Except.ok s' => match resolveCheckArms recs chs arms with | Except.error err => Except.error err | Except.ok a' => Except.ok (Stmt.sCheck s' a')) = _ at h
      cases hs : resolveExpr recs chs sc with | error _ => rw [hs] at h; cases h | ok s' =>
        rw [hs] at h
        cases ha : resolveCheckArms recs chs arms with | error _ => rw [ha] at h; cases h | ok a' =>
          rw [ha] at h; cases h
          exact ⟨resolveExpr_preserves_noNul recs chs sc s' hs hnn.1, resolveCheckArms_preserves_noNul recs chs arms a' ha hnn.2⟩

  theorem resolveStmts_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (ss ss' : List Stmt), resolveStmts recs chs ss = Except.ok ss' → StmtsNoNul ss → StmtsNoNul ss'
    | [], _, h, _ => by cases h; trivial
    | s :: rest, _, h, hnn => by
      change (match resolveStmt recs chs s with | Except.error err => Except.error err | Except.ok s' => match resolveStmts recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok (s' :: r')) = _ at h
      cases hs : resolveStmt recs chs s with | error _ => rw [hs] at h; cases h | ok s' =>
        rw [hs] at h
        cases hr : resolveStmts recs chs rest with | error _ => rw [hr] at h; cases h | ok r' =>
          rw [hr] at h; cases h; exact ⟨resolveStmt_preserves_noNul recs chs s s' hs hnn.1, resolveStmts_preserves_noNul recs chs rest r' hr hnn.2⟩

  theorem resolveCheckArms_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (arms arms' : List (String × List String × List Stmt)),
        resolveCheckArms recs chs arms = Except.ok arms' → CheckArmsNoNul arms → CheckArmsNoNul arms'
    | [], _, h, _ => by cases h; trivial
    | (_, _, bd) :: rest, _, h, hnn => by
      change (match resolveStmts recs chs bd with | Except.error err => Except.error err | Except.ok bd' => match resolveCheckArms recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok ((_, _, bd') :: r')) = _ at h
      cases hb : resolveStmts recs chs bd with | error _ => rw [hb] at h; cases h | ok bd' =>
        rw [hb] at h
        cases hr : resolveCheckArms recs chs rest with | error _ => rw [hr] at h; cases h | ok r' =>
          rw [hr] at h; cases h; exact ⟨resolveStmts_preserves_noNul recs chs bd bd' hb hnn.1, resolveCheckArms_preserves_noNul recs chs rest r' hr hnn.2⟩
end

theorem resolveFnDefs_preserves_noNul (recs : List RecordDef) (chs : List ChoiceDef) :
    ∀ (fns fns' : List FnDef), resolveFnDefs recs chs fns = Except.ok fns' → FnsNoNul fns → FnsNoNul fns'
  | [], _, h, _ => by cases h; trivial
  | f :: rest, _, h, hnn => by
    change (match resolveFnDef recs chs f with | Except.error err => Except.error err | Except.ok f' => match resolveFnDefs recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok (f' :: r')) = _ at h
    cases hf : resolveFnDef recs chs f with | error _ => rw [hf] at h; cases h | ok f' =>
      rw [hf] at h
      cases hr : resolveFnDefs recs chs rest with | error _ => rw [hr] at h; cases h | ok r' =>
        rw [hr] at h; cases h
        unfold resolveFnDef at hf
        cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with | error _ => rw [hu] at hf; cases hf | ok _ =>
          rw [hu] at hf; dsimp only at hf
          cases hp : resolveTypedPairs recs chs f.params with | error _ => rw [hp] at hf; cases hf | ok _ =>
            rw [hp] at hf; dsimp only at hf
            cases hrt : resolveType recs chs f.retType with | error _ => rw [hrt] at hf; cases hf | ok _ =>
              rw [hrt] at hf; dsimp only at hf
              cases hbd : resolveStmts recs chs f.body with | error _ => rw [hbd] at hf; cases hf | ok bd' =>
                rw [hbd] at hf; cases hf
                exact ⟨resolveStmts_preserves_noNul recs chs f.body bd' hbd hnn.1, resolveFnDefs_preserves_noNul recs chs rest r' hr hnn.2⟩

theorem checkProgram_preserves_noNul (p p' : Program) (hchk : checkProgram p = Except.ok p') (hnn : ProgNoNul p) :
    ProgNoNul p' := by
  unfold checkProgram at hchk
  cases hnorm : normalizeProgram p with
  | error _ => rw [hnorm] at hchk; cases hchk
  | ok pn =>
    rw [hnorm] at hchk; dsimp only at hchk
    cases hmain : lookupFnSig (programFnSigs pn) "main" with | none => rw [hmain] at hchk; cases hchk | some ms =>
      rw [hmain] at hchk; dsimp only at hchk
      cases hmp : ms.params with | cons _ _ => rw [hmp] at hchk; cases hchk | nil =>
        rw [hmp] at hchk; dsimp only at hchk
        cases hfc : checkFnDefs pn.records pn.choices (programFnSigs pn) pn.functions with
        | error _ => rw [hfc] at hchk; cases hchk
        | ok _ =>
          rw [hfc] at hchk; cases hchk
          unfold normalizeProgram at hnorm; dsimp only at hnorm
          cases h1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] with | error _ => rw [h1] at hnorm; cases hnorm | ok _ =>
            rw [h1] at hnorm; dsimp only at hnorm
            cases h2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] with | error _ => rw [h2] at hnorm; cases hnorm | ok _ =>
              rw [h2] at hnorm; dsimp only at hnorm
              cases h3 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) with | error _ => rw [h3] at hnorm; cases hnorm | ok _ =>
                rw [h3] at hnorm; dsimp only at hnorm
                cases h4 : checkUniqueNames "function" (p.functions.map FnDef.name) [] with | error _ => rw [h4] at hnorm; cases hnorm | ok _ =>
                  rw [h4] at hnorm; dsimp only at hnorm
                  cases h5 : resolveRecordDefs p.records p.choices p.records with | error _ => rw [h5] at hnorm; cases hnorm | ok recs' =>
                    rw [h5] at hnorm; dsimp only at hnorm
                    cases h6 : resolveChoiceDefs recs' p.choices p.choices with | error _ => rw [h6] at hnorm; cases hnorm | ok chs' =>
                      rw [h6] at hnorm; dsimp only at hnorm
                      cases h7 : resolveFnDefs recs' chs' p.functions with | error _ => rw [h7] at hnorm; cases hnorm | ok fns' =>
                        rw [h7] at hnorm; cases hnorm
                        exact resolveFnDefs_preserves_noNul recs' chs' p.functions fns' h7 hnn

/-! ### 3. Pure Lookup & List Helper Equivalences -/

private theorem list_reverse_reverse_sh {α : Type} : ∀ (xs : List α), xs.reverse.reverse = xs
  | [] => rfl
  | x :: xs => by rw [list_reverse_cons, list_reverse_append, list_reverse_reverse_sh xs]; rfl

private theorem evStmts_single_next {env io s env1 io1} (h : EvStmt env io s (.next env1 io1)) :
    EvStmts env io [s] (.next env1 io1) :=
  evStmts_cons_next h (evStmts_nil env1 io1)

private theorem ev_str_in_list_loop (io : IOState) (target : String) (xs0 : List String) :
    ∀ (xs : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sIf (.eBin .bEq (.eUn .uListHead (.eVar "cur")) (.eVar "target")) [.sReturn (.eBool true)] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (xs.map .vText)), ("xs", .vList (xs0.map .vText)), ("target", .vText target)] io
        (if listContainsStr target xs then .ret (.vBool true) io
         else .next [("cur", .vList []), ("xs", .vList (xs0.map .vText)), ("target", .vText target)] io) := by
  intro xs
  induction xs with
  | nil => exact evWhile_false (evExpr_pure rfl)
  | cons x rest ih =>
    change EvWhile _ _ _ io (if (if strEq x target = true then true else listContainsStr target rest) = true then _ else _)
    apply bool_cases_sh (strEq x target)
    · intro ht
      rw [ht, ite_true_sh, ite_true_sh]
      exact evWhile_true_ret (evExpr_pure rfl) (evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq x target), io) = _; rw [ht])) (evStmts_pure rfl)))
    · intro hf
      rw [hf, ite_false_sh]
      apply evWhile_true_next (evExpr_pure rfl)
      · exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq x target), io) = _; rw [hf])) (evStmts_pure rfl)
      · exact ih

theorem ev_str_in_list (target : String) (xs : List String) :
    EvPureCall "str_in_list" [.vText target, .vList (xs.map .vText)] (.vBool (listContainsStr target xs)) := by
  intro io
  refine evCall_of_body lk_str_in_list rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_str_in_list_loop io target xs xs
  cases h : listContainsStr target xs with
  | true =>
    rw [h, ite_true_sh] at hw
    exact evStmts_cons_ret (evStmt_while hw)
  | false =>
    rw [h, ite_false_sh] at hw
    exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

private theorem ev_check_unique_loop (io : IOState) (kind : String) (xs0 : List String) :
    ∀ (xs seen : List String), checkUniqueNames kind xs seen = Except.ok () →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "hd" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eCall "str_in_list" [.eVar "hd", .eVar "seen"])
           [.sReturn (.eChoice "UnitRes" "UnitErr" [.eBin .bJoin (.eText "duplicate ") (.eBin .bJoin (.eVar "kind") (.eBin .bJoin (.eText " name: ") (.eVar "hd")))])] [],
         .sSet "seen" (.eBin .bListPrepend (.eVar "seen") (.eVar "hd")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (xs.map .vText)), ("seen", .vList (seen.map .vText)),
         ("xs", .vList (xs0.map .vText)), ("kind", .vText kind)] io
        (.next [("cur", .vList []), ("seen", .vList ((xs.reverse ++ seen).map .vText)),
                ("xs", .vList (xs0.map .vText)), ("kind", .vText kind)] io) := by
  intro xs
  induction xs with
  | nil =>
    intro seen _
    exact evWhile_false (evExpr_pure rfl)
  | cons x rest ih =>
    intro seen hok
    change (if listContainsStr x seen = true then _ else checkUniqueNames kind rest (x :: seen)) = Except.ok () at hok
    apply bool_cases_sh (listContainsStr x seen)
    · intro ht; rw [ht, ite_true_sh] at hok; cases hok
    · intro hf
      rw [hf, ite_false_sh] at hok
      have hin := ev_str_in_list x seen io
      rw [hf] at hin
      apply evWhile_true_next (evExpr_pure rfl)
      · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_if_false_next (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hin) (evStmts_nil _ _)) ?_
        rw [envTrim_same]
        exact evStmts_pure rfl
      · have hstep := ih (x :: seen) hok
        dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
        exact hstep

theorem ev_check_unique_strs (kind : String) (xs : List String) (hok : checkUniqueNames kind xs [] = Except.ok ()) :
    EvPureCall "check_unique_strs" [.vText kind, .vList (xs.map .vText)] (.vChoice "UnitRes" "UnitOk" []) := by
  intro io
  refine evCall_of_body lk_check_unique_strs rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_check_unique_loop io kind xs xs [] hok)) ?_
  exact evStmts_pure rfl

private theorem ev_check_disjoint_loop (io : IOState) (xs0 ys : List String) :
    ∀ (xs : List String), checkDisjointNames xs ys = Except.ok () →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "hd" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eCall "str_in_list" [.eVar "hd", .eVar "ys"])
           [.sReturn (.eChoice "UnitRes" "UnitErr" [.eBin .bJoin (.eText "type name declared as both Record and Choice: ") (.eVar "hd")])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (xs.map .vText)), ("ys", .vList (ys.map .vText)), ("xs", .vList (xs0.map .vText))] io
        (.next [("cur", .vList []), ("ys", .vList (ys.map .vText)), ("xs", .vList (xs0.map .vText))] io) := by
  intro xs
  induction xs with
  | nil => intro _; exact evWhile_false (evExpr_pure rfl)
  | cons x rest ih =>
    intro hok
    change (if listContainsStr x ys = true then _ else checkDisjointNames rest ys) = Except.ok () at hok
    apply bool_cases_sh (listContainsStr x ys)
    · intro ht; rw [ht, ite_true_sh] at hok; cases hok
    · intro hf
      rw [hf, ite_false_sh] at hok
      have hin := ev_str_in_list x ys io
      rw [hf] at hin
      apply evWhile_true_next (evExpr_pure rfl)
      · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        refine evStmts_cons_next (evStmt_if_false_next (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hin) (evStmts_nil _ _)) ?_
        rw [envTrim_same]
        exact evStmts_pure rfl
      · exact ih hok

theorem ev_check_disjoint_strs (xs ys : List String) (hok : checkDisjointNames xs ys = Except.ok ()) :
    EvPureCall "check_disjoint_strs" [.vList (xs.map .vText), .vList (ys.map .vText)] (.vChoice "UnitRes" "UnitOk" []) := by
  intro io
  refine evCall_of_body lk_check_disjoint_strs rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_while (ev_check_disjoint_loop io xs ys xs hok)) ?_
  exact evStmts_pure rfl

theorem ev_lookup_record (recs : List RecordDef) (rname : String) :
    EvPureCall "lookup_record" [.vList (recs.map encRecordDef), .vText rname]
      (match lookupRecord recs rname with
       | some r => .vChoice "OptRecord" "SomeRecord" [encRecordDef r]
       | none => .vChoice "OptRecord" "NoRecord" []) := by
  intro io
  refine evCall_of_body lk_lookup_record rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List RecordDef),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "r" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "r") "name") (.eVar "rname"))
           [.sReturn (.eChoice "OptRecord" "SomeRecord" [.eVar "r"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encRecordDef)), ("rname", .vText rname), ("recs", .vList (recs.map encRecordDef))] io
        (match lookupRecord cur rname with
         | some r => .ret (.vChoice "OptRecord" "SomeRecord" [encRecordDef r]) io
         | none => .next [("cur", .vList []), ("rname", .vText rname), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons r rest ih =>
      change EvWhile _ _ _ io (match (if strEq r.name rname = true then some r else lookupRecord rest rname) with | some _ => _ | none => _)
      apply bool_cases_sh (strEq r.name rname)
      · intro ht
        rw [ht, ite_true_sh]
        refine evWhile_true_ret (evExpr_pure rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq r.name rname), io) = _; rw [ht])) (evStmts_pure rfl))
      · intro hf
        rw [hf, ite_false_sh]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq r.name rname), io) = _; rw [hf])) (evStmts_pure rfl)
        · exact ih
  have hw := hloop recs
  cases h : lookupRecord recs rname with
  | some r => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem ev_lookup_choice (chs : List ChoiceDef) (cname : String) :
    EvPureCall "lookup_choice" [.vList (chs.map encChoiceDef), .vText cname]
      (match lookupChoice chs cname with
       | some c => .vChoice "OptChoice" "SomeChoice" [encChoiceDef c]
       | none => .vChoice "OptChoice" "NoChoice" []) := by
  intro io
  refine evCall_of_body lk_lookup_choice rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List ChoiceDef),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "c" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "c") "name") (.eVar "cname"))
           [.sReturn (.eChoice "OptChoice" "SomeChoice" [.eVar "c"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encChoiceDef)), ("cname", .vText cname), ("chs", .vList (chs.map encChoiceDef))] io
        (match lookupChoice cur cname with
         | some c => .ret (.vChoice "OptChoice" "SomeChoice" [encChoiceDef c]) io
         | none => .next [("cur", .vList []), ("cname", .vText cname), ("chs", .vList (chs.map encChoiceDef))] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons c rest ih =>
      change EvWhile _ _ _ io (match (if strEq c.name cname = true then some c else lookupChoice rest cname) with | some _ => _ | none => _)
      apply bool_cases_sh (strEq c.name cname)
      · intro ht
        rw [ht, ite_true_sh]
        refine evWhile_true_ret (evExpr_pure rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq c.name cname), io) = _; rw [ht])) (evStmts_pure rfl))
      · intro hf
        rw [hf, ite_false_sh]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq c.name cname), io) = _; rw [hf])) (evStmts_pure rfl)
        · exact ih
  have hw := hloop chs
  cases h : lookupChoice chs cname with
  | some c => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem ev_lookup_variant (vs : List VariantDef) (vname : String) :
    EvPureCall "lookup_variant" [.vList (vs.map encVariantDef), .vText vname]
      (match lookupVariant vs vname with
       | some v => .vChoice "OptVariant" "SomeVariant" [encVariantDef v]
       | none => .vChoice "OptVariant" "NoVariant" []) := by
  intro io
  refine evCall_of_body lk_lookup_variant rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List VariantDef),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "v" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "v") "name") (.eVar "vname"))
           [.sReturn (.eChoice "OptVariant" "SomeVariant" [.eVar "v"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encVariantDef)), ("vname", .vText vname), ("vars", .vList (vs.map encVariantDef))] io
        (match lookupVariant cur vname with
         | some v => .ret (.vChoice "OptVariant" "SomeVariant" [encVariantDef v]) io
         | none => .next [("cur", .vList []), ("vname", .vText vname), ("vars", .vList (vs.map encVariantDef))] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons v rest ih =>
      change EvWhile _ _ _ io (match (if strEq v.name vname = true then some v else lookupVariant rest vname) with | some _ => _ | none => _)
      apply bool_cases_sh (strEq v.name vname)
      · intro ht
        rw [ht, ite_true_sh]
        refine evWhile_true_ret (evExpr_pure rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq v.name vname), io) = _; rw [ht])) (evStmts_pure rfl))
      · intro hf
        rw [hf, ite_false_sh]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq v.name vname), io) = _; rw [hf])) (evStmts_pure rfl)
        · exact ih
  have hw := hloop vs
  cases h : lookupVariant vs vname with
  | some v => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem ev_lookup_fn (fns : List FnDef) (fname : String) :
    EvPureCall "lookup_fn" [.vList (fns.map encFnDef), .vText fname]
      (match lookupFn fns fname with
       | some f => .vChoice "OptFn" "SomeFn" [encFnDef f]
       | none => .vChoice "OptFn" "NoFn" []) := by
  intro io
  refine evCall_of_body lk_lookup_fn rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List FnDef),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "f" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "f") "name") (.eVar "fname"))
           [.sReturn (.eChoice "OptFn" "SomeFn" [.eVar "f"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encFnDef)), ("fname", .vText fname), ("fns", .vList (fns.map encFnDef))] io
        (match lookupFn cur fname with
         | some f => .ret (.vChoice "OptFn" "SomeFn" [encFnDef f]) io
         | none => .next [("cur", .vList []), ("fname", .vText fname), ("fns", .vList (fns.map encFnDef))] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons f rest ih =>
      change EvWhile _ _ _ io (match (if strEq f.name fname = true then some f else lookupFn rest fname) with | some _ => _ | none => _)
      apply bool_cases_sh (strEq f.name fname)
      · intro ht
        rw [ht, ite_true_sh]
        refine evWhile_true_ret (evExpr_pure rfl) ?_
        refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
        exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq f.name fname), io) = _; rw [ht])) (evStmts_pure rfl))
      · intro hf
        rw [hf, ite_false_sh]
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq f.name fname), io) = _; rw [hf])) (evStmts_pure rfl)
        · exact ih
  have hw := hloop fns
  cases h : lookupFn fns fname with
  | some f => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem lookupFnSig_map_eq : ∀ (fns : List FnDef) (name : String),
    lookupFnSig (fns.map (fun f => ⟨f.name, f.params, f.retType⟩)) name =
      match lookupFn fns name with
      | none => none
      | some f => some ⟨f.name, f.params, f.retType⟩
  | [], _ => rfl
  | f :: rest, name => by
    change (if strEq f.name name = true then some ⟨f.name, f.params, f.retType⟩ else lookupFnSig (rest.map _) name) =
      match (if strEq f.name name = true then some f else lookupFn rest name) with | none => none | some g => some ⟨g.name, g.params, g.retType⟩
    apply bool_cases_sh (strEq f.name name)
    · intro ht; rw [ht, ite_true_sh, ite_true_sh]
    · intro hf; rw [hf, ite_false_sh, ite_false_sh]; exact lookupFnSig_map_eq rest name

theorem ev_lookup_field_decl (fds : List (String × FType)) (fname : String) :
    EvPureCall "lookup_field_decl" [encFieldDecls fds, .vText fname]
      (match lookupFieldType fds fname with
       | some ty => .vChoice "OptType" "SomeType" [encFType ty]
       | none => .vChoice "OptType" "NoType" []) := by
  intro io
  refine evCall_of_body lk_lookup_field_decl rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List (String × FType)),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "fd" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "fd") "name") (.eVar "fname"))
           [.sReturn (.eChoice "OptType" "SomeType" [.eField (.eVar "fd") "ty"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", encFieldDecls cur), ("fname", .vText fname), ("fds", encFieldDecls fds)] io
        (match lookupFieldType cur fname with
         | some ty => .ret (.vChoice "OptType" "SomeType" [encFType ty]) io
         | none => .next [("cur", .vList []), ("fname", .vText fname), ("fds", encFieldDecls fds)] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons p rest ih =>
      cases p with
      | mk k ty =>
        change EvWhile _ _ _ io (match (if strEq k fname = true then some ty else lookupFieldType rest fname) with | some _ => _ | none => _)
        apply bool_cases_sh (strEq k fname)
        · intro ht
          rw [ht, ite_true_sh]
          refine evWhile_true_ret (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq k fname), io) = _; rw [ht])) (evStmts_pure rfl))
        · intro hf
          rw [hf, ite_false_sh]
          apply evWhile_true_next (evExpr_pure rfl)
          · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq k fname), io) = _; rw [hf])) (evStmts_pure rfl)
          · exact ih
  have hw := hloop fds
  cases h : lookupFieldType fds fname with
  | some ty => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem ev_lookup_env (env : List (String × FType)) (vname : String) :
    EvPureCall "lookup_env" [encTypeEnv env, .vText vname]
      (match lookupVarType env vname with
       | some ty => .vChoice "OptType" "SomeType" [encFType ty]
       | none => .vChoice "OptType" "NoType" []) := by
  intro io
  refine evCall_of_body lk_lookup_env rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List (String × FType)),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "ent" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eBin .bEq (.eField (.eVar "ent") "name") (.eVar "vname"))
           [.sReturn (.eChoice "OptType" "SomeType" [.eField (.eVar "ent") "ty"])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", encTypeEnv cur), ("vname", .vText vname), ("env", encTypeEnv env)] io
        (match lookupVarType cur vname with
         | some ty => .ret (.vChoice "OptType" "SomeType" [encFType ty]) io
         | none => .next [("cur", .vList []), ("vname", .vText vname), ("env", encTypeEnv env)] io) := by
    intro cur
    induction cur with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons p rest ih =>
      cases p with
      | mk k ty =>
        change EvWhile _ _ _ io (match (if strEq k vname = true then some ty else lookupVarType rest vname) with | some _ => _ | none => _)
        apply bool_cases_sh (strEq k vname)
        · intro ht
          rw [ht, ite_true_sh]
          refine evWhile_true_ret (evExpr_pure rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq k vname), io) = _; rw [ht])) (evStmts_pure rfl))
        · intro hf
          rw [hf, ite_false_sh]
          apply evWhile_true_next (evExpr_pure rfl)
          · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            exact evStmts_skip_if (evExpr_pure (by change Except.ok (SFTVal.vBool (strEq k vname), io) = _; rw [hf])) (evStmts_pure rfl)
          · exact ih
  have hw := hloop env
  cases h : lookupVarType env vname with
  | some ty => rw [h] at hw; exact evStmts_cons_ret (evStmt_while hw)
  | none => rw [h] at hw; exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

theorem ev_decl_names (fds : List (String × FType)) :
    EvPureCall "decl_names" [encFieldDecls fds] (.vList ((fds.map Prod.fst).map .vText)) := by
  intro io
  refine evCall_of_body lk_decl_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List (String × FType)) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "name")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", encFieldDecls cur), ("acc", .vList (acc.map .vText)), ("fds", encFieldDecls fds)] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map Prod.fst).reverse ++ acc).map .vText)), ("fds", encFieldDecls fds)] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons p rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
      exact ih (p.1 :: acc)
  have hw := hloop fds []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_variant_names (vs : List VariantDef) :
    EvPureCall "variant_names" [.vList (vs.map encVariantDef)] (.vList ((vs.map VariantDef.name).map .vText)) := by
  intro io
  refine evCall_of_body lk_variant_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List VariantDef) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "name")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encVariantDef)), ("acc", .vList (acc.map .vText)), ("vs", .vList (vs.map encVariantDef))] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map VariantDef.name).reverse ++ acc).map .vText)), ("vs", .vList (vs.map encVariantDef))] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons v rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
      exact ih (v.name :: acc)
  have hw := hloop vs []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_rec_names (recs : List RecordDef) :
    EvPureCall "rec_names" [.vList (recs.map encRecordDef)] (.vList ((recs.map RecordDef.name).map .vText)) := by
  intro io
  refine evCall_of_body lk_rec_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List RecordDef) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "name")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encRecordDef)), ("acc", .vList (acc.map .vText)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map RecordDef.name).reverse ++ acc).map .vText)), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons r rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
      exact ih (r.name :: acc)
  have hw := hloop recs []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_choice_names (chs : List ChoiceDef) :
    EvPureCall "choice_names" [.vList (chs.map encChoiceDef)] (.vList ((chs.map ChoiceDef.name).map .vText)) := by
  intro io
  refine evCall_of_body lk_choice_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List ChoiceDef) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "name")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encChoiceDef)), ("acc", .vList (acc.map .vText)), ("chs", .vList (chs.map encChoiceDef))] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map ChoiceDef.name).reverse ++ acc).map .vText)), ("chs", .vList (chs.map encChoiceDef))] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons c rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
      exact ih (c.name :: acc)
  have hw := hloop chs []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_fn_names (fns : List FnDef) :
    EvPureCall "fn_names" [.vList (fns.map encFnDef)] (.vList ((fns.map FnDef.name).map .vText)) := by
  intro io
  refine evCall_of_body lk_fn_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List FnDef) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "name")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encFnDef)), ("acc", .vList (acc.map .vText)), ("fns", .vList (fns.map encFnDef))] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map FnDef.name).reverse ++ acc).map .vText)), ("fns", .vList (fns.map encFnDef))] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons f rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
      exact ih (f.name :: acc)
  have hw := hloop fns []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_arm_names (arms : List (String × List String × List Stmt)) :
    EvPureCall "arm_names" [.vList (encCheckArms arms)] (.vList ((arms.map Prod.fst).map .vText)) := by
  intro io
  refine evCall_of_body lk_arm_names rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List (String × List String × List Stmt)) (acc : List String),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eField (.eUn .uListHead (.eVar "cur")) "variant")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (encCheckArms cur)), ("acc", .vList (acc.map .vText)), ("arms", .vList (encCheckArms arms))] io
        (.next [("cur", .vList []), ("acc", .vList (((cur.map Prod.fst).reverse ++ acc).map .vText)), ("arms", .vList (encCheckArms arms))] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons a rest ih =>
      intro acc
      cases a with
      | mk vn p =>
        cases p with
        | mk bs bd =>
          refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
          dsimp only [List.map]; rw [list_reverse_cons, list_append_assoc]
          exact ih (vn :: acc)
  have hw := hloop arms []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse SFTVal.vText, list_reverse_reverse_sh]))))

theorem ev_params_to_env (ps : List (String × FType)) :
    EvPureCall "params_to_env" [encFieldDecls ps] (encTypeEnv ps) := by
  intro io
  refine evCall_of_body lk_params_to_env rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur acc : List (String × FType)),
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "fd" (.eUn .uListHead (.eVar "cur")),
         .sLet "ent" (.eRecord "EnvEntry" [("name", .eField (.eVar "fd") "name"), ("ty", .eField (.eVar "fd") "ty")]),
         .sSet "acc" (.eBin .bListPrepend (.eVar "acc") (.eVar "ent")),
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", encFieldDecls cur), ("acc", encTypeEnv acc), ("ps", encFieldDecls ps)] io
        (.next [("cur", .vList []), ("acc", encTypeEnv (cur.reverse ++ acc)), ("ps", encFieldDecls ps)] io) := by
    intro cur
    induction cur with
    | nil => intro acc; exact evWhile_false (evExpr_pure rfl)
    | cons p rest ih =>
      intro acc
      refine evWhile_true_next (evExpr_pure rfl) (evStmts_pure rfl) ?_
      rw [list_reverse_cons, list_append_assoc]
      exact ih (p :: acc)
  have hw := hloop ps []
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encEnvEntry, list_reverse_reverse_sh]))))

theorem ev_check_all_variants_covered (cname : String) (anames : List String) (vs : List VariantDef)
    (hok : checkAllVariantsCovered cname anames vs = Except.ok ()) :
    EvPureCall "check_all_variants_covered" [.vText cname, .vList (anames.map .vText), .vList (vs.map encVariantDef)]
      (.vChoice "UnitRes" "UnitOk" []) := by
  intro io
  refine evCall_of_body lk_check_all_variants_covered rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur : List VariantDef), checkAllVariantsCovered cname anames cur = Except.ok () →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        [.sLet "v" (.eUn .uListHead (.eVar "cur")),
         .sIf (.eUn .uNot (.eCall "str_in_list" [.eField (.eVar "v") "name", .eVar "anames"]))
           [.sReturn (.eChoice "UnitRes" "UnitErr" [.eBin .bJoin (.eText "non-exhaustive Check on ") (.eBin .bJoin (.eVar "cname") (.eBin .bJoin (.eText ": missing variant ") (.eField (.eVar "v") "name")))])] [],
         .sSet "cur" (.eUn .uListTail (.eVar "cur"))]
        [("cur", .vList (cur.map encVariantDef)), ("vs", .vList (vs.map encVariantDef)),
         ("anames", .vList (anames.map .vText)), ("cname", .vText cname)] io
        (.next [("cur", .vList []), ("vs", .vList (vs.map encVariantDef)),
                ("anames", .vList (anames.map .vText)), ("cname", .vText cname)] io) := by
    intro cur
    induction cur with
    | nil => intro _; exact evWhile_false (evExpr_pure rfl)
    | cons v rest ih =>
      intro hc
      change (if listContainsStr v.name anames = true then checkAllVariantsCovered cname anames rest else _) = Except.ok () at hc
      apply bool_cases_sh (listContainsStr v.name anames)
      · intro ht
        rw [ht, ite_true_sh] at hc
        have hin := ev_str_in_list v.name anames io
        rw [ht] at hin
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          refine evStmts_cons_next (evStmt_if_false_next (evExpr_un (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hin) rfl) (evStmts_nil _ _)) ?_
          rw [envTrim_same]
          exact evStmts_pure rfl
        · exact ih hc
      · intro hf; rw [hf, ite_false_sh] at hc; cases hc
  exact evStmts_cons_next (evStmt_while (hloop vs hok)) (evStmts_pure rfl)

theorem ev_bind_arm_payload (env env' : List (String × FType)) (bs : List String) (ps : List (String × FType))
    (hok : bindVariantPayload env bs ps = Except.ok env') :
    EvPureCall "bind_arm_payload" [encTypeEnv env, .vList (bs.map .vText), encFieldDecls ps]
      (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env', .vBool false]) := by
  intro io
  refine evCall_of_body lk_bind_arm_payload rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (curB : List String) (curP curEnv : List (String × FType)),
      bindVariantPayload curEnv curB curP = Except.ok env' →
      EvWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_b"))) (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_p"))))
        (stmtWhileBody (nthStmt 3 fn_bind_arm_payload.body))
        [("cur_p", encFieldDecls curP), ("cur_b", .vList (curB.map .vText)), ("cur_env", encTypeEnv curEnv),
         ("payload", encFieldDecls ps), ("binders", .vList (bs.map .vText)), ("env", encTypeEnv env)] io
        (.next [("cur_p", .vList []), ("cur_b", .vList []), ("cur_env", encTypeEnv env'),
                ("payload", encFieldDecls ps), ("binders", .vList (bs.map .vText)), ("env", encTypeEnv env)] io) := by
    intro curB
    induction curB with
    | nil =>
      intro curP curEnv hb
      cases curP with
      | nil => cases hb; exact evWhile_false (evExpr_pure rfl)
      | cons _ _ => cases hb
    | cons b bs' ih =>
      intro curP curEnv hb
      cases curP with
      | nil => cases hb
      | cons fd ps' =>
        cases fd with
        | mk fn fty =>
          change (match lookupVarType curEnv b with | some _ => _ | none => bindVariantPayload ((b, fty) :: curEnv) bs' ps') = Except.ok env' at hb
          cases hlk : lookupVarType curEnv b with
          | some _ => rw [hlk] at hb; cases hb
          | none =>
            rw [hlk] at hb
            have hcall := ev_lookup_env curEnv b io
            rw [hlk] at hcall
            apply evWhile_true_next (evExpr_pure rfl)
            · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hcall)) ?_
              refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
              exact evStmts_nil _ _
            · exact ih ps' ((b, fty) :: curEnv) hb
  exact evStmts_cons_next (evStmt_while (hloop bs ps env hok)) (evStmts_pure rfl)

/-! ### 4. Normalizer Equivalences (`resolve_type` through `normalize_program`) -/

private def resolveTypeArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_resolve_type.body)

theorem ev_resolve_type (recs : List RecordDef) (chs : List ChoiceDef) :
    ∀ (t t' : FType), resolveType recs chs t = Except.ok t' →
      EvPureCall "resolve_type" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encFType t]
        (.vChoice "TyRes" "TyOk" [encFType t'])
  | .tCount, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tPart, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tRatio, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tScalar, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tBool, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tText, t', h => fun io => by cases h; exact evCall_of_body lk_resolve_type rfl (evStmts_pure rfl)
  | .tList inner, t', h => fun io => by
    change (match resolveType recs chs inner with | Except.error e => Except.error e | Except.ok i' => Except.ok (.tList i')) = Except.ok t' at h
    cases hi : resolveType recs chs inner with
    | error _ => rw [hi] at h; cases h
    | ok i' =>
      rw [hi] at h; cases h
      refine evCall_of_body lk_resolve_type rfl ?_
      change EvStmts [("t", .vChoice "FType" "TyList" [encFType inner]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        [.sCheck (.eVar "t") resolveTypeArms] _
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_type recs chs inner i' hi io))) ?_
      exact evStmts_pure rfl
  | .tRecord rname, t', h => fun io => by
    change (match lookupRecord recs rname with | some _ => Except.ok (.tRecord rname) | none => match lookupChoice chs rname with | some _ => Except.ok (.tChoice rname) | none => _) = Except.ok t' at h
    refine evCall_of_body lk_resolve_type rfl ?_
    change EvStmts [("t", .vChoice "FType" "TyRecord" [.vText rname]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
      [.sCheck (.eVar "t") resolveTypeArms] _
    refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
    have hlr := ev_lookup_record recs rname io
    cases hr : lookupRecord recs rname with
    | some r =>
      rw [hr] at h hlr; cases h
      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hlr)) ?_
      exact evStmts_pure rfl
    | none =>
      rw [hr] at h hlr
      cases hc : lookupChoice chs rname with
      | none => rw [hc] at h; cases h
      | some c =>
        rw [hc] at h; cases h
        have hlc := ev_lookup_choice chs rname io
        rw [hc] at hlc
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hlr)) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hlc)) ?_
        exact evStmts_pure rfl
  | .tChoice cname, t', h => fun io => by
    change (match lookupChoice chs cname with | some _ => Except.ok (.tChoice cname) | none => _) = Except.ok t' at h
    cases hc : lookupChoice chs cname with
    | none => rw [hc] at h; cases h
    | some c =>
      rw [hc] at h; cases h
      have hlc := ev_lookup_choice chs cname io
      rw [hc] at hlc
      refine evCall_of_body lk_resolve_type rfl ?_
      change EvStmts [("t", .vChoice "FType" "TyChoice" [.vText cname]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        [.sCheck (.eVar "t") resolveTypeArms] _
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) hlc)) ?_
      exact evStmts_pure rfl

theorem ev_resolve_field_decls (recs : List RecordDef) (chs : List ChoiceDef)
    (fds fds' : List (String × FType)) (hok : resolveTypedPairs recs chs fds = Except.ok fds') :
    EvPureCall "resolve_field_decls" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encFieldDecls fds]
      (.vChoice "FieldDeclsRes" "FieldDeclsOk" [encFieldDecls fds']) := by
  intro io
  refine evCall_of_body lk_resolve_field_decls rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur cur' acc : List (String × FType)), resolveTypedPairs recs chs cur = Except.ok cur' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_resolve_field_decls.body))
        [("cur", encFieldDecls cur), ("acc", encFieldDecls acc),
         ("fds", encFieldDecls fds), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", encFieldDecls (cur'.reverse ++ acc)),
                ("fds", encFieldDecls fds), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => intro cur' acc h; cases h; exact evWhile_false (evExpr_pure rfl)
    | cons p rest ih =>
      intro cur' acc h
      cases p with
      | mk fn ft =>
        change (match resolveType recs chs ft with | Except.error e => Except.error e | Except.ok ft' => match resolveTypedPairs recs chs rest with | Except.error e => Except.error e | Except.ok r' => Except.ok ((fn, ft') :: r')) = Except.ok cur' at h
        cases ht : resolveType recs chs ft with
        | error _ => rw [ht] at h; cases h
        | ok ft' =>
          rw [ht] at h
          cases hr : resolveTypedPairs recs chs rest with
          | error _ => rw [hr] at h; cases h
          | ok r' =>
            rw [hr] at h; cases h
            apply evWhile_true_next (evExpr_pure rfl)
            · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_type recs chs ft ft' ht io))) ?_
              refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
              exact evStmts_nil _ _
            · rw [list_reverse_cons, list_append_assoc]
              exact ih r' ((fn, ft') :: acc) hr
  have hw := hloop fds fds' [] hok
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encFieldDecl, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

theorem ev_resolve_records (recs recs' : List RecordDef) (chs : List ChoiceDef)
    (hok : resolveRecordDefs recs chs recs = Except.ok recs') :
    EvPureCall "resolve_records" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef)]
      (.vChoice "RecsRes" "RecsOk" [.vList (recs'.map encRecordDef)]) := by
  intro io
  refine evCall_of_body lk_resolve_records rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur cur' acc : List RecordDef), resolveRecordDefs recs chs cur = Except.ok cur' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_resolve_records.body))
        [("cur", .vList (cur.map encRecordDef)), ("acc", .vList (acc.map encRecordDef)),
         ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList ((cur'.reverse ++ acc).map encRecordDef)),
                ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => intro cur' acc h; cases h; exact evWhile_false (evExpr_pure rfl)
    | cons r rest ih =>
      intro cur' acc h
      unfold resolveRecordDefs resolveRecordDef at h
      cases hu : checkUniqueNames "field" (r.fields.map Prod.fst) [] with
      | error _ => rw [hu] at h; cases h
      | ok u =>
        cases u; rw [hu] at h; dsimp only at h
        cases hf : resolveTypedPairs recs chs r.fields with
        | error _ => rw [hf] at h; cases h
        | ok fs' =>
          rw [hf] at h; dsimp only at h
          cases hr : resolveRecordDefs recs chs rest with
          | error _ => rw [hr] at h; cases h
          | ok rr' =>
            rw [hr] at h; cases h
            have hbody : EvStmts
                [("cur", .vList (encRecordDef r :: rest.map encRecordDef)), ("acc", .vList (acc.map encRecordDef)),
                 ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
                (stmtWhileBody (nthStmt 2 fn_resolve_records.body))
                (.next (envTrim 6 (envTrim 7 (("r2", encRecordDef ⟨r.name, fs'⟩) :: ("fs2", encFieldDecls fs') ::
                  ("fdr", .vChoice "FieldDeclsRes" "FieldDeclsOk" [encFieldDecls fs']) ::
                  ("uq", .vChoice "UnitRes" "UnitOk" []) :: ("r", encRecordDef r) ::
                  [("cur", .vList (rest.map encRecordDef)), ("acc", .vList (encRecordDef ⟨r.name, fs'⟩ :: acc.map encRecordDef)),
                   ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))]))) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_decl_names r.fields io)) (evExprList_nil _ _))) (ev_check_unique_strs "field" (r.fields.map Prod.fst) hu io))) ?_
              refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_field_decls recs chs r.fields fs' hf io))) ?_
              exact evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [list_reverse_cons, list_append_assoc]
            exact ih rr' (⟨r.name, fs'⟩ :: acc) hr
  have hw := hloop recs recs' [] hok
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encRecordDef, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

theorem ev_resolve_variants (recs : List RecordDef) (chs : List ChoiceDef)
    (vs vs' : List VariantDef) (hok : resolveVariantDefs recs chs vs = Except.ok vs') :
    EvPureCall "resolve_variants" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (vs.map encVariantDef)]
      (.vChoice "VarsRes" "VarsOk" [.vList (vs'.map encVariantDef)]) := by
  intro io
  refine evCall_of_body lk_resolve_variants rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur cur' acc : List VariantDef), resolveVariantDefs recs chs cur = Except.ok cur' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_resolve_variants.body))
        [("cur", .vList (cur.map encVariantDef)), ("acc", .vList (acc.map encVariantDef)),
         ("vs", .vList (vs.map encVariantDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList ((cur'.reverse ++ acc).map encVariantDef)),
                ("vs", .vList (vs.map encVariantDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => intro cur' acc h; cases h; exact evWhile_false (evExpr_pure rfl)
    | cons v rest ih =>
      intro cur' acc h
      unfold resolveVariantDefs resolveVariantDef at h
      cases hu : checkUniqueNames "payload field" (v.payload.map Prod.fst) [] with
      | error _ => rw [hu] at h; cases h
      | ok u =>
        cases u; rw [hu] at h; dsimp only at h
        cases hp : resolveTypedPairs recs chs v.payload with
        | error _ => rw [hp] at h; cases h
        | ok ps' =>
          rw [hp] at h; dsimp only at h
          cases hr : resolveVariantDefs recs chs rest with
          | error _ => rw [hr] at h; cases h
          | ok vr' =>
            rw [hr] at h; cases h
            have hbody : EvStmts
                [("cur", .vList (encVariantDef v :: rest.map encVariantDef)), ("acc", .vList (acc.map encVariantDef)),
                 ("vs", .vList (vs.map encVariantDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
                (stmtWhileBody (nthStmt 2 fn_resolve_variants.body))
                (.next (envTrim 7 (envTrim 8 (("v2", encVariantDef ⟨v.name, ps'⟩) :: ("ps2", encFieldDecls ps') ::
                  ("plr", .vChoice "FieldDeclsRes" "FieldDeclsOk" [encFieldDecls ps']) ::
                  ("uq", .vChoice "UnitRes" "UnitOk" []) :: ("v", encVariantDef v) ::
                  [("cur", .vList (rest.map encVariantDef)), ("acc", .vList (encVariantDef ⟨v.name, ps'⟩ :: acc.map encVariantDef)),
                   ("vs", .vList (vs.map encVariantDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))]))) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_decl_names v.payload io)) (evExprList_nil _ _))) (ev_check_unique_strs "payload field" (v.payload.map Prod.fst) hu io))) ?_
              refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_field_decls recs chs v.payload ps' hp io))) ?_
              exact evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [list_reverse_cons, list_append_assoc]
            exact ih vr' (⟨v.name, ps'⟩ :: acc) hr
  have hw := hloop vs vs' [] hok
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encVariantDef, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

theorem ev_resolve_choices (recs : List RecordDef) (chs chs' : List ChoiceDef)
    (hok : resolveChoiceDefs recs chs chs = Except.ok chs') :
    EvPureCall "resolve_choices" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef)]
      (.vChoice "ChoicesRes" "ChoicesOk" [.vList (chs'.map encChoiceDef)]) := by
  intro io
  refine evCall_of_body lk_resolve_choices rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hloop : ∀ (cur cur' acc : List ChoiceDef), resolveChoiceDefs recs chs cur = Except.ok cur' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_resolve_choices.body))
        [("cur", .vList (cur.map encChoiceDef)), ("acc", .vList (acc.map encChoiceDef)),
         ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList ((cur'.reverse ++ acc).map encChoiceDef)),
                ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
    intro cur
    induction cur with
    | nil => intro cur' acc h; cases h; exact evWhile_false (evExpr_pure rfl)
    | cons c rest ih =>
      intro cur' acc h
      unfold resolveChoiceDefs resolveChoiceDef at h
      cases hu : checkUniqueNames "variant" (c.variants.map VariantDef.name) [] with
      | error _ => rw [hu] at h; cases h
      | ok u =>
        cases u; rw [hu] at h; dsimp only at h
        cases hv : resolveVariantDefs recs chs c.variants with
        | error _ => rw [hv] at h; cases h
        | ok vs' =>
          rw [hv] at h; dsimp only at h
          cases hr : resolveChoiceDefs recs chs rest with
          | error _ => rw [hr] at h; cases h
          | ok cr' =>
            rw [hr] at h; cases h
            have hbody : EvStmts
                [("cur", .vList (encChoiceDef c :: rest.map encChoiceDef)), ("acc", .vList (acc.map encChoiceDef)),
                 ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
                (stmtWhileBody (nthStmt 2 fn_resolve_choices.body))
                (.next (envTrim 6 (envTrim 7 (("c2", encChoiceDef ⟨c.name, vs'⟩) :: ("vs2", .vList (vs'.map encVariantDef)) ::
                  ("vr", .vChoice "VarsRes" "VarsOk" [.vList (vs'.map encVariantDef)]) ::
                  ("uq", .vChoice "UnitRes" "UnitOk" []) :: ("c", encChoiceDef c) ::
                  [("cur", .vList (rest.map encChoiceDef)), ("acc", .vList (encChoiceDef ⟨c.name, vs'⟩ :: acc.map encChoiceDef)),
                   ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))]))) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_variant_names c.variants io)) (evExprList_nil _ _))) (ev_check_unique_strs "variant" (c.variants.map VariantDef.name) hu io))) ?_
              refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_variants recs chs c.variants vs' hv io))) ?_
              exact evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl))
            refine evWhile_true_next (evExpr_pure rfl) hbody ?_
            rw [list_reverse_cons, list_append_assoc]
            exact ih cr' (⟨c.name, vs'⟩ :: acc) hr
  have hw := hloop chs chs' [] hok
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encChoiceDef, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

private def normExprArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_norm_expr.body)

private def normStmtArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_norm_stmt.body)

private theorem ev_norm_expr_list_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (es0 : List Expr) :
    ∀ (es es' acc : List Expr),
      (∀ (e e' : Expr), e ∈ es → resolveExpr recs chs e = Except.ok e' →
        EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
          (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io)) →
      resolveExprList recs chs es = Except.ok es' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_norm_expr_list.body))
        [("cur", .vList (encExprList es)), ("acc", .vList (encExprList acc)),
         ("es", .vList (encExprList es0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList (encExprList (es'.reverse ++ acc))),
                ("es", .vList (encExprList es0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
  intro es
  induction es with
  | nil => intro es' acc _ h; cases h; exact evWhile_false (evExpr_pure rfl)
  | cons e rest ih =>
    intro es' acc hcall h
    change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveExprList recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok (e' :: r')) = Except.ok es' at h
    cases he : resolveExpr recs chs e with
    | error _ => rw [he] at h; cases h
    | ok e' =>
      rw [he] at h
      cases hr : resolveExprList recs chs rest with
      | error _ => rw [hr] at h; cases h
      | ok r' =>
        rw [hr] at h; cases h
        have hc := hcall e e' (List.Mem.head rest) he
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
          refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
          exact evStmts_nil _ _
        · rw [list_reverse_cons, list_append_assoc]
          exact ih r' (e' :: acc) (fun x x' hm hx => hcall x x' (List.Mem.tail e hm) hx) hr

private theorem ev_norm_field_exprs_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fes0 : List (String × Expr)) :
    ∀ (fes fes' acc : List (String × Expr)),
      (∀ (e e' : Expr), (∃ k, (k, e) ∈ fes) → resolveExpr recs chs e = Except.ok e' →
        EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
          (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io)) →
      resolveFieldExprs recs chs fes = Except.ok fes' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_norm_field_exprs.body))
        [("cur", .vList (encFieldExprs fes)), ("acc", .vList (encFieldExprs acc)),
         ("fes", .vList (encFieldExprs fes0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList (encFieldExprs (fes'.reverse ++ acc))),
                ("fes", .vList (encFieldExprs fes0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
  intro fes
  induction fes with
  | nil => intro fes' acc _ h; cases h; exact evWhile_false (evExpr_pure rfl)
  | cons p rest ih =>
    intro fes' acc hcall h
    cases p with
    | mk k e =>
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => match resolveFieldExprs recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok ((k, e') :: r')) = Except.ok fes' at h
      cases he : resolveExpr recs chs e with
      | error _ => rw [he] at h; cases h
      | ok e' =>
        rw [he] at h
        cases hr : resolveFieldExprs recs chs rest with
        | error _ => rw [hr] at h; cases h
        | ok r' =>
          rw [hr] at h; cases h
          have hc := hcall e e' ⟨k, List.Mem.head rest⟩ he
          apply evWhile_true_next (evExpr_pure rfl)
          · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
            refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
            exact evStmts_nil _ _
          · rw [list_reverse_cons, list_append_assoc]
            exact ih r' ((k, e') :: acc) (fun x x' ⟨k', hm⟩ hx => hcall x x' ⟨k', List.Mem.tail (k, e) hm⟩ hx) hr

private theorem encExprList_append : ∀ (a b : List Expr), encExprList (a ++ b) = encExprList a ++ encExprList b
  | [], _ => rfl
  | e :: rest, b => congrArg (List.cons (encExpr e)) (encExprList_append rest b)

private theorem encExprList_reverse : ∀ (xs : List Expr), encExprList xs.reverse = (encExprList xs).reverse
  | [] => rfl
  | e :: rest => by rw [list_reverse_cons, encExprList_append, encExprList_reverse rest]; change (encExprList rest).reverse ++ [encExpr e] = (encExpr e :: encExprList rest).reverse; rw [list_reverse_cons]

private theorem encFieldExprs_append : ∀ (a b : List (String × Expr)), encFieldExprs (a ++ b) = encFieldExprs a ++ encFieldExprs b
  | [], _ => rfl
  | (_, _) :: rest, b => congrArg (List.cons _) (encFieldExprs_append rest b)

private theorem encFieldExprs_reverse : ∀ (xs : List (String × Expr)), encFieldExprs xs.reverse = (encFieldExprs xs).reverse
  | [] => rfl
  | (k, e) :: rest => by rw [list_reverse_cons, encFieldExprs_append, encFieldExprs_reverse rest]; change (encFieldExprs rest).reverse ++ [_] = (_ :: encFieldExprs rest).reverse; rw [list_reverse_cons]

private theorem encStmts_append : ∀ (a b : List Stmt), encStmts (a ++ b) = encStmts a ++ encStmts b
  | [], _ => rfl
  | s :: rest, b => congrArg (List.cons (encStmt s)) (encStmts_append rest b)

private theorem encStmts_reverse : ∀ (xs : List Stmt), encStmts xs.reverse = (encStmts xs).reverse
  | [] => rfl
  | s :: rest => by rw [list_reverse_cons, encStmts_append, encStmts_reverse rest]; change (encStmts rest).reverse ++ [encStmt s] = (encStmt s :: encStmts rest).reverse; rw [list_reverse_cons]

private theorem encCheckArms_append : ∀ (a b : List (String × List String × List Stmt)), encCheckArms (a ++ b) = encCheckArms a ++ encCheckArms b
  | [], _ => rfl
  | (_, _, _) :: rest, b => congrArg (List.cons _) (encCheckArms_append rest b)

private theorem encCheckArms_reverse : ∀ (xs : List (String × List String × List Stmt)), encCheckArms xs.reverse = (encCheckArms xs).reverse
  | [] => rfl
  | (_, _, _) :: rest => by rw [list_reverse_cons, encCheckArms_append, encCheckArms_reverse rest]; change (encCheckArms rest).reverse ++ [_] = (_ :: encCheckArms rest).reverse; rw [list_reverse_cons]

private theorem ev_norm_field_exprs_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef)
    (fs fs' : List (String × Expr))
    (hmem : ∀ (e e' : Expr), (∃ k, (k, e) ∈ fs) → resolveExpr recs chs e = Except.ok e' →
      EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
        (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io))
    (h : resolveFieldExprs recs chs fs = Except.ok fs') :
    EvCall "norm_field_exprs" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encFieldExprs fs)] io
      (.vChoice "NormFieldExprsRes" "NormFieldExprsOk" [.vList (encFieldExprs fs')], io) := by
  refine evCall_of_body lk_norm_field_exprs rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_norm_field_exprs_loop io recs chs fs fs fs' [] hmem h
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encFieldExprs_reverse, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

private theorem ev_norm_expr_list_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef)
    (es es' : List Expr)
    (hmem : ∀ (e e' : Expr), e ∈ es → resolveExpr recs chs e = Except.ok e' →
      EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
        (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io))
    (h : resolveExprList recs chs es = Except.ok es') :
    EvCall "norm_expr_list" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encExprList es)] io
      (.vChoice "NormExprListRes" "NormExprListOk" [.vList (encExprList es')], io) := by
  refine evCall_of_body lk_norm_expr_list rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_norm_expr_list_loop io recs chs es es es' [] hmem h
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encExprList_reverse, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

mutual
  theorem ev_norm_expr (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (e e' : Expr), resolveExpr recs chs e = Except.ok e' →
        EvPureCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e]
          (.vChoice "NormExprRes" "NormExprOk" [encExpr e'])
    | .eCount c, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .ePart p, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eRatio r, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eEmptyOne, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eBool b, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eText s, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eEmptyList ty, e', h => fun io => by
      change (match resolveType recs chs ty with | Except.error err => Except.error err | Except.ok t' => Except.ok (.eEmptyList t')) = Except.ok e' at h
      cases ht : resolveType recs chs ty with | error _ => rw [ht] at h; cases h | ok t' =>
        rw [ht] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EEmptyList" [encFType ty]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_type recs chs ty t' ht io))) ?_
        exact evStmts_pure rfl
    | .eVar v, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eUn op a, e', h => fun io => by
      change (match resolveExpr recs chs a with | Except.error err => Except.error err | Except.ok a' => Except.ok (.eUn op a')) = Except.ok e' at h
      cases ha : resolveExpr recs chs a with | error _ => rw [ha] at h; cases h | ok a' =>
        rw [ha] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EUn" [.vText (unOpTag op), encExpr a]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs a a' ha io))) ?_
        exact evStmts_pure rfl
    | .eBin op l r, e', h => fun io => by
      change (match resolveExpr recs chs l with | Except.error err => Except.error err | Except.ok l' => match resolveExpr recs chs r with | Except.error err => Except.error err | Except.ok r' => Except.ok (.eBin op l' r')) = Except.ok e' at h
      cases hl : resolveExpr recs chs l with | error _ => rw [hl] at h; cases h | ok l' =>
        rw [hl] at h
        cases hr : resolveExpr recs chs r with | error _ => rw [hr] at h; cases h | ok r' =>
          rw [hr] at h; cases h
          refine evCall_of_body lk_norm_expr rfl ?_
          change EvStmts [("e", .vChoice "Expr" "EBin" [.vText (binOpTag op), encExpr l, encExpr r]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs l l' hl io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs r r' hr io))) ?_
          exact evStmts_pure rfl
    | .eListSet x p v, e', h => fun io => by
      change (match resolveExpr recs chs x with | Except.error err => Except.error err | Except.ok x' => match resolveExpr recs chs p with | Except.error err => Except.error err | Except.ok p' => match resolveExpr recs chs v with | Except.error err => Except.error err | Except.ok v' => Except.ok (.eListSet x' p' v')) = Except.ok e' at h
      cases h1 : resolveExpr recs chs x with | error _ => rw [h1] at h; cases h | ok x' =>
        rw [h1] at h
        cases h2 : resolveExpr recs chs p with | error _ => rw [h2] at h; cases h | ok p' =>
          rw [h2] at h
          cases h3 : resolveExpr recs chs v with | error _ => rw [h3] at h; cases h | ok v' =>
            rw [h3] at h; cases h
            refine evCall_of_body lk_norm_expr rfl ?_
            change EvStmts [("e", .vChoice "Expr" "EListSet" [encExpr x, encExpr p, encExpr v]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs x x' h1 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs p p' h2 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs v v' h3 io))) ?_
            exact evStmts_pure rfl
    | .eTextSlice t s l, e', h => fun io => by
      change (match resolveExpr recs chs t with | Except.error err => Except.error err | Except.ok t' => match resolveExpr recs chs s with | Except.error err => Except.error err | Except.ok s' => match resolveExpr recs chs l with | Except.error err => Except.error err | Except.ok l' => Except.ok (.eTextSlice t' s' l')) = Except.ok e' at h
      cases h1 : resolveExpr recs chs t with | error _ => rw [h1] at h; cases h | ok t' =>
        rw [h1] at h
        cases h2 : resolveExpr recs chs s with | error _ => rw [h2] at h; cases h | ok s' =>
          rw [h2] at h
          cases h3 : resolveExpr recs chs l with | error _ => rw [h3] at h; cases h | ok l' =>
            rw [h3] at h; cases h
            refine evCall_of_body lk_norm_expr rfl ?_
            change EvStmts [("e", .vChoice "Expr" "ETextSlice" [encExpr t, encExpr s, encExpr l]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs t t' h1 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs s s' h2 io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs l l' h3 io))) ?_
            exact evStmts_pure rfl
    | .eRecord rn fs, e', h => fun io => by
      change (match resolveFieldExprs recs chs fs with | Except.error err => Except.error err | Except.ok fs' => Except.ok (.eRecord rn fs')) = Except.ok e' at h
      cases hf : resolveFieldExprs recs chs fs with | error _ => rw [hf] at h; cases h | ok fs' =>
        rw [hf] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "ERecord" [.vText rn, .vList (encFieldExprs fs)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_field_exprs_of_mem io recs chs fs fs' (ev_norm_field_exprs_mem recs chs fs io) hf))) ?_
        exact evStmts_pure rfl
    | .eField t fn, e', h => fun io => by
      change (match resolveExpr recs chs t with | Except.error err => Except.error err | Except.ok t' => Except.ok (.eField t' fn)) = Except.ok e' at h
      cases ht : resolveExpr recs chs t with | error _ => rw [ht] at h; cases h | ok t' =>
        rw [ht] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EField" [encExpr t, .vText fn]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs t t' ht io))) ?_
        exact evStmts_pure rfl
    | .eChoice cn vn args, e', h => fun io => by
      change (match resolveExprList recs chs args with | Except.error err => Except.error err | Except.ok a' => Except.ok (.eChoice cn vn a')) = Except.ok e' at h
      cases ha : resolveExprList recs chs args with | error _ => rw [ha] at h; cases h | ok a' =>
        rw [ha] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EChoice" [.vText cn, .vText vn, .vList (encExprList args)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr_list_of_mem io recs chs args a' (ev_norm_expr_list_mem recs chs args io) ha))) ?_
        exact evStmts_pure rfl
    | .eCall fn args, e', h => fun io => by
      change (match resolveExprList recs chs args with | Except.error err => Except.error err | Except.ok a' => Except.ok (.eCall fn a')) = Except.ok e' at h
      cases ha : resolveExprList recs chs args with | error _ => rw [ha] at h; cases h | ok a' =>
        rw [ha] at h; cases h
        refine evCall_of_body lk_norm_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "ECall" [.vText fn, .vList (encExprList args)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "e") normExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr_list_of_mem io recs chs args a' (ev_norm_expr_list_mem recs chs args io) ha))) ?_
        exact evStmts_pure rfl
    | .eReadLine, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
    | .eReadSource, e', h => fun io => by cases h; exact evCall_of_body lk_norm_expr rfl (evStmts_pure rfl)
  termination_by structural e _ _ => e

  private theorem ev_norm_field_exprs_mem (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (fs : List (String × Expr)) (io : IOState) (e e' : Expr), (∃ k, (k, e) ∈ fs) → resolveExpr recs chs e = Except.ok e' →
        EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
          (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io)
    | [], _, _, _, ⟨_, hm⟩, _ => by cases hm
    | (k0, e0) :: rest, io, e, e', ⟨k, hm⟩, h => by
      cases hm with
      | head => exact ev_norm_expr recs chs e0 e' h io
      | tail _ hr => exact ev_norm_field_exprs_mem recs chs rest io e e' ⟨k, hr⟩ h
  termination_by structural fs _ _ _ _ _ => fs

  private theorem ev_norm_expr_list_mem (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (es : List Expr) (io : IOState) (e e' : Expr), e ∈ es → resolveExpr recs chs e = Except.ok e' →
        EvCall "norm_expr" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encExpr e] io
          (.vChoice "NormExprRes" "NormExprOk" [encExpr e'], io)
    | [], _, _, _, hm, _ => by cases hm
    | e0 :: rest, io, e, e', hm, h => by
      cases hm with
      | head => exact ev_norm_expr recs chs e0 e' h io
      | tail _ hr => exact ev_norm_expr_list_mem recs chs rest io e e' hr h
  termination_by structural es _ _ _ _ _ => es
end

theorem ev_norm_field_exprs (recs : List RecordDef) (chs : List ChoiceDef)
    (fs fs' : List (String × Expr)) (h : resolveFieldExprs recs chs fs = Except.ok fs') :
    EvPureCall "norm_field_exprs" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encFieldExprs fs)]
      (.vChoice "NormFieldExprsRes" "NormFieldExprsOk" [.vList (encFieldExprs fs')]) :=
  fun io => ev_norm_field_exprs_of_mem io recs chs fs fs' (ev_norm_field_exprs_mem recs chs fs io) h

theorem ev_norm_expr_list (recs : List RecordDef) (chs : List ChoiceDef)
    (es es' : List Expr) (h : resolveExprList recs chs es = Except.ok es') :
    EvPureCall "norm_expr_list" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encExprList es)]
      (.vChoice "NormExprListRes" "NormExprListOk" [.vList (encExprList es')]) :=
  fun io => ev_norm_expr_list_of_mem io recs chs es es' (ev_norm_expr_list_mem recs chs es io) h

/-! ### 4b. Statement, Function & Program Normalization (`norm_stmt`, `norm_fns`, `normalize_program`) -/


private theorem ev_norm_stmts_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (ss0 : List Stmt) :
    ∀ (ss ss' acc : List Stmt),
      (∀ (s s' : Stmt), s ∈ ss → resolveStmt recs chs s = Except.ok s' →
        EvCall "norm_stmt" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encStmt s] io
          (.vChoice "NormStmtRes" "NormStmtOk" [encStmt s'], io)) →
      resolveStmts recs chs ss = Except.ok ss' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_norm_stmts.body))
        [("cur", .vList (encStmts ss)), ("acc", .vList (encStmts acc)),
         ("ss", .vList (encStmts ss0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList (encStmts (ss'.reverse ++ acc))),
                ("ss", .vList (encStmts ss0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
  intro ss
  induction ss with
  | nil => intro ss' acc _ h; cases h; exact evWhile_false (evExpr_pure rfl)
  | cons s rest ih =>
    intro ss' acc hcall h
    change (match resolveStmt recs chs s with | Except.error err => Except.error err | Except.ok s' => match resolveStmts recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok (s' :: r')) = Except.ok ss' at h
    cases hs : resolveStmt recs chs s with
    | error _ => rw [hs] at h; cases h
    | ok s' =>
      rw [hs] at h
      cases hr : resolveStmts recs chs rest with
      | error _ => rw [hr] at h; cases h
      | ok r' =>
        rw [hr] at h; cases h
        have hc := hcall s s' (List.Mem.head rest) hs
        apply evWhile_true_next (evExpr_pure rfl)
        · refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
          refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
          exact evStmts_nil _ _
        · rw [list_reverse_cons, list_append_assoc]
          exact ih r' (s' :: acc) (fun x x' hm hx => hcall x x' (List.Mem.tail s hm) hx) hr

private theorem ev_norm_arms_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (arms0 : List (String × List String × List Stmt)) :
    ∀ (arms arms' acc : List (String × List String × List Stmt)),
      (∀ (bd bd' : List Stmt), (∃ vn bs, (vn, bs, bd) ∈ arms) → resolveStmts recs chs bd = Except.ok bd' →
        EvCall "norm_stmts" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encStmts bd)] io
          (.vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts bd')], io)) →
      resolveCheckArms recs chs arms = Except.ok arms' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_norm_arms.body))
        [("cur", .vList (encCheckArms arms)), ("acc", .vList (encCheckArms acc)),
         ("arms", .vList (encCheckArms arms0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList (encCheckArms (arms'.reverse ++ acc))),
                ("arms", .vList (encCheckArms arms0)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
  intro arms
  induction arms with
  | nil => intro arms' acc _ h; cases h; exact evWhile_false (evExpr_pure rfl)
  | cons a rest ih =>
    intro arms' acc hcall h
    cases a with
    | mk vn p =>
      cases p with
      | mk bs bd =>
        change (match resolveStmts recs chs bd with | Except.error err => Except.error err | Except.ok b' => match resolveCheckArms recs chs rest with | Except.error err => Except.error err | Except.ok r' => Except.ok ((vn, bs, b') :: r')) = Except.ok arms' at h
        cases hb : resolveStmts recs chs bd with
        | error _ => rw [hb] at h; cases h
        | ok bd' =>
          rw [hb] at h
          cases hr : resolveCheckArms recs chs rest with
          | error _ => rw [hr] at h; cases h
          | ok r' =>
            rw [hr] at h; cases h
            have hc := hcall bd bd' ⟨vn, bs, List.Mem.head rest⟩ hb
            apply evWhile_true_next (evExpr_pure rfl)
            · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
              refine evStmts_cons_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl)) ?_
              exact evStmts_nil _ _
            · rw [list_reverse_cons, list_append_assoc]
              exact ih r' ((vn, bs, bd') :: acc) (fun x x' ⟨v1, b1, hm⟩ hx => hcall x x' ⟨v1, b1, List.Mem.tail (vn, bs, bd) hm⟩ hx) hr

private theorem ev_norm_stmts_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef)
    (ss ss' : List Stmt)
    (hmem : ∀ (s s' : Stmt), s ∈ ss → resolveStmt recs chs s = Except.ok s' →
      EvCall "norm_stmt" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encStmt s] io
        (.vChoice "NormStmtRes" "NormStmtOk" [encStmt s'], io))
    (h : resolveStmts recs chs ss = Except.ok ss') :
    EvCall "norm_stmts" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encStmts ss)] io
      (.vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts ss')], io) := by
  refine evCall_of_body lk_norm_stmts rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_norm_stmts_loop io recs chs ss ss ss' [] hmem h
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encStmts_reverse, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

private theorem ev_norm_arms_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef)
    (arms arms' : List (String × List String × List Stmt))
    (hmem : ∀ (bd bd' : List Stmt), (∃ vn bs, (vn, bs, bd) ∈ arms) → resolveStmts recs chs bd = Except.ok bd' →
      EvCall "norm_stmts" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encStmts bd)] io
        (.vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts bd')], io))
    (h : resolveCheckArms recs chs arms = Except.ok arms') :
    EvCall "norm_arms" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encCheckArms arms)] io
      (.vChoice "NormArmsRes" "NormArmsOk" [.vList (encCheckArms arms')], io) := by
  refine evCall_of_body lk_norm_arms rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_norm_arms_loop io recs chs arms arms arms' [] hmem h
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [encCheckArms_reverse, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

mutual
  theorem ev_norm_stmt (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (s s' : Stmt), resolveStmt recs chs s = Except.ok s' →
        EvPureCall "norm_stmt" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encStmt s]
          (.vChoice "NormStmtRes" "NormStmtOk" [encStmt s'])
    | .sLet v e, s', h => fun io => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (.sLet v e')) = Except.ok s' at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases h
        refine evCall_of_body lk_norm_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SLet" [.vText v, encExpr e]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs e e' he io))) ?_
        exact evStmts_pure rfl
    | .sSet v e, s', h => fun io => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (.sSet v e')) = Except.ok s' at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases h
        refine evCall_of_body lk_norm_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SSet" [.vText v, encExpr e]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs e e' he io))) ?_
        exact evStmts_pure rfl
    | .sSay e, s', h => fun io => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (.sSay e')) = Except.ok s' at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases h
        refine evCall_of_body lk_norm_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SSay" [encExpr e]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs e e' he io))) ?_
        exact evStmts_pure rfl
    | .sReturn e, s', h => fun io => by
      change (match resolveExpr recs chs e with | Except.error err => Except.error err | Except.ok e' => Except.ok (.sReturn e')) = Except.ok s' at h
      cases he : resolveExpr recs chs e with | error _ => rw [he] at h; cases h | ok e' =>
        rw [he] at h; cases h
        refine evCall_of_body lk_norm_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SReturn" [encExpr e]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs e e' he io))) ?_
        exact evStmts_pure rfl
    | .sIf c tb eb, s', h => fun io => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs tb with | Except.error err => Except.error err | Except.ok tb' => match resolveStmts recs chs eb with | Except.error err => Except.error err | Except.ok eb' => Except.ok (.sIf c' tb' eb')) = Except.ok s' at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h
        cases ht : resolveStmts recs chs tb with | error _ => rw [ht] at h; cases h | ok tb' =>
          rw [ht] at h
          cases he : resolveStmts recs chs eb with | error _ => rw [he] at h; cases h | ok eb' =>
            rw [he] at h; cases h
            refine evCall_of_body lk_norm_stmt rfl ?_
            change EvStmts [("s", .vChoice "Stmt" "SIf" [encExpr c, .vList (encStmts tb), .vList (encStmts eb)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs c c' hc io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_stmts_of_mem io recs chs tb tb' (ev_norm_stmts_mem recs chs tb io) ht))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_stmts_of_mem io recs chs eb eb' (ev_norm_stmts_mem recs chs eb io) he))) ?_
            exact evStmts_pure rfl
    | .sWhile c b, s', h => fun io => by
      change (match resolveExpr recs chs c with | Except.error err => Except.error err | Except.ok c' => match resolveStmts recs chs b with | Except.error err => Except.error err | Except.ok b' => Except.ok (.sWhile c' b')) = Except.ok s' at h
      cases hc : resolveExpr recs chs c with | error _ => rw [hc] at h; cases h | ok c' =>
        rw [hc] at h
        cases hb : resolveStmts recs chs b with | error _ => rw [hb] at h; cases h | ok b' =>
          rw [hb] at h; cases h
          refine evCall_of_body lk_norm_stmt rfl ?_
          change EvStmts [("s", .vChoice "Stmt" "SWhile" [encExpr c, .vList (encStmts b)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs c c' hc io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_stmts_of_mem io recs chs b b' (ev_norm_stmts_mem recs chs b io) hb))) ?_
          exact evStmts_pure rfl
    | .sCheck sc arms, s', h => fun io => by
      change (match resolveExpr recs chs sc with | Except.error err => Except.error err | Except.ok sc' => match resolveCheckArms recs chs arms with | Except.error err => Except.error err | Except.ok a' => Except.ok (.sCheck sc' a')) = Except.ok s' at h
      cases hs : resolveExpr recs chs sc with | error _ => rw [hs] at h; cases h | ok sc' =>
        rw [hs] at h
        cases ha : resolveCheckArms recs chs arms with | error _ => rw [ha] at h; cases h | ok arms' =>
          rw [ha] at h; cases h
          refine evCall_of_body lk_norm_stmt rfl ?_
          change EvStmts [("s", .vChoice "Stmt" "SCheck" [encExpr sc, .vList (encCheckArms arms)]), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io [.sCheck (.eVar "s") normStmtArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_expr recs chs sc sc' hs io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_arms_of_mem io recs chs arms arms' (ev_norm_arms_mem recs chs arms io) ha))) ?_
          exact evStmts_pure rfl
  termination_by structural s _ _ => s

  private theorem ev_norm_stmts_mem (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (ss : List Stmt) (io : IOState) (s s' : Stmt), s ∈ ss → resolveStmt recs chs s = Except.ok s' →
        EvCall "norm_stmt" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), encStmt s] io
          (.vChoice "NormStmtRes" "NormStmtOk" [encStmt s'], io)
    | [], _, _, _, hm, _ => by cases hm
    | s0 :: rest, io, s, s', hm, h => by
      cases hm with
      | head => exact ev_norm_stmt recs chs s0 s' h io
      | tail _ hr => exact ev_norm_stmts_mem recs chs rest io s s' hr h
  termination_by structural ss _ _ _ _ _ => ss

  private theorem ev_norm_arms_mem (recs : List RecordDef) (chs : List ChoiceDef) :
      ∀ (arms : List (String × List String × List Stmt)) (io : IOState) (bd bd' : List Stmt),
        (∃ vn bs, (vn, bs, bd) ∈ arms) → resolveStmts recs chs bd = Except.ok bd' →
        EvCall "norm_stmts" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encStmts bd)] io
          (.vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts bd')], io)
    | [], _, _, _, ⟨_, _, hm⟩, _ => by cases hm
    | (v0, b0, bd0) :: rest, io, bd, bd', ⟨vn, bs, hm⟩, h => by
      cases hm with
      | head => exact ev_norm_stmts_of_mem io recs chs bd0 bd' (ev_norm_stmts_mem recs chs bd0 io) h
      | tail _ hr => exact ev_norm_arms_mem recs chs rest io bd bd' ⟨vn, bs, hr⟩ h
  termination_by structural arms _ _ _ _ _ => arms
end

theorem ev_norm_stmts (recs : List RecordDef) (chs : List ChoiceDef)
    (ss ss' : List Stmt) (h : resolveStmts recs chs ss = Except.ok ss') :
    EvPureCall "norm_stmts" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encStmts ss)]
      (.vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts ss')]) :=
  fun io => ev_norm_stmts_of_mem io recs chs ss ss' (ev_norm_stmts_mem recs chs ss io) h

theorem ev_norm_arms (recs : List RecordDef) (chs : List ChoiceDef)
    (arms arms' : List (String × List String × List Stmt)) (h : resolveCheckArms recs chs arms = Except.ok arms') :
    EvPureCall "norm_arms" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (encCheckArms arms)]
      (.vChoice "NormArmsRes" "NormArmsOk" [.vList (encCheckArms arms')]) :=
  fun io => ev_norm_arms_of_mem io recs chs arms arms' (ev_norm_arms_mem recs chs arms io) h

private theorem ev_norm_fns_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns0 : List FnDef) :
    ∀ (fns fns' acc : List FnDef), resolveFnDefs recs chs fns = Except.ok fns' →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur")))
        (stmtWhileBody (nthStmt 2 fn_norm_fns.body))
        [("cur", .vList (fns.map encFnDef)), ("acc", .vList (acc.map encFnDef)),
         ("fns", .vList (fns0.map encFnDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
        (.next [("cur", .vList []), ("acc", .vList ((fns'.reverse ++ acc).map encFnDef)),
                ("fns", .vList (fns0.map encFnDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io) := by
  intro fns
  induction fns with
  | nil => intro fns' acc h; cases h; exact evWhile_false (evExpr_pure rfl)
  | cons f rest ih =>
    intro fns' acc h
    change (match resolveFnDef recs chs f with | Except.error e => Except.error e | Except.ok f' => match resolveFnDefs recs chs rest with | Except.error e => Except.error e | Except.ok r' => Except.ok (f' :: r')) = Except.ok fns' at h
    cases hf : resolveFnDef recs chs f with
    | error _ => rw [hf] at h; cases h
    | ok f' =>
      rw [hf] at h
      cases hr : resolveFnDefs recs chs rest with
      | error _ => rw [hr] at h; cases h
      | ok r' =>
        rw [hr] at h; cases h
        unfold resolveFnDef at hf
        cases hu : checkUniqueNames "parameter" (f.params.map Prod.fst) [] with
        | error _ => rw [hu] at hf; cases hf
        | ok u =>
          cases u; rw [hu] at hf
          cases hp : resolveTypedPairs recs chs f.params with
          | error _ => rw [hp] at hf; cases hf
          | ok ps' =>
            rw [hp] at hf
            cases hrt : resolveType recs chs f.retType with
            | error _ => rw [hrt] at hf; cases hf
            | ok rt' =>
              rw [hrt] at hf
              cases hbd : resolveStmts recs chs f.body with
              | error _ => rw [hbd] at hf; cases hf
              | ok bd' =>
                rw [hbd] at hf; cases hf
                have hbody : EvStmts
                    [("cur", .vList (encFnDef f :: rest.map encFnDef)), ("acc", .vList (acc.map encFnDef)),
                     ("fns", .vList (fns0.map encFnDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))] io
                    (stmtWhileBody (nthStmt 2 fn_norm_fns.body))
                    (.next (envTrim 7 (envTrim 8 (envTrim 10 (envTrim 12
                      (("f2", encFnDef ⟨f.name, ps', rt', bd'⟩) :: ("body2", .vList (encStmts bd')) ::
                       ("br", .vChoice "NormStmtsRes" "NormStmtsOk" [.vList (encStmts bd')]) ::
                       ("rt2", encFType rt') :: ("rtr", .vChoice "TyRes" "TyOk" [encFType rt']) ::
                       ("ps2", encFieldDecls ps') :: ("pr", .vChoice "FieldDeclsRes" "FieldDeclsOk" [encFieldDecls ps']) ::
                       ("uq", .vChoice "UnitRes" "UnitOk" []) :: ("f", encFnDef f) ::
                       [("cur", .vList (rest.map encFnDef)), ("acc", .vList (encFnDef ⟨f.name, ps', rt', bd'⟩ :: acc.map encFnDef)),
                        ("fns", .vList (fns0.map encFnDef)), ("chs", .vList (chs.map encChoiceDef)), ("recs", .vList (recs.map encRecordDef))]))))) io) := by
                  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_decl_names f.params io)) (evExprList_nil _ _))) (ev_check_unique_strs "parameter" (f.params.map Prod.fst) hu io))) ?_
                  refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_field_decls recs chs f.params ps' hp io))) ?_
                  refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_resolve_type recs chs f.retType rt' hrt io))) ?_
                  refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_stmts recs chs f.body bd' hbd io))) ?_
                  exact evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl))
                refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                rw [list_reverse_cons, list_append_assoc]
                exact ih r' (⟨f.name, ps', rt', bd'⟩ :: acc) hr

theorem ev_norm_fns (recs : List RecordDef) (chs : List ChoiceDef) (fns fns' : List FnDef)
    (h : resolveFnDefs recs chs fns = Except.ok fns') :
    EvPureCall "norm_fns" [.vList (recs.map encRecordDef), .vList (chs.map encChoiceDef), .vList (fns.map encFnDef)]
      (.vChoice "NormFnsRes" "NormFnsOk" [.vList (fns'.map encFnDef)]) := fun io => by
  refine evCall_of_body lk_norm_fns rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_norm_fns_loop io recs chs fns fns fns' [] h
  rw [list_append_nil] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_cons_ret (evStmt_ret (evExpr_choice (evExprList_cons (evExpr_un (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (List.reverse _)) = Except.ok (SFTVal.vList _); rw [← list_map_reverse encFnDef, list_reverse_reverse_sh])) (evExprList_nil _ _)))))

theorem ev_normalize_program (p p' : Program) (h : normalizeProgram p = Except.ok p') :
    EvPureCall "normalize_program" [encProgram p] (.vChoice "ProgRes" "ProgOk" [encProgram p']) := fun io => by
  unfold normalizeProgram at h
  dsimp only at h
  cases hu1 : checkUniqueNames "record" (p.records.map RecordDef.name) [] with | error _ => rw [hu1] at h; cases h | ok u1 =>
    cases u1; rw [hu1] at h; dsimp only at h
    cases hu2 : checkUniqueNames "choice" (p.choices.map ChoiceDef.name) [] with | error _ => rw [hu2] at h; cases h | ok u2 =>
      cases u2; rw [hu2] at h; dsimp only at h
      cases hd1 : checkDisjointNames (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) with | error _ => rw [hd1] at h; cases h | ok d1 =>
        cases d1; rw [hd1] at h; dsimp only at h
        cases hu3 : checkUniqueNames "function" (p.functions.map FnDef.name) [] with | error _ => rw [hu3] at h; cases h | ok u3 =>
          cases u3; rw [hu3] at h; dsimp only at h
          cases hrr : resolveRecordDefs p.records p.choices p.records with | error _ => rw [hrr] at h; cases h | ok recs2 =>
            rw [hrr] at h; dsimp only at h
            cases hcr : resolveChoiceDefs recs2 p.choices p.choices with | error _ => rw [hcr] at h; cases h | ok chs2 =>
              rw [hcr] at h; dsimp only at h
              cases hfr : resolveFnDefs recs2 chs2 p.functions with | error _ => rw [hfr] at h; cases h | ok fns2 =>
                rw [hfr] at h; cases h
                refine evCall_of_body lk_normalize_program rfl ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_rec_names p.records io))) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_choice_names p.choices io))) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_fn_names p.functions io))) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unique_strs "record" (p.records.map RecordDef.name) hu1 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unique_strs "choice" (p.choices.map ChoiceDef.name) hu2 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_disjoint_strs (p.records.map RecordDef.name) (p.choices.map ChoiceDef.name) hd1 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unique_strs "function" (p.functions.map FnDef.name) hu3 io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_resolve_records p.records recs2 p.choices hrr io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_resolve_choices recs2 p.choices chs2 hcr io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_norm_fns recs2 chs2 p.functions fns2 hfr io))) ?_
                exact evStmts_pure rfl

/-! ### 5. Static Type Checking Equivalence (`check_unop`, `check_binop`, `check_expr`, `check_stmt`, `check_program`) -/

private theorem ftypeBeq_eq_sh : ∀ (a b : FType), ftypeBeq a b = true → a = b
  | .tCount, .tCount, _ => rfl | .tPart, .tPart, _ => rfl | .tRatio, .tRatio, _ => rfl
  | .tScalar, .tScalar, _ => rfl | .tBool, .tBool, _ => rfl | .tText, .tText, _ => rfl
  | .tList a, .tList b, h => congrArg FType.tList (ftypeBeq_eq_sh a b h)
  | .tRecord a, .tRecord b, h => congrArg FType.tRecord (strEq_eq h)
  | .tChoice a, .tChoice b, h => congrArg FType.tChoice (strEq_eq h)
  | .tCount, .tPart, h => by cases h | .tCount, .tRatio, h => by cases h | .tCount, .tScalar, h => by cases h | .tCount, .tBool, h => by cases h | .tCount, .tText, h => by cases h | .tCount, .tList _, h => by cases h | .tCount, .tRecord _, h => by cases h | .tCount, .tChoice _, h => by cases h
  | .tPart, .tCount, h => by cases h | .tPart, .tRatio, h => by cases h | .tPart, .tScalar, h => by cases h | .tPart, .tBool, h => by cases h | .tPart, .tText, h => by cases h | .tPart, .tList _, h => by cases h | .tPart, .tRecord _, h => by cases h | .tPart, .tChoice _, h => by cases h
  | .tRatio, .tCount, h => by cases h | .tRatio, .tPart, h => by cases h | .tRatio, .tScalar, h => by cases h | .tRatio, .tBool, h => by cases h | .tRatio, .tText, h => by cases h | .tRatio, .tList _, h => by cases h | .tRatio, .tRecord _, h => by cases h | .tRatio, .tChoice _, h => by cases h
  | .tScalar, .tCount, h => by cases h | .tScalar, .tPart, h => by cases h | .tScalar, .tRatio, h => by cases h | .tScalar, .tBool, h => by cases h | .tScalar, .tText, h => by cases h | .tScalar, .tList _, h => by cases h | .tScalar, .tRecord _, h => by cases h | .tScalar, .tChoice _, h => by cases h
  | .tBool, .tCount, h => by cases h | .tBool, .tPart, h => by cases h | .tBool, .tRatio, h => by cases h | .tBool, .tScalar, h => by cases h | .tBool, .tText, h => by cases h | .tBool, .tList _, h => by cases h | .tBool, .tRecord _, h => by cases h | .tBool, .tChoice _, h => by cases h
  | .tText, .tCount, h => by cases h | .tText, .tPart, h => by cases h | .tText, .tRatio, h => by cases h | .tText, .tScalar, h => by cases h | .tText, .tBool, h => by cases h | .tText, .tList _, h => by cases h | .tText, .tRecord _, h => by cases h | .tText, .tChoice _, h => by cases h
  | .tList _, .tCount, h => by cases h | .tList _, .tPart, h => by cases h | .tList _, .tRatio, h => by cases h | .tList _, .tScalar, h => by cases h | .tList _, .tBool, h => by cases h | .tList _, .tText, h => by cases h | .tList _, .tRecord _, h => by cases h | .tList _, .tChoice _, h => by cases h
  | .tRecord _, .tCount, h => by cases h | .tRecord _, .tPart, h => by cases h | .tRecord _, .tRatio, h => by cases h | .tRecord _, .tScalar, h => by cases h | .tRecord _, .tBool, h => by cases h | .tRecord _, .tText, h => by cases h | .tRecord _, .tList _, h => by cases h | .tRecord _, .tChoice _, h => by cases h
  | .tChoice _, .tCount, h => by cases h | .tChoice _, .tPart, h => by cases h | .tChoice _, .tRatio, h => by cases h | .tChoice _, .tScalar, h => by cases h | .tChoice _, .tBool, h => by cases h | .tChoice _, .tText, h => by cases h | .tChoice _, .tList _, h => by cases h | .tChoice _, .tRecord _, h => by cases h

private theorem expectTy_ok_eq {ctx : String} {a b : FType} (h : expectTy ctx a b = Except.ok ()) : a = b := by
  unfold expectTy at h
  cases hb : ftypeBeq a b with
  | false => rw [hb] at h; cases h
  | true => exact ftypeBeq_eq_sh a b hb

private theorem expectTy_match_ok {ctx : String} {a b : FType} {α : Type} {k : Except String α} {v : α}
    (h : (match expectTy ctx a b with | Except.error e => Except.error e | Except.ok () => k) = Except.ok v) :
    a = b ∧ k = Except.ok v := by
  cases he : expectTy ctx a b with
  | error _ => rw [he] at h; cases h
  | ok u => cases u; rw [he] at h; exact ⟨expectTy_ok_eq he, h⟩

private theorem ev_unop_step {op : UnOp} {argTy outTy : FType} {io : IOState}
    (h : EvStmts [("arg_ty", encFType argTy), ("op", .vText (unOpTag op))] io fn_check_unop.body
      (.ret (.vChoice "TyRes" "TyOk" [encFType outTy]) io)) :
    EvCall "check_unop" [.vText (unOpTag op), encFType argTy] io (.vChoice "TyRes" "TyOk" [encFType outTy], io) :=
  evCall_of_body lk_check_unop rfl h

private theorem ev_binop_step {op : BinOp} {lt rt outTy : FType} {io : IOState}
    (h : EvStmts [("rt", encFType rt), ("lt", encFType lt), ("op", .vText (binOpTag op))] io fn_check_binop.body
      (.ret (.vChoice "TyRes" "TyOk" [encFType outTy]) io)) :
    EvCall "check_binop" [.vText (binOpTag op), encFType lt, encFType rt] io (.vChoice "TyRes" "TyOk" [encFType outTy], io) :=
  evCall_of_body lk_check_binop rfl h

theorem ev_check_unop (op : UnOp) (argTy outTy : FType) (h : checkUnOp op argTy = Except.ok outTy) :
    EvPureCall "check_unop" [.vText (unOpTag op), encFType argTy] (.vChoice "TyRes" "TyOk" [encFType outTy]) := fun io => by
  cases op with
  | uShow => cases h; exact ev_unop_step (evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl)))
  | uNot | uFold | uLowerPreimage | uUpperPreimage | uMirror | uIsProper | uPartNum | uPartDen
  | uPartToRatio | uRatioNum | uRatioDen | uReciprocal | uForward | uCounter | uNegate
  | uIsEmptyOne | uTextEmpty | uCharFromCode | uTextJoin =>
    have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
    refine ev_unop_step ?_
    repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
  | uListEmpty | uListHead | uListTail | uListReverse =>
    cases argTy with
    | tList inner =>
      cases h
      refine ev_unop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
    | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h

theorem ev_check_binop (op : BinOp) (lt rt outTy : FType) (h : checkBinOp op lt rt = Except.ok outTy) :
    EvPureCall "check_binop" [.vText (binOpTag op), encFType lt, encFType rt] (.vChoice "TyRes" "TyOk" [encFType outTy]) := fun io => by
  cases op with
  | bEq | bNeq =>
    have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
    refine ev_binop_step (evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) ?_))
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
      (by change Except.ok (SFTVal.vBool (valBeq (encFType lt) (encFType lt))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) (evStmts_pure rfl))
  | bLt | bGt | bLe | bGe =>
    cases lt with
    | tCount | tPart | tRatio =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tScalar => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bAdd =>
    cases lt with
    | tCount | tRatio | tScalar =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tPart => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bSub =>
    cases lt with
    | tCount | tScalar =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tPart => cases h | tRatio => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bMul =>
    cases lt with
    | tCount | tRatio =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tPart => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bDiv | bQuo | bHeldRem | bIsMultiple | bTake | bMakePart | bMakeRatio | bAnd | bOr | bJoin | bTextHas | bCharCode =>
    have ⟨h1, h2⟩ := expectTy_match_ok h; subst h1; have ⟨h3, h4⟩ := expectTy_match_ok h2; subst h3; cases h4
    refine ev_binop_step ?_
    repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
    exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
  | bListHas | bListGet =>
    cases lt with
    | tList inner =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) (evStmts_pure rfl))
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
  | bListPush | bListPrepend =>
    cases lt with
    | tList inner =>
      have ⟨he, hr⟩ := expectTy_match_ok h; subst he; cases hr
      refine ev_binop_step ?_
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
      repeat (refine evStmts_skip_if (evExpr_pure rfl) ?_)
      refine evStmts_cons_ret (evStmt_if_true_ret (evExpr_pure rfl) ?_)
      exact evStmts_cons_ret (evStmt_if_true_ret (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl)
        (by change Except.ok (SFTVal.vBool (valBeq (encFType inner) (encFType inner))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) (evStmts_pure rfl))
    | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h

private def mkCtx (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) : CheckCtx :=
  ⟨recs, chs, fns.map fun f => ⟨f.name, f.params, f.retType⟩, rt⟩

private def checkExprArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_check_expr.body)

private theorem ev_check_arg_types_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env : List (String × FType)) (lbl lbl0 : String) (exp0 : List (String × FType)) (args0 : List Expr) :
    ∀ (exp : List (String × FType)) (args : List Expr),
      (∀ (e : Expr) (ty : FType), e ∈ args → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
        EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io)) →
      checkArgTypes (mkCtx recs chs fns rt) env lbl exp args = Except.ok () →
      EvWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_e"))) (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a"))))
        (stmtWhileBody (nthStmt 2 fn_check_arg_types.body))
        [("cur_a", .vList (encExprList args)), ("cur_e", encFieldDecls exp),
         ("args", .vList (encExprList args0)), ("expected", encFieldDecls exp0),
         ("label", .vText lbl0), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io
        (.next [("cur_a", .vList []), ("cur_e", .vList []),
                ("args", .vList (encExprList args0)), ("expected", encFieldDecls exp0),
                ("label", .vText lbl0), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io) := by
  intro exp
  induction exp with
  | nil =>
    intro args _ h
    cases args with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons _ _ => cases h
  | cons fd erest ih =>
    intro args hcall h
    cases args with
    | nil => cases h
    | cons ae arest =>
      cases fd with
      | mk pn pt =>
        change (match checkExpr (mkCtx recs chs fns rt) env ae with | Except.error err => Except.error err | Except.ok aty => match expectTy (strApp lbl (strApp " arg " pn)) pt aty with | Except.error err => Except.error err | Except.ok () => checkArgTypes (mkCtx recs chs fns rt) env lbl erest arest) = Except.ok () at h
        cases he : checkExpr (mkCtx recs chs fns rt) env ae with
        | error _ => rw [he] at h; cases h
        | ok aty =>
          rw [he] at h
          have ⟨hpe, hrest⟩ := expectTy_match_ok h
          subst hpe
          have hc := hcall ae pt (List.Mem.head arest) he
          have hbody : EvStmts
              [("cur_a", .vList (encExprList (ae :: arest))), ("cur_e", encFieldDecls ((pn, pt) :: erest)),
               ("args", .vList (encExprList args0)), ("expected", encFieldDecls exp0),
               ("label", .vText lbl0), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io
              (stmtWhileBody (nthStmt 2 fn_check_arg_types.body))
              (.next (envTrim 10 (("aty", encFType pt) :: ("tr", .vChoice "TyRes" "TyOk" [encFType pt]) ::
                ("ae", encExpr ae) :: ("fd", encFieldDecl (pn, pt)) ::
                [("cur_a", .vList (encExprList arest)), ("cur_e", encFieldDecls erest),
                 ("args", .vList (encExprList args0)), ("expected", encFieldDecls exp0),
                 ("label", .vText lbl0), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)])) io) := by
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
            refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
            exact evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (valBeq (encFType pt) (encFType pt))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) rfl) (evStmts_pure rfl)
          exact evWhile_true_next (evExpr_pure rfl) hbody (ih arest (fun x t hm hx => hcall x t (List.Mem.tail ae hm) hx) hrest)

private theorem ev_check_record_fields_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env : List (String × FType)) (rname : String) (exp0 : List (String × FType)) (args0 : List (String × Expr)) :
    ∀ (exp : List (String × FType)) (args : List (String × Expr)),
      (∀ (e : Expr) (ty : FType), (∃ k, (k, e) ∈ args) → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
        EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io)) →
      checkRecordFieldArgs (mkCtx recs chs fns rt) env rname exp args = Except.ok () →
      EvWhile (.eBin .bAnd (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_e"))) (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a"))))
        (stmtWhileBody (nthStmt 2 fn_check_record_fields.body))
        [("cur_a", .vList (encFieldExprs args)), ("cur_e", encFieldDecls exp),
         ("args", .vList (encFieldExprs args0)), ("expected", encFieldDecls exp0),
         ("rname", .vText rname), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io
        (.next [("cur_a", .vList []), ("cur_e", .vList []),
                ("args", .vList (encFieldExprs args0)), ("expected", encFieldDecls exp0),
                ("rname", .vText rname), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io) := by
  intro exp
  induction exp with
  | nil =>
    intro args _ h
    cases args with
    | nil => exact evWhile_false (evExpr_pure rfl)
    | cons _ _ => cases h
  | cons fd erest ih =>
    intro args hcall h
    cases args with
    | nil => cases h
    | cons fe arest =>
      cases fd with
      | mk fn1 ft1 =>
        cases fe with
        | mk fn2 fe2 =>
          change (if strEq fn1 fn2 = true then match checkExpr (mkCtx recs chs fns rt) env fe2 with | Except.error err => Except.error err | Except.ok aty => match expectTy (strApp rname (strApp "." fn1)) ft1 aty with | Except.error err => Except.error err | Except.ok () => checkRecordFieldArgs (mkCtx recs chs fns rt) env rname erest arest else _) = Except.ok () at h
          cases hfn : strEq fn1 fn2 with
          | false => rw [hfn] at h; cases h
          | true =>
            rw [hfn] at h
            have hfeq : fn1 = fn2 := strEq_eq hfn
            subst hfeq
            change (match checkExpr (mkCtx recs chs fns rt) env fe2 with | Except.error err => Except.error err | Except.ok aty => match expectTy (strApp rname (strApp "." fn1)) ft1 aty with | Except.error err => Except.error err | Except.ok () => checkRecordFieldArgs (mkCtx recs chs fns rt) env rname erest arest) = Except.ok () at h
            cases he : checkExpr (mkCtx recs chs fns rt) env fe2 with
            | error _ => rw [he] at h; cases h
            | ok aty =>
              rw [he] at h
              have ⟨hpe, hrest⟩ := expectTy_match_ok h
              subst hpe
              have hc := hcall fe2 ft1 ⟨fn1, List.Mem.head arest⟩ he
              have hbody : EvStmts
                  [("cur_a", .vList (encFieldExprs ((fn1, fe2) :: arest))), ("cur_e", encFieldDecls ((fn1, ft1) :: erest)),
                   ("args", .vList (encFieldExprs args0)), ("expected", encFieldDecls exp0),
                   ("rname", .vText rname), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io
                  (stmtWhileBody (nthStmt 2 fn_check_record_fields.body))
                  (.next (envTrim 10 (("aty", encFType ft1) :: ("tr", .vChoice "TyRes" "TyOk" [encFType ft1]) ::
                    ("fe", .vRecord "FieldExpr" [("name", .vText fn1), ("val", encExpr fe2)]) :: ("fd", encFieldDecl (fn1, ft1)) ::
                    [("cur_a", .vList (encFieldExprs arest)), ("cur_e", encFieldDecls erest),
                     ("args", .vList (encFieldExprs args0)), ("expected", encFieldDecls exp0),
                     ("rname", .vText rname), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)])) io) := by
                refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                refine evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (strEq fn1 fn1)) = _; rw [strEq_refl_val])) rfl) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
                refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                exact evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (valBeq (encFType ft1) (encFType ft1))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) rfl) (evStmts_pure rfl)
              exact evWhile_true_next (evExpr_pure rfl) hbody (ih arest (fun x t ⟨k', hm⟩ hx => hcall x t ⟨k', List.Mem.tail (fn1, fe2) hm⟩ hx) hrest)

private theorem ev_check_arg_types_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env : List (String × FType)) (lbl lbl0 : String) (exp : List (String × FType)) (args : List Expr)
    (hmem : ∀ (e : Expr) (ty : FType), e ∈ args → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
      EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io))
    (h : checkArgTypes (mkCtx recs chs fns rt) env lbl exp args = Except.ok ()) :
    EvCall "check_arg_types" [encCheckCtx recs chs fns rt, encTypeEnv env, .vText lbl0, encFieldDecls exp, .vList (encExprList args)] io
      (.vChoice "UnitRes" "UnitOk" [], io) := by
  refine evCall_of_body lk_check_arg_types rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  exact evStmts_cons_next (evStmt_while (ev_check_arg_types_loop io recs chs fns rt env lbl lbl0 exp args exp args hmem h)) (evStmts_pure rfl)

private theorem ev_check_record_fields_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env : List (String × FType)) (rname : String) (exp : List (String × FType)) (args : List (String × Expr))
    (hmem : ∀ (e : Expr) (ty : FType), (∃ k, (k, e) ∈ args) → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
      EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io))
    (h : checkRecordFieldArgs (mkCtx recs chs fns rt) env rname exp args = Except.ok ()) :
    EvCall "check_record_fields" [encCheckCtx recs chs fns rt, encTypeEnv env, .vText rname, encFieldDecls exp, .vList (encFieldExprs args)] io
      (.vChoice "UnitRes" "UnitOk" [], io) := by
  refine evCall_of_body lk_check_record_fields rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  exact evStmts_cons_next (evStmt_while (ev_check_record_fields_loop io recs chs fns rt env rname exp args exp args hmem h)) (evStmts_pure rfl)

mutual
  theorem ev_check_expr (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) (env : List (String × FType)) :
      ∀ (e : Expr) (ty : FType), checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
        EvPureCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] (.vChoice "TyRes" "TyOk" [encFType ty])
    | .eCount c, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .ePart p, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eRatio r, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eEmptyOne, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eBool b, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eText s, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eEmptyList ety, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eVar vname, ty, h => fun io => by
      change (match lookupVarType env vname with | some t => Except.ok t | none => _) = Except.ok ty at h
      cases hlk : lookupVarType env vname with | none => rw [hlk] at h; cases h | some t =>
        rw [hlk] at h; cases h
        refine evCall_of_body lk_check_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EVar" [.vText vname]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_env env vname io))) ?_
        rw [hlk]; exact evStmts_pure rfl
    | .eUn op arg, ty, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env arg with | Except.error err => Except.error err | Except.ok aty => checkUnOp op aty) = Except.ok ty at h
      cases ha : checkExpr (mkCtx recs chs fns rt) env arg with | error _ => rw [ha] at h; cases h | ok aty =>
        rw [ha] at h
        refine evCall_of_body lk_check_expr rfl ?_
        change EvStmts [("e", .vChoice "Expr" "EUn" [.vText (unOpTag op), encExpr arg]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env arg aty ha io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unop op aty ty h io)))
    | .eBin op l r, ty, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env l with | Except.error err => Except.error err | Except.ok lt => match checkExpr (mkCtx recs chs fns rt) env r with | Except.error err => Except.error err | Except.ok rt2 => checkBinOp op lt rt2) = Except.ok ty at h
      cases hl : checkExpr (mkCtx recs chs fns rt) env l with | error _ => rw [hl] at h; cases h | ok lt =>
        rw [hl] at h
        cases hr : checkExpr (mkCtx recs chs fns rt) env r with | error _ => rw [hr] at h; cases h | ok rt2 =>
          rw [hr] at h
          refine evCall_of_body lk_check_expr rfl ?_
          change EvStmts [("e", .vChoice "Expr" "EBin" [.vText (binOpTag op), encExpr l, encExpr r]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env l lt hl io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env r rt2 hr io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          exact evStmts_cons_ret (evStmt_ret (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_binop op lt rt2 ty h io)))
    | .eListSet xs pos val, ty, h => fun io => by
      unfold checkExpr at h
      cases hxs : checkExpr (mkCtx recs chs fns rt) env xs with | error _ => rw [hxs] at h; cases h | ok xsty =>
        rw [hxs] at h; dsimp only at h
        cases xsty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tRecord _ => cases h | tChoice _ => cases h
        | tList inner =>
          cases hp : checkExpr (mkCtx recs chs fns rt) env pos with | error _ => rw [hp] at h; cases h | ok pty =>
            rw [hp] at h
            have ⟨hp1, h2⟩ := expectTy_match_ok h; subst hp1
            cases hv : checkExpr (mkCtx recs chs fns rt) env val with | error _ => rw [hv] at h2; cases h2 | ok vty =>
              rw [hv] at h2
              have ⟨hv1, h3⟩ := expectTy_match_ok h2; subst hv1; cases h3
              refine evCall_of_body lk_check_expr rfl ?_
              change EvStmts [("e", .vChoice "Expr" "EListSet" [encExpr xs, encExpr pos, encExpr val]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env xs (.tList inner) hxs io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env pos .tCount hp io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_skip_if (evExpr_pure rfl) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env val inner hv io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              exact evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (valBeq (encFType inner) (encFType inner))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) rfl) (evStmts_pure rfl)
    | .eTextSlice txt st ln, ty, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env txt with | Except.error err => Except.error err | Except.ok tty => match expectTy "text_slice" .tText tty with | Except.error err => Except.error err | Except.ok () => match checkExpr (mkCtx recs chs fns rt) env st with | Except.error err => Except.error err | Except.ok sty => match expectTy "text_slice start" .tCount sty with | Except.error err => Except.error err | Except.ok () => match checkExpr (mkCtx recs chs fns rt) env ln with | Except.error err => Except.error err | Except.ok lty => match expectTy "text_slice length" .tCount lty with | Except.error err => Except.error err | Except.ok () => Except.ok .tText) = Except.ok ty at h
      cases ht : checkExpr (mkCtx recs chs fns rt) env txt with | error _ => rw [ht] at h; cases h | ok tty =>
        rw [ht] at h; have ⟨ht1, h1⟩ := expectTy_match_ok h; subst ht1
        cases hs : checkExpr (mkCtx recs chs fns rt) env st with | error _ => rw [hs] at h1; cases h1 | ok sty =>
          rw [hs] at h1; have ⟨hs1, h2⟩ := expectTy_match_ok h1; subst hs1
          cases hl : checkExpr (mkCtx recs chs fns rt) env ln with | error _ => rw [hl] at h2; cases h2 | ok lty =>
            rw [hl] at h2; have ⟨hl1, h3⟩ := expectTy_match_ok h2; subst hl1; cases h3
            refine evCall_of_body lk_check_expr rfl ?_
            change EvStmts [("e", .vChoice "Expr" "ETextSlice" [encExpr txt, encExpr st, encExpr ln]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env txt .tText ht io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_skip_if (evExpr_pure rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env st .tCount hs io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_skip_if (evExpr_pure rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env ln .tCount hl io))) ?_
            exact evStmts_pure rfl
    | .eRecord rname fargs, ty, h => fun io => by
      change (match lookupRecord recs rname with | none => _ | some rdef => match checkRecordFieldArgs (mkCtx recs chs fns rt) env rname rdef.fields fargs with | Except.error err => Except.error err | Except.ok () => Except.ok (.tRecord rname)) = Except.ok ty at h
      cases hlk : lookupRecord recs rname with | none => rw [hlk] at h; cases h | some rdef =>
        rw [hlk] at h; dsimp only at h
        cases hfa : checkRecordFieldArgs (mkCtx recs chs fns rt) env rname rdef.fields fargs with | error _ => rw [hfa] at h; cases h | ok u =>
          cases u; rw [hfa] at h; cases h
          refine evCall_of_body lk_check_expr rfl ?_
          change EvStmts [("e", .vChoice "Expr" "ERecord" [.vText rname, .vList (encFieldExprs fargs)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_record recs rname io))) ?_
          rw [hlk]
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))) (ev_check_record_fields_of_mem io recs chs fns rt env rname rdef.fields fargs (ev_check_record_fields_mem recs chs fns rt env fargs io) hfa))) ?_
          exact evStmts_pure rfl
    | .eField target fname, ty, h => fun io => by
      unfold checkExpr at h
      cases ht : checkExpr (mkCtx recs chs fns rt) env target with | error _ => rw [ht] at h; cases h | ok tty =>
        rw [ht] at h; dsimp only at h
        cases tty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tList _ => cases h | tChoice _ => cases h
        | tRecord rname =>
          dsimp only [mkCtx] at h
          cases hlk : lookupRecord recs rname with | none => rw [hlk] at h; cases h | some rdef =>
            rw [hlk] at h; dsimp only at h
            cases hflk : lookupFieldType rdef.fields fname with | none => rw [hflk] at h; cases h | some fty =>
              rw [hflk] at h; cases h
              refine evCall_of_body lk_check_expr rfl ?_
              change EvStmts [("e", .vChoice "Expr" "EField" [encExpr target, .vText fname]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env target (.tRecord rname) ht io))) ?_
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_record recs rname io))) ?_
              rw [hlk]
              refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_field_decl rdef.fields fname io))) ?_
              rw [hflk]; exact evStmts_pure rfl
    | .eChoice cname vname args, ty, h => fun io => by
      change (match lookupChoice chs cname with | none => _ | some cdef => match lookupVariant cdef.variants vname with | none => _ | some vdef => match checkArgTypes (mkCtx recs chs fns rt) env (strApp cname (strApp "." vname)) vdef.payload args with | Except.error err => Except.error err | Except.ok () => Except.ok (.tChoice cname)) = Except.ok ty at h
      cases hclk : lookupChoice chs cname with | none => rw [hclk] at h; cases h | some cdef =>
        rw [hclk] at h; dsimp only at h
        cases hvlk : lookupVariant cdef.variants vname with | none => rw [hvlk] at h; cases h | some vdef =>
          rw [hvlk] at h; dsimp only at h
          cases ha : checkArgTypes (mkCtx recs chs fns rt) env (strApp cname (strApp "." vname)) vdef.payload args with | error _ => rw [ha] at h; cases h | ok u =>
            cases u; rw [ha] at h; cases h
            refine evCall_of_body lk_check_expr rfl ?_
            change EvStmts [("e", .vChoice "Expr" "EChoice" [.vText cname, .vText vname, .vList (encExprList args)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_choice chs cname io))) ?_
            rw [hclk]
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_variant cdef.variants vname io))) ?_
            rw [hvlk]
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))) (ev_check_arg_types_of_mem io recs chs fns rt env (strApp cname (strApp "." vname)) vname vdef.payload args (ev_check_arg_types_mem recs chs fns rt env args io) ha))) ?_
            exact evStmts_pure rfl
    | .eCall fname args, ty, h => fun io => by
      change (match lookupFnSig (fns.map fun f => ⟨f.name, f.params, f.retType⟩) fname with | none => _ | some sig => match checkArgTypes (mkCtx recs chs fns rt) env fname sig.params args with | Except.error err => Except.error err | Except.ok () => Except.ok sig.retType) = Except.ok ty at h
      rw [lookupFnSig_map_eq] at h
      cases hflk : lookupFn fns fname with | none => rw [hflk] at h; cases h | some fdef =>
        rw [hflk] at h; dsimp only at h
        cases ha : checkArgTypes (mkCtx recs chs fns rt) env fname fdef.params args with | error _ => rw [ha] at h; cases h | ok u =>
          cases u; rw [ha] at h; cases h
          refine evCall_of_body lk_check_expr rfl ?_
          change EvStmts [("e", .vChoice "Expr" "ECall" [.vText fname, .vList (encExprList args)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "e") checkExprArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_fn fns fname io))) ?_
          rw [hflk]
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))))) (ev_check_arg_types_of_mem io recs chs fns rt env fname fname fdef.params args (ev_check_arg_types_mem recs chs fns rt env args io) ha))) ?_
          exact evStmts_pure rfl
    | .eReadLine, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)
    | .eReadSource, ty, h => fun io => by cases h; exact evCall_of_body lk_check_expr rfl (evStmts_pure rfl)

  private theorem ev_check_arg_types_mem (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) (env : List (String × FType)) :
      ∀ (args : List Expr) (io : IOState) (e : Expr) (ty : FType), e ∈ args → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
        EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io)
    | [], _, _, _, hm, _ => by cases hm
    | e0 :: rest, io, e, ty, hm, h => by
      cases hm with
      | head => exact ev_check_expr recs chs fns rt env e0 ty h io
      | tail _ hr => exact ev_check_arg_types_mem recs chs fns rt env rest io e ty hr h

  private theorem ev_check_record_fields_mem (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) (env : List (String × FType)) :
      ∀ (args : List (String × Expr)) (io : IOState) (e : Expr) (ty : FType), (∃ k, (k, e) ∈ args) → checkExpr (mkCtx recs chs fns rt) env e = Except.ok ty →
        EvCall "check_expr" [encCheckCtx recs chs fns rt, encTypeEnv env, encExpr e] io (.vChoice "TyRes" "TyOk" [encFType ty], io)
    | [], _, _, _, ⟨_, hm⟩, _ => by cases hm
    | (k0, e0) :: rest, io, e, ty, ⟨k, hm⟩, h => by
      cases hm with
      | head => exact ev_check_expr recs chs fns rt env e0 ty h io
      | tail _ hr => exact ev_check_record_fields_mem recs chs fns rt env rest io e ty ⟨k, hr⟩ h
end

private def checkStmtArms : List (String × List String × List Stmt) :=
  stmtCheckArms (nthStmt 0 fn_check_stmt.body)

private def checkArmsWhileBody : List Stmt :=
  let s0 := match lookupArm checkStmtArms "SCheck" with | none => [] | some (_, b) => b
  let s1 := stmtCheckArmBody 1 (nthStmt 1 s0)
  let s2 := stmtCheckArmBody 0 (nthStmt 0 s1)
  let s3 := stmtCheckArmBody 1 (nthStmt 1 s2)
  let s4 := stmtCheckArmBody 1 (nthStmt 2 s3)
  let s5 := stmtCheckArmBody 1 (nthStmt 1 s4)
  stmtWhileBody (nthStmt 2 s5)

private theorem ev_check_stmts_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env0 : List (String × FType)) (ss0 : List Stmt) :
    ∀ (ss : List Stmt) (env env' : List (String × FType)) (curRet rRest : Bool),
      (∀ (s : Stmt) (e1 e2 : List (String × FType)) (r1 : Bool), s ∈ ss → checkStmt (mkCtx recs chs fns rt) e1 s = Except.ok (e2, r1) →
        EvCall "check_stmt" [encCheckCtx recs chs fns rt, encTypeEnv e1, encStmt s] io
          (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e2, .vBool r1], io)) →
      checkStmts (mkCtx recs chs fns rt) env ss = Except.ok (env', rRest) →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_ss")))
        (stmtWhileBody (nthStmt 3 fn_check_stmts.body))
        [("cur_ss", .vList (encStmts ss)), ("cur_ret", .vBool curRet), ("cur_env", encTypeEnv env),
         ("ss", .vList (encStmts ss0)), ("env", encTypeEnv env0), ("ctx", encCheckCtx recs chs fns rt)] io
        (.next [("cur_ss", .vList []), ("cur_ret", .vBool (curRet || rRest)), ("cur_env", encTypeEnv env'),
                ("ss", .vList (encStmts ss0)), ("env", encTypeEnv env0), ("ctx", encCheckCtx recs chs fns rt)] io) := by
  intro ss
  induction ss with
  | nil =>
    intro env env' curRet rRest _ h
    cases h
    have hor : (curRet || false) = curRet := by cases curRet <;> rfl
    rw [hor]
    exact evWhile_false (evExpr_pure rfl)
  | cons s rest ih =>
    intro env env' curRet rRest hcall h
    change (match checkStmt (mkCtx recs chs fns rt) env s with | Except.error err => Except.error err | Except.ok (e1, r1) => match checkStmts (mkCtx recs chs fns rt) e1 rest with | Except.error err => Except.error err | Except.ok (e2, r2) => Except.ok (e2, r1 || r2)) = Except.ok (env', rRest) at h
    cases hs : checkStmt (mkCtx recs chs fns rt) env s with
    | error _ => rw [hs] at h; cases h
    | ok p1 =>
      cases p1 with
      | mk e1 r1 =>
        rw [hs] at h; dsimp only at h
        cases hr : checkStmts (mkCtx recs chs fns rt) e1 rest with
        | error _ => rw [hr] at h; cases h
        | ok p2 =>
          cases p2 with
          | mk e2 r2 =>
            rw [hr] at h; cases h
            have hc := hcall s env e1 r1 (List.Mem.head rest) hs
            have hor : (curRet || (r1 || r2)) = ((curRet || r1) || r2) := by cases curRet <;> cases r1 <;> cases r2 <;> rfl
            rw [hor]
            have hbody : EvStmts
                [("cur_ss", .vList (encStmts (s :: rest))), ("cur_ret", .vBool curRet), ("cur_env", encTypeEnv env),
                 ("ss", .vList (encStmts ss0)), ("env", encTypeEnv env0), ("ctx", encCheckCtx recs chs fns rt)] io
                (stmtWhileBody (nthStmt 3 fn_check_stmts.body))
                (.next (envTrim 7 (("r1", .vBool r1) :: ("env2", encTypeEnv e1) :: ("sr", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e1, .vBool r1]) ::
                  [("cur_ss", .vList (encStmts rest)), ("cur_ret", .vBool (curRet || r1)), ("cur_env", encTypeEnv e1),
                   ("ss", .vList (encStmts ss0)), ("env", encTypeEnv env0), ("ctx", encCheckCtx recs chs fns rt)])) io) := by
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
              refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure ?_))
              cases curRet <;> cases r1 <;> rfl
            exact evWhile_true_next (evExpr_pure rfl) hbody (ih e1 env' (curRet || r1) r2 (fun x a b r hm hx => hcall x a b r (List.Mem.tail s hm) hx) hr)

private theorem ev_check_arms_loop (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (env : List (String × FType)) (cdef : ChoiceDef) (baseEnv : Env)
    (h_cdef : envLookup baseEnv "cdef" = some (encChoiceDef cdef))
    (h_env : envLookup baseEnv "env" = some (encTypeEnv env))
    (h_ctx : envLookup baseEnv "ctx" = some (encCheckCtx recs chs fns rt)) :
    ∀ (arms : List (String × List String × List Stmt)) (allRet rRest : Bool),
      (∀ (bd : List Stmt) (e1 e2 : List (String × FType)) (r1 : Bool),
        (∃ vn bs, (vn, bs, bd) ∈ arms) → checkStmts (mkCtx recs chs fns rt) e1 bd = Except.ok (e2, r1) →
        EvCall "check_stmts" [encCheckCtx recs chs fns rt, encTypeEnv e1, .vList (encStmts bd)] io
          (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e2, .vBool r1], io)) →
      checkCheckArms (mkCtx recs chs fns rt) env cdef arms = Except.ok rRest →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_a")))
        checkArmsWhileBody
        (("cur_a", .vList (encCheckArms arms)) :: ("all_ret", .vBool allRet) :: baseEnv) io
        (.next (("cur_a", .vList []) :: ("all_ret", .vBool (allRet && rRest)) :: baseEnv) io) := by
  intro arms
  induction arms with
  | nil =>
    intro allRet rRest _ h
    cases h
    have hand : (allRet && true) = allRet := by cases allRet <;> rfl
    rw [hand]
    exact evWhile_false (evExpr_pure rfl)
  | cons a rest ih =>
    intro allRet rRest hcall h
    cases a with
    | mk vn p =>
      cases p with
      | mk bs bd =>
        change (match lookupVariant cdef.variants vn with | none => _ | some vdef => match checkUniqueNames "When binder" bs [] with | Except.error err => Except.error err | Except.ok () => match bindVariantPayload env bs vdef.payload with | Except.error err => Except.error err | Except.ok env1 => match checkStmts (mkCtx recs chs fns rt) env1 bd with | Except.error err => Except.error err | Except.ok (_, r1) => match checkCheckArms (mkCtx recs chs fns rt) env cdef rest with | Except.error err => Except.error err | Except.ok r2 => Except.ok (r1 && r2)) = Except.ok rRest at h
        cases hvlk : lookupVariant cdef.variants vn with | none => rw [hvlk] at h; cases h | some vdef =>
          rw [hvlk] at h; dsimp only at h
          cases huq : checkUniqueNames "When binder" bs [] with | error _ => rw [huq] at h; cases h | ok u =>
            cases u; rw [huq] at h; dsimp only at h
            cases hbnd : bindVariantPayload env bs vdef.payload with | error _ => rw [hbnd] at h; cases h | ok env1 =>
              rw [hbnd] at h; dsimp only at h
              cases hbd : checkStmts (mkCtx recs chs fns rt) env1 bd with | error _ => rw [hbd] at h; cases h | ok p1 =>
                cases p1 with
                | mk env2 r1 =>
                  rw [hbd] at h; dsimp only at h
                  cases hrest : checkCheckArms (mkCtx recs chs fns rt) env cdef rest with | error _ => rw [hrest] at h; cases h | ok r2 =>
                    rw [hrest] at h; cases h
                    have hc := hcall bd env1 env2 r1 ⟨vn, bs, List.Mem.head rest⟩ hbd
                    have hand : (allRet && (r1 && r2)) = ((allRet && r1) && r2) := by cases allRet <;> cases r1 <;> cases r2 <;> rfl
                    rw [hand]
                    let armV := SFTVal.vRecord "CheckArm" [("variant", .vText vn), ("binders", .vList (bs.map .vText)), ("body", .vList (encStmts bd))]
                    let eAfter : Env :=
                      ("r_arm", .vBool r1) :: ("env_arm", encTypeEnv env2) :: ("arm_res", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env2, .vBool r1]) ::
                      ("dummy_r", .vBool false) :: ("arm_env", encTypeEnv env1) :: ("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                      ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                      ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv
                    have h_envSet_base : ∀ (pre : Env) (k : String) (v : SFTVal) (pre' : Env),
                        envSet pre k v = Except.ok pre' → envSet (pre ++ baseEnv) k v = Except.ok (pre' ++ baseEnv) := by
                      intro pre k v
                      induction pre with
                      | nil => intro _ hs; cases hs
                      | cons kv rpre ihp =>
                        intro pre' hs
                        change (if strEq kv.1 k = true then Except.ok ((kv.1, v) :: rpre) else match envSet rpre k v with | Except.error err => Except.error err | Except.ok t => Except.ok (kv :: t)) = Except.ok pre' at hs
                        change (if strEq kv.1 k = true then Except.ok ((kv.1, v) :: (rpre ++ baseEnv)) else match envSet (rpre ++ baseEnv) k v with | Except.error err => Except.error err | Except.ok t => Except.ok (kv :: t)) = Except.ok (pre' ++ baseEnv)
                        cases hkv : strEq kv.1 k with
                        | true => rw [hkv] at hs; cases hs; rfl
                        | false =>
                          rw [hkv] at hs
                          cases hsub : envSet rpre k v with
                          | error _ => rw [hsub] at hs; cases hs
                          | ok t => rw [hsub] at hs; cases hs; rw [ihp t hsub]; rfl
                    have hbody : EvStmts
                        (("cur_a", .vList (encCheckArms ((vn, bs, bd) :: rest))) :: ("all_ret", .vBool allRet) :: baseEnv) io
                        checkArmsWhileBody
                        (.next (envTrim (baseEnv.length + 4) (envTrim (baseEnv.length + 6) (envTrim (baseEnv.length + 7) (envTrim (baseEnv.length + 10) eAfter)))) io) := by
                      refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_field (evExpr_pure (by
                        change (match envLookup baseEnv "cdef" with | none => _ | some v => Except.ok (v, io)) = _
                        rw [h_cdef])) rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_variant cdef.variants vn io))) ?_
                      rw [hvlk]
                      refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unique_strs "When binder" bs huq io))) ?_
                      refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure (by
                        change (match envLookup baseEnv "env" with | none => _ | some v => Except.ok (v, io)) = _
                        rw [h_env])) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_bind_arm_payload env env1 bs vdef.payload hbnd io))) ?_
                      refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                      refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure (by
                        change (match envLookup baseEnv "ctx" with | none => _ | some v => Except.ok (v, io)) = _
                        rw [h_ctx])) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) hc)) ?_
                      refine evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl ?_)
                      cases r1 with
                      | true =>
                        have ha1 : (allRet && true) = allRet := by cases allRet <;> rfl
                        dsimp only [eAfter]; rw [ha1]
                        refine evStmts_skip_if (evExpr_pure rfl) ?_
                        exact evStmts_single_next (evStmt_set (evExpr_pure rfl) (h_envSet_base [_, _, _, _, _, _, _, _, _, _, _, _] "cur_a" (.vList (encCheckArms rest)) [_, _, _, _, _, _, _, _, _, _, _, _] rfl))
                      | false =>
                        have ha0 : (allRet && false) = false := by cases allRet <;> rfl
                        dsimp only [eAfter]; rw [ha0]
                        refine evStmts_cons_next (evStmt_if_true_eq (evExpr_pure rfl)
                          (evStmts_single_next (evStmt_set (evExpr_pure rfl) (h_envSet_base [_, _, _, _, _, _, _, _, _, _, _, _] "all_ret" (.vBool false) [_, _, _, _, _, _, _, _, _, _, _, _] rfl))) rfl) ?_
                        exact evStmts_single_next (evStmt_set (evExpr_pure rfl) (h_envSet_base [_, _, _, _, _, _, _, _, _, _, _, _] "cur_a" (.vList (encCheckArms rest)) [_, _, _, _, _, _, _, _, _, _, _, _] rfl))
                    have htr : envTrim (baseEnv.length + 2) (envTrim (baseEnv.length + 4) (envTrim (baseEnv.length + 6) (envTrim (baseEnv.length + 7) (envTrim (baseEnv.length + 10) eAfter)))) =
                        ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv := by
                      dsimp only [eAfter]
                      have h1 : envTrim (baseEnv.length + 10)
                          (("r_arm", .vBool r1) :: ("env_arm", encTypeEnv env2) :: ("arm_res", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env2, .vBool r1]) ::
                           ("dummy_r", .vBool false) :: ("arm_env", encTypeEnv env1) :: ("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                           ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) =
                          (("arm_res", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env2, .vBool r1]) ::
                           ("dummy_r", .vBool false) :: ("arm_env", encTypeEnv env1) :: ("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                           ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) :=
                        envTrim_prefix [_, _] _
                      rw [h1]
                      have h2 : envTrim (baseEnv.length + 7)
                          (("arm_res", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env2, .vBool r1]) ::
                           ("dummy_r", .vBool false) :: ("arm_env", encTypeEnv env1) :: ("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                           ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) =
                          (("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                           ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) :=
                        envTrim_prefix [_, _, _] _
                      rw [h2]
                      have h3 : envTrim (baseEnv.length + 6)
                          (("bnd", .vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env1, .vBool false]) ::
                           ("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) =
                          (("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) :=
                        envTrim_cons _ _
                      rw [h3]
                      have h4 : envTrim (baseEnv.length + 4)
                          (("uqb", .vChoice "UnitRes" "UnitOk" []) :: ("vdef", encVariantDef vdef) :: ("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) =
                          (("vlk", .vChoice "OptVariant" "SomeVariant" [encVariantDef vdef]) ::
                           ("arm", armV) :: ("cur_a", .vList (encCheckArms rest)) :: ("all_ret", .vBool (allRet && r1)) :: baseEnv) :=
                        envTrim_prefix [_, _] _
                      rw [h4]
                      exact envTrim_prefix [_, _] _
                    refine evWhile_true_next (evExpr_pure rfl) hbody ?_
                    have hlen1 : (("cur_a", .vList (encCheckArms ((vn, bs, bd) :: rest))) :: ("all_ret", .vBool allRet) :: baseEnv).length = baseEnv.length + 2 := rfl
                    rw [hlen1, htr]
                    exact ih (allRet && r1) r2 (fun x a b r ⟨v1, b1, hm⟩ hx => hcall x a b r ⟨v1, b1, List.Mem.tail (vn, bs, bd) hm⟩ hx) hrest

private theorem ev_check_stmts_of_mem (io : IOState) (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (ss : List Stmt) (env env' : List (String × FType)) (didRet : Bool)
    (hmem : ∀ (s : Stmt) (e1 e2 : List (String × FType)) (r1 : Bool),
      s ∈ ss → checkStmt (mkCtx recs chs fns rt) e1 s = Except.ok (e2, r1) →
      EvCall "check_stmt" [encCheckCtx recs chs fns rt, encTypeEnv e1, encStmt s] io
        (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e2, .vBool r1], io))
    (h : checkStmts (mkCtx recs chs fns rt) env ss = Except.ok (env', didRet)) :
    EvCall "check_stmts" [encCheckCtx recs chs fns rt, encTypeEnv env, .vList (encStmts ss)] io
      (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env', .vBool didRet], io) := by
  refine evCall_of_body lk_check_stmts rfl ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
  have hw := ev_check_stmts_loop io recs chs fns rt env ss ss env env' false didRet hmem h
  have hfalse : (false || didRet) = didRet := rfl
  rw [hfalse] at hw
  exact evStmts_cons_next (evStmt_while hw) (evStmts_pure rfl)

mutual
  theorem ev_check_stmt (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) :
      ∀ (s : Stmt) (env env' : List (String × FType)) (didRet : Bool),
        checkStmt (mkCtx recs chs fns rt) env s = Except.ok (env', didRet) →
        EvPureCall "check_stmt" [encCheckCtx recs chs fns rt, encTypeEnv env, encStmt s]
          (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env', .vBool didRet])
    | .sLet vname ev, env, env', didRet, h => fun io => by
      change (match lookupVarType env vname with | some _ => _ | none => match checkExpr (mkCtx recs chs fns rt) env ev with | Except.error err => Except.error err | Except.ok ty => Except.ok ((vname, ty) :: env, false)) = Except.ok (env', didRet) at h
      cases hlk : lookupVarType env vname with | some _ => rw [hlk] at h; cases h | none =>
        rw [hlk] at h
        cases he : checkExpr (mkCtx recs chs fns rt) env ev with | error _ => rw [he] at h; cases h | ok ty =>
          rw [he] at h; cases h
          refine evCall_of_body lk_check_stmt rfl ?_
          change EvStmts [("s", .vChoice "Stmt" "SLet" [.vText vname, encExpr ev]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_env env vname io))) ?_
          rw [hlk]
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env ev ty he io))) ?_
          exact evStmts_pure rfl
    | .sSet vname ev, env, env', didRet, h => fun io => by
      change (match lookupVarType env vname with | none => _ | some exp => match checkExpr (mkCtx recs chs fns rt) env ev with | Except.error err => Except.error err | Except.ok act => match expectTy (strApp "Set " vname) exp act with | Except.error err => Except.error err | Except.ok () => Except.ok (env, false)) = Except.ok (env', didRet) at h
      cases hlk : lookupVarType env vname with | none => rw [hlk] at h; cases h | some exp =>
        rw [hlk] at h
        cases he : checkExpr (mkCtx recs chs fns rt) env ev with | error _ => rw [he] at h; cases h | ok act =>
          rw [he] at h
          have ⟨hpe, hr⟩ := expectTy_match_ok h; subst hpe; cases hr
          refine evCall_of_body lk_check_stmt rfl ?_
          change EvStmts [("s", .vChoice "Stmt" "SSet" [.vText vname, encExpr ev]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_env env vname io))) ?_
          rw [hlk]
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env ev exp he io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          exact evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (valBeq (encFType exp) (encFType exp))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) rfl) (evStmts_pure rfl)
    | .sSay ev, env, env', didRet, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env ev with | Except.error err => Except.error err | Except.ok _ => Except.ok (env, false)) = Except.ok (env', didRet) at h
      cases he : checkExpr (mkCtx recs chs fns rt) env ev with | error _ => rw [he] at h; cases h | ok ty =>
        rw [he] at h; cases h
        refine evCall_of_body lk_check_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SSay" [encExpr ev]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env ev ty he io))) ?_
        exact evStmts_pure rfl
    | .sReturn ev, env, env', didRet, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env ev with | Except.error err => Except.error err | Except.ok act => match expectTy "Give back" rt act with | Except.error err => Except.error err | Except.ok () => Except.ok (env, true)) = Except.ok (env', didRet) at h
      cases he : checkExpr (mkCtx recs chs fns rt) env ev with | error _ => rw [he] at h; cases h | ok act =>
        rw [he] at h
        have ⟨hpe, hr⟩ := expectTy_match_ok h; subst hpe; cases hr
        refine evCall_of_body lk_check_stmt rfl ?_
        change EvStmts [("s", .vChoice "Stmt" "SReturn" [encExpr ev]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env ev rt he io))) ?_
        refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
        exact evStmts_skip_if (evExpr_un (evExpr_bin (evExpr_pure rfl) (evExpr_pure rfl) (by change Except.ok (SFTVal.vBool (valBeq (encFType rt) (encFType rt))) = _; rw [valBeq_encFType, ftypeBeq_refl_chk])) rfl) (evStmts_pure rfl)
    | .sIf cond tb eb, env, env', didRet, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env cond with | Except.error err => Except.error err | Except.ok cty => match expectTy "If condition" .tBool cty with | Except.error err => Except.error err | Except.ok () => match checkStmts (mkCtx recs chs fns rt) env tb with | Except.error err => Except.error err | Except.ok (_, r1) => match checkStmts (mkCtx recs chs fns rt) env eb with | Except.error err => Except.error err | Except.ok (_, r2) => Except.ok (env, r1 && r2)) = Except.ok (env', didRet) at h
      cases hc : checkExpr (mkCtx recs chs fns rt) env cond with | error _ => rw [hc] at h; cases h | ok cty =>
        rw [hc] at h; have ⟨hc1, h1⟩ := expectTy_match_ok h; subst hc1
        cases ht : checkStmts (mkCtx recs chs fns rt) env tb with | error _ => rw [ht] at h1; cases h1 | ok p1 =>
          cases p1 with | mk e1 r1 =>
            rw [ht] at h1
            cases he : checkStmts (mkCtx recs chs fns rt) env eb with | error _ => rw [he] at h1; cases h1 | ok p2 =>
              cases p2 with | mk e2 r2 =>
                rw [he] at h1; cases h1
                refine evCall_of_body lk_check_stmt rfl ?_
                change EvStmts [("s", .vChoice "Stmt" "SIf" [encExpr cond, .vList (encStmts tb), .vList (encStmts eb)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env cond .tBool hc io))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_skip_if (evExpr_pure rfl) ?_
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_stmts_of_mem io recs chs fns rt tb env e1 r1 (ev_check_stmts_mem recs chs fns rt tb io) ht))) ?_
                refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_stmts_of_mem io recs chs fns rt eb env e2 r2 (ev_check_stmts_mem recs chs fns rt eb io) he))) ?_
                exact evStmts_pure rfl
    | .sWhile cond body, env, env', didRet, h => fun io => by
      change (match checkExpr (mkCtx recs chs fns rt) env cond with | Except.error err => Except.error err | Except.ok cty => match expectTy "While condition" .tBool cty with | Except.error err => Except.error err | Except.ok () => match checkStmts (mkCtx recs chs fns rt) env body with | Except.error err => Except.error err | Except.ok _ => Except.ok (env, false)) = Except.ok (env', didRet) at h
      cases hc : checkExpr (mkCtx recs chs fns rt) env cond with | error _ => rw [hc] at h; cases h | ok cty =>
        rw [hc] at h; have ⟨hc1, h1⟩ := expectTy_match_ok h; subst hc1
        cases hb : checkStmts (mkCtx recs chs fns rt) env body with | error _ => rw [hb] at h1; cases h1 | ok p1 =>
          cases p1 with | mk e1 r1 =>
            rw [hb] at h1; cases h1
            refine evCall_of_body lk_check_stmt rfl ?_
            change EvStmts [("s", .vChoice "Stmt" "SWhile" [encExpr cond, .vList (encStmts body)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env cond .tBool hc io))) ?_
            refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
            refine evStmts_skip_if (evExpr_pure rfl) ?_
            refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_stmts_of_mem io recs chs fns rt body env e1 r1 (ev_check_stmts_mem recs chs fns rt body io) hb))) ?_
            exact evStmts_pure rfl
    | .sCheck scrut arms, env, env', didRet, h => fun io => by
      unfold checkStmt at h
      cases hsc : checkExpr (mkCtx recs chs fns rt) env scrut with | error _ => rw [hsc] at h; cases h | ok sty =>
        rw [hsc] at h; dsimp only at h
        cases sty with
        | tCount => cases h | tPart => cases h | tRatio => cases h | tScalar => cases h
        | tBool => cases h | tText => cases h | tList _ => cases h | tRecord _ => cases h
        | tChoice cname =>
          dsimp only [mkCtx] at h
          cases hclk : lookupChoice chs cname with | none => rw [hclk] at h; cases h | some cdef =>
            rw [hclk] at h; dsimp only at h
            cases huq : checkUniqueNames "When arm" (arms.map Prod.fst) [] with | error _ => rw [huq] at h; cases h | ok u1 =>
              cases u1; rw [huq] at h; dsimp only at h
              cases hcov : checkAllVariantsCovered cname (arms.map Prod.fst) cdef.variants with | error _ => rw [hcov] at h; cases h | ok u2 =>
                cases u2; rw [hcov] at h; dsimp only at h
                cases ha : checkCheckArms (mkCtx recs chs fns rt) env cdef arms with
                | error _ =>
                  have ha0 : checkCheckArms ⟨recs, chs, fns.map (fun f => ⟨f.name, f.params, f.retType⟩), rt⟩ env cdef arms = Except.error _ := ha
                  rw [ha0] at h; cases h
                | ok allRet =>
                  have ha0 : checkCheckArms ⟨recs, chs, fns.map (fun f => ⟨f.name, f.params, f.retType⟩), rt⟩ env cdef arms = Except.ok allRet := ha
                  rw [ha0] at h; cases h
                  refine evCall_of_body lk_check_stmt rfl ?_
                  change EvStmts [("s", .vChoice "Stmt" "SCheck" [encExpr scrut, .vList (encCheckArms arms)]), ("env", encTypeEnv env), ("ctx", encCheckCtx recs chs fns rt)] io [.sCheck (.eVar "s") checkStmtArms] _
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_expr recs chs fns rt env scrut (.tChoice cname) hsc io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_choice chs cname io))) ?_
                  rw [hclk]
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_arm_names arms io))) ?_
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_check_unique_strs "When arm" (arms.map Prod.fst) huq io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_all_variants_covered cname (arms.map Prod.fst) cdef.variants hcov io))) ?_
                  refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
                  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                  refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
                  exact evStmts_cons_next (evStmt_while (ev_check_arms_loop io recs chs fns rt env cdef _ rfl rfl rfl arms true didRet (ev_check_arms_mem recs chs fns rt arms io) ha)) (evStmts_pure rfl)

  private theorem ev_check_stmts_mem (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) :
      ∀ (ss : List Stmt) (io : IOState) (s : Stmt) (e1 e2 : List (String × FType)) (r1 : Bool),
        s ∈ ss → checkStmt (mkCtx recs chs fns rt) e1 s = Except.ok (e2, r1) →
        EvCall "check_stmt" [encCheckCtx recs chs fns rt, encTypeEnv e1, encStmt s] io
          (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e2, .vBool r1], io)
    | [], _, _, _, _, _, hm, _ => by cases hm
    | s0 :: rest, io, s, e1, e2, r1, hm, h => by
      cases hm with
      | head => exact ev_check_stmt recs chs fns rt s0 e1 e2 r1 h io
      | tail _ hr => exact ev_check_stmts_mem recs chs fns rt rest io s e1 e2 r1 hr h

  private theorem ev_check_arms_mem (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType) :
      ∀ (arms : List (String × List String × List Stmt)) (io : IOState) (bd : List Stmt) (e1 e2 : List (String × FType)) (r1 : Bool),
        (∃ vn bs, (vn, bs, bd) ∈ arms) → checkStmts (mkCtx recs chs fns rt) e1 bd = Except.ok (e2, r1) →
        EvCall "check_stmts" [encCheckCtx recs chs fns rt, encTypeEnv e1, .vList (encStmts bd)] io
          (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv e2, .vBool r1], io)
    | [], _, _, _, _, _, ⟨_, _, hm⟩, _ => by cases hm
    | (v0, b0, bd0) :: rest, io, bd, e1, e2, r1, ⟨vn, bs, hm⟩, h => by
      cases hm with
      | head => exact ev_check_stmts_of_mem io recs chs fns rt bd0 e1 e2 r1 (ev_check_stmts_mem recs chs fns rt bd0 io) h
      | tail _ hr => exact ev_check_arms_mem recs chs fns rt rest io bd e1 e2 r1 ⟨vn, bs, hr⟩ h
end

theorem ev_check_stmts (recs : List RecordDef) (chs : List ChoiceDef) (fns : List FnDef) (rt : FType)
    (ss : List Stmt) (env env' : List (String × FType)) (didRet : Bool)
    (h : checkStmts (mkCtx recs chs fns rt) env ss = Except.ok (env', didRet)) :
    EvPureCall "check_stmts" [encCheckCtx recs chs fns rt, encTypeEnv env, .vList (encStmts ss)]
      (.vChoice "CheckStmtRes" "CheckStmtOk" [encTypeEnv env', .vBool didRet]) :=
  fun io => ev_check_stmts_of_mem io recs chs fns rt ss env env' didRet (ev_check_stmts_mem recs chs fns rt ss io) h

private theorem ev_check_fns_loop (io : IOState) (p p2 : Program) (mfn : FnDef) :
    ∀ (fns : List FnDef),
      checkFnDefs p2.records p2.choices (programFnSigs p2) fns = Except.ok () →
      EvWhile (.eUn .uNot (.eUn .uListEmpty (.eVar "cur_f")))
        (stmtWhileBody (nthStmt 2 (stmtCheckArmBody 1 (nthStmt 1 (stmtCheckArmBody 1 (nthStmt 1 fn_check_program.body))))))
        [("cur_f", .vList (fns.map encFnDef)), ("mfn", encFnDef mfn),
         ("mlk", .vChoice "OptFn" "SomeFn" [encFnDef mfn]), ("p2", encProgram p2),
         ("nr", .vChoice "ProgRes" "ProgOk" [encProgram p2]), ("p", encProgram p)] io
        (.next [("cur_f", .vList []), ("mfn", encFnDef mfn),
                ("mlk", .vChoice "OptFn" "SomeFn" [encFnDef mfn]), ("p2", encProgram p2),
                ("nr", .vChoice "ProgRes" "ProgOk" [encProgram p2]), ("p", encProgram p)] io) := by
  intro fns
  induction fns with
  | nil => intro _; exact evWhile_false (evExpr_pure rfl)
  | cons fn rest ih =>
    intro h
    change (match checkFnDef p2.records p2.choices (programFnSigs p2) fn with | Except.error err => Except.error err | Except.ok () => checkFnDefs p2.records p2.choices (programFnSigs p2) rest) = Except.ok () at h
    cases hf : checkFnDef p2.records p2.choices (programFnSigs p2) fn with
    | error _ => rw [hf] at h; cases h
    | ok u =>
      cases u; rw [hf] at h; dsimp only at h
      unfold checkFnDef programFnSigs fnSigOf at hf; dsimp only at hf
      cases hs : checkStmts (mkCtx p2.records p2.choices p2.functions fn.retType) fn.params fn.body with
      | error _ => unfold mkCtx at hs; rw [hs] at hf; cases hf
      | ok res =>
        cases res with
        | mk endEnv didRet =>
          have hs0 : checkStmts ⟨p2.records, p2.choices, p2.functions.map (fun f => ⟨f.name, f.params, f.retType⟩), fn.retType⟩ fn.params fn.body = Except.ok (endEnv, didRet) := hs
          rw [hs0] at hf; dsimp only at hf
          cases didRet with
          | false => cases hf
          | true =>
            apply evWhile_true_next (evExpr_pure rfl)
            · refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_params_to_env fn.params io))) ?_
              refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)))) (ev_check_stmts p2.records p2.choices p2.functions fn.retType fn.body fn.params endEnv true hs io))) ?_
              exact evStmts_single_next (evStmt_check_next (evExpr_pure rfl) rfl rfl (evStmts_pure rfl))
            · exact ih h

/-- **Stage 4 Equivalence Theorem (`check_program`, Zero Axioms)**:
    For EVERY FoldProse program `p` accepted by the reference Lean checker `Checker.checkProgram`,
    the self-hosted compiler's `check_program` returns `ProgOk (encProgram p')` with the exact
    same normalized AST `p'`. -/
theorem ev_check_program (p p' : Program) (h : checkProgram p = Except.ok p') :
    EvPureCall "check_program" [encProgram p] (.vChoice "ProgRes" "ProgOk" [encProgram p']) := fun io => by
  unfold checkProgram at h
  cases hn : normalizeProgram p with | error _ => rw [hn] at h; cases h | ok p2 =>
    rw [hn] at h
    dsimp only at h
    unfold programFnSigs fnSigOf at h
    rw [lookupFnSig_map_eq p2.functions "main"] at h
    cases hmlk : lookupFn p2.functions "main" with | none => rw [hmlk] at h; cases h | some mfn =>
      rw [hmlk] at h; dsimp only at h
      cases hmp : mfn.params with
      | cons _ _ => rw [hmp] at h; cases h
      | nil =>
        rw [hmp] at h; dsimp only at h
        cases hcf : checkFnDefs p2.records p2.choices (programFnSigs p2) p2.functions with
        | error _ =>
          have hcf0 : checkFnDefs p2.records p2.choices (p2.functions.map (fun f => ⟨f.name, f.params, f.retType⟩)) p2.functions = Except.error _ := hcf
          rw [hcf0] at h; cases h
        | ok u =>
          cases u
          have hcf0 : checkFnDefs p2.records p2.choices (p2.functions.map (fun f => ⟨f.name, f.params, f.retType⟩)) p2.functions = Except.ok PUnit.unit := hcf
          rw [hcf0] at h; cases h
          refine evCall_of_body lk_check_program rfl ?_
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _)) (ev_normalize_program p p' hn io))) ?_
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_cons_next (evStmt_let (evExpr_call (evExprList_cons (evExpr_pure rfl) (evExprList_cons (evExpr_pure rfl) (evExprList_nil _ _))) (ev_lookup_fn p'.functions "main" io))) ?_
          rw [hmlk]
          refine evStmts_cons_ret (evStmt_check_ret (evExpr_pure rfl) rfl rfl ?_)
          refine evStmts_skip_if (evExpr_un (evExpr_un (evExpr_field (evExpr_pure rfl) (by change Except.ok (SFTVal.vList (mfn.params.map encFieldDecl)) = _; rw [hmp])) rfl) rfl) ?_
          refine evStmts_cons_next (evStmt_let (evExpr_pure rfl)) ?_
          exact evStmts_cons_next (evStmt_while (ev_check_fns_loop io p p' mfn p'.functions hcf)) (evStmts_pure rfl)

end SFT.Applications.FoldProse.SelfHostChecker
