import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry001
def group := "SEMX"
def slug := "abstract-syntax-trees-and-well-formed-program-terms"
def observed : Bool := SemanticsObservations.observation 1
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-AST-WELL-FORMED-001"
  title := "Abstract syntax trees and well-formed program terms"
  statement := "Program syntax is the complete generated tree of constructor labels and child positions; a term is well formed exactly when every constructor has its declared arity and every name occurrence is lawful at its scope."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-SYNTAX-001"]
  generationRule := "Generate the complete eight-axis SEMX-001 product before observation access."
  grammarBoundary := "Every positive finite SEMX-001 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "canonical-well-formed-syntax"
  exactResult := "SEMX-001 uniquely retains canonical-well-formed-syntax, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Program syntax is the complete generated tree of constructor labels and child positions; a term is well formed exactly when every constructor has its declared arity and every name occurrence is lawful at its scope.", "ast_well_formed"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","ast_well_formed",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns abstract syntax trees and well-formed program terms and forbids omission or duplicate ownership."
  derivation := "Program syntax is the complete generated tree of constructor labels and child positions; a term is well formed exactly when every constructor has its declared arity and every name occurrence is lawful at its scope."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["abstract syntax trees and well-formed program terms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry001
