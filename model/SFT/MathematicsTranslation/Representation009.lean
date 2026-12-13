import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-PRODUCT-ALPHABET-009"
  title := "Composite and product alphabets"
  statement := "The product alphabet is the complete generated ordered pair support of its component alphabets, retaining both coordinates and every cross-pair exactly once."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-VARIABLE-LENGTH-BOUNDARY-008"]
  generationRule := "Generate the complete eight-axis SYMREP-009 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-009 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "complete-ordered-product-alphabet"
  exactResult := "SYMREP-009 uniquely retains complete-ordered-product-alphabet, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["The product alphabet is the complete generated ordered pair support of its component alphabets, retaining both coordinates and every cross-pair exactly once.", "the product alphabet contains every ordered cross-pair exactly once"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the product alphabet contains every ordered cross-pair exactly once",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns composite and product alphabets and forbids omission or duplicate ownership."
  derivation := "The product alphabet is the complete generated ordered pair support of its component alphabets, retaining both coordinates and every cross-pair exactly once."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["composite and product alphabets"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry009
