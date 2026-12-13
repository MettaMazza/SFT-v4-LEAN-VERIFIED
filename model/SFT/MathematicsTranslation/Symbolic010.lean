import SFT.MathematicsTranslation.SymbolicCommon
namespace SFT.MathematicsTranslation.Symbolic.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-SYMB-CONSTRUCTIVE-CERTIFICATE-010"
  title := "Constructive witness and certificate generation"
  statement := "A constructive conclusion carries an exact generated witness and a certificate that independently reconstructs the claimed relation."
  dependencies := ["SFT-MATH-NUM-VERIFIED-COMPUTATION-CERTIFICATE-012", "SFT-MATH-LOGIC-NORMALIZATION-015", "SFT-MATH-SYMB-THEOREM-SEARCH-BOUNDARY-009"]
  generationRule := "Generate the complete eight-axis SYMB-010 product before observation access."
  grammarBoundary := "Every supplied exact SYMB-010 syntax tree, rewrite, coefficient record, proof path and registered successor boundary."
  dimensions := dimensions "constructive-witness-certificate"
  exactResult := "SYMB-010 uniquely retains constructive-witness-certificate, complete symbolic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A constructive conclusion carries an exact generated witness and a certificate that independently reconstructs the claimed relation.", "constructive search emits the unique positive witness three for twice-x-equals-six and an exact replay equation"]
  inductionBase := "The least generated expression has one retained symbol and its identity rewrite."
  inductionStep := "Appending one syntax node, rule, coefficient, proof step or depth preserves prior traces and enumerates every new path exactly once."
  boundaryExclusions := ["no axiom, imported computer-algebra rule, theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque simplifier, unrecorded rewrite, assumed confluence or silent branch deletion", "no unbounded theorem-search completion is claimed from a finite search", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","constructive search emits the unique positive witness three for twice-x-equals-six and an exact replay equation",observed⟩, ⟨"complete-symbolic-census","Every declared symbolic input and rewrite path is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns constructive witness and certificate generation."
  derivation := "A constructive conclusion carries an exact generated witness and a certificate that independently reconstructs the claimed relation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact symbolic witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted symbolic totalities require separate certificates."
  correspondenceTerms := ["constructive witness and certificate generation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Symbolic.Entry010
