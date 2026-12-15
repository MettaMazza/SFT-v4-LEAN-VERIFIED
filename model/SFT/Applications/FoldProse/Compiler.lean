import SFT.Applications.FoldProse.VM

/-!
# FoldProse Layer 11: AST-to-SFT-VM Compiler

Zero-axiom constructive lowering from typechecked plain-English Fluid Prose ASTs
(`Syntax.Program`) into prefix-free `SFT-VM` stack bytecode (`Bytecode.VMProgram`)
and canonical `.sftbc` wire representation.
-/

namespace SFT.Applications.FoldProse.Compiler

open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Parser
open SFT.Applications.FoldProse.Checker
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM

mutual
  def compileExpr : Expr → List Instr
    | .eCount c => [.iPushCount c]
    | .ePart p => [.iPushPart p]
    | .eRatio r => [.iPushRatio r]
    | .eEmptyOne => [.iPushEmptyOne]
    | .eBool b => [.iPushBool b]
    | .eText s => [.iPushText s]
    | .eEmptyList _ => [.iPushEmptyList]
    | .eVar name => [.iLoadVar name]
    | .eUn op arg => compileExpr arg ++ [.iUnOp op]
    | .eBin op l r => compileExpr l ++ compileExpr r ++ [.iBinOp op]
    | .eListSet xs pos v => compileExpr xs ++ compileExpr pos ++ compileExpr v ++ [.iListSet]
    | .eTextSlice txt start len => compileExpr txt ++ compileExpr start ++ compileExpr len ++ [.iTextSlice]
    | .eRecord rname fargs => compileFieldExprs fargs ++ [.iMakeRecord rname (fargs.map Prod.fst)]
    | .eField target fname => compileExpr target ++ [.iGetField fname]
    | .eChoice cname vname args => compileExprList args ++ [.iMakeChoice cname vname args.length]
    | .eCall fname args => compileExprList args ++ [.iCall fname args.length]
    | .eReadLine => [.iReadLine]
    | .eReadSource => [.iReadSource]

  def compileFieldExprs : List (String × Expr) → List Instr
    | [] => []
    | (_, e) :: rest => compileExpr e ++ compileFieldExprs rest

  def compileExprList : List Expr → List Instr
    | [] => []
    | e :: rest => compileExpr e ++ compileExprList rest
end

mutual
  def compileStmt : Stmt → List Instr
    | .sLet v e => compileExpr e ++ [.iLetVar v]
    | .sSet v e => compileExpr e ++ [.iSetVar v]
    | .sSay e => compileExpr e ++ [.iSay]
    | .sReturn e => compileExpr e ++ [.iReturn]
    | .sIf cond tb eb => compileExpr cond ++ [.iIf (compileStmts tb) (compileStmts eb)]
    | .sWhile cond body => [.iWhile (compileExpr cond) (compileStmts body)]
    | .sCheck scrut arms => compileExpr scrut ++ [.iCheck (compileCheckArms arms)]

  def compileStmts : List Stmt → List Instr
    | [] => []
    | s :: rest => compileStmt s ++ compileStmts rest

  def compileCheckArms : List (String × List String × List Stmt) →
      List (String × List String × List Instr)
    | [] => []
    | (vname, binders, body) :: rest => (vname, binders, compileStmts body) :: compileCheckArms rest
end

def compileFn (f : FnDef) : VMFn :=
  ⟨f.name, f.params.map Prod.fst, compileStmts f.body⟩

def compileProgram (p : Program) : VMProgram :=
  ⟨p.functions.map compileFn⟩

def compileSourceToVM (src : String) : Except String VMProgram :=
  match parseSource src with
  | .error e => .error e
  | .ok ast =>
    match checkProgram ast with
    | .error e => .error e
    | .ok checkedAst => .ok (compileProgram checkedAst)

def compileSource (src : String) : Except String String :=
  match compileSourceToVM src with
  | .error e => .error e
  | .ok vmp => .ok (encodeProgram vmp)

theorem compileSampleHelloMatches :
    compileProgram SFT.Applications.FoldProse.EmitProse.sampleHelloAst = sampleHelloVM := rfl

end SFT.Applications.FoldProse.Compiler
