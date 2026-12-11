import SFT.MathematicsTranslation.SymbolicCommon
namespace SFT.MathematicsTranslation.Symbolic.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-SYMB-GENERATING-FUNCTION-TRANSFORM-006"
  title := "Generating-function transforms"
  statement := "A generating function is a finite exact coefficient record whose product is forced by complete degree-wise convolution."
  dependencies := ["SFT-MATH-NUM-VERIFIED-COMPUTATION-CERTIFICATE-012", "SFT-MATH-LOGIC-NORMALIZATION-015", "SFT-MATH-SYMB-REWRITE-TERMINATION-CONFLUENCE-005"]
  generationRule := "Generate the complete eight-axis SYMB-006 product before observation access."
  grammarBoundary := "Every supplied exact SYMB-006 syntax tree, rewrite, coefficient record, proof path and registered successor boundary."
  dimensions := dimensions "finite-coefficient-transform"
  exactResult := "SYMB-006 uniquely retains finite-coefficient-transform, complete symbolic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A generating function is a finite exact coefficient record whose product is forced by complete degree-wise convolution.", "finite generating-support multiplication is exactly coefficient convolution"]
  inductionBase := "The least generated expression has one retained symbol and its identity rewrite."
  inductionStep := "Appending one syntax node, rule, coefficient, proof step or depth preserves prior traces and enumerates every new path exactly once."
  boundaryExclusions := ["no axiom, imported computer-algebra rule, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque simplifier, unrecorded rewrite, assumed confluence or silent branch deletion", "no unbounded theorem-search completion is claimed from a finite search", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","finite generating-support multiplication is exactly coefficient convolution",observed⟩, ⟨"complete-symbolic-census","Every declared symbolic input and rewrite path is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns generating-function transforms."
  derivation := "A generating function is a finite exact coefficient record whose product is forced by complete degree-wise convolution."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact symbolic witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted symbolic totalities require separate certificates."
  correspondenceTerms := ["generating-function transforms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Symbolic.Entry006
