import SFT.MathematicsTranslation.SymbolicCommon
namespace SFT.MathematicsTranslation.Symbolic.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-SYMB-REWRITE-TERMINATION-CONFLUENCE-005"
  title := "Rewrite termination and confluence interface"
  statement := "A rewriting system closes only with a decreasing termination witness and agreement of every declared critical rewrite path."
  dependencies := ["SFT-MATH-NUM-VERIFIED-COMPUTATION-CERTIFICATE-012", "SFT-MATH-LOGIC-NORMALIZATION-015", "SFT-MATH-SYMB-EQUATION-SOLVING-004"]
  generationRule := "Generate the complete eight-axis SYMB-005 product before observation access."
  grammarBoundary := "Every supplied exact SYMB-005 syntax tree, rewrite, coefficient record, proof path and registered successor boundary."
  dimensions := dimensions "decreasing-confluent-rewrite-record"
  exactResult := "SYMB-005 uniquely retains decreasing-confluent-rewrite-record, complete symbolic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A rewriting system closes only with a decreasing termination witness and agreement of every declared critical rewrite path.", "inner-first and outer-first lawful rewrites of the declared term terminate at the same canonical x record"]
  inductionBase := "The least generated expression has one retained symbol and its identity rewrite."
  inductionStep := "Appending one syntax node, rule, coefficient, proof step or depth preserves prior traces and enumerates every new path exactly once."
  boundaryExclusions := ["no axiom, imported computer-algebra rule, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque simplifier, unrecorded rewrite, assumed confluence or silent branch deletion", "no unbounded theorem-search completion is claimed from a finite search", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","inner-first and outer-first lawful rewrites of the declared term terminate at the same canonical x record",observed⟩, ⟨"complete-symbolic-census","Every declared symbolic input and rewrite path is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns rewrite termination and confluence interface."
  derivation := "A rewriting system closes only with a decreasing termination witness and agreement of every declared critical rewrite path."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact symbolic witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted symbolic totalities require separate certificates."
  correspondenceTerms := ["rewrite termination and confluence interface"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Symbolic.Entry005
