import SFT.MathematicsTranslation.SymbolicCommon
namespace SFT.MathematicsTranslation.Symbolic.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-SYMB-SIMPLIFICATION-PROVENANCE-002"
  title := "Exact simplification with provenance"
  statement := "Every simplification retains its input, ordered rewrite steps, output and independently replayable provenance."
  dependencies := ["SFT-MATH-NUM-VERIFIED-COMPUTATION-CERTIFICATE-012", "SFT-MATH-LOGIC-NORMALIZATION-015", "SFT-MATH-SYMB-CANONICAL-EXPRESSION-001"]
  generationRule := "Generate the complete eight-axis SYMB-002 product before observation access."
  grammarBoundary := "Every supplied exact SYMB-002 syntax tree, rewrite, coefficient record, proof path and registered successor boundary."
  dimensions := dimensions "trace-retaining-simplification"
  exactResult := "SYMB-002 uniquely retains trace-retaining-simplification, complete symbolic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Every simplification retains its input, ordered rewrite steps, output and independently replayable provenance.", "exact simplification returns x and retains both ordered rewrite reasons"]
  inductionBase := "The least generated expression has one retained symbol and its identity rewrite."
  inductionStep := "Appending one syntax node, rule, coefficient, proof step or depth preserves prior traces and enumerates every new path exactly once."
  boundaryExclusions := ["no axiom, imported computer-algebra rule, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque simplifier, unrecorded rewrite, assumed confluence or silent branch deletion", "no unbounded theorem-search completion is claimed from a finite search", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact simplification returns x and retains both ordered rewrite reasons",observed⟩, ⟨"complete-symbolic-census","Every declared symbolic input and rewrite path is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact simplification with provenance."
  derivation := "Every simplification retains its input, ordered rewrite steps, output and independently replayable provenance."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact symbolic witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted symbolic totalities require separate certificates."
  correspondenceTerms := ["exact simplification with provenance"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Symbolic.Entry002
