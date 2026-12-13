import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-HIERARCHICAL-TYPED-SYMBOL-010"
  title := "Hierarchical and typed symbols"
  statement := "A typed symbol retains its type label and a value from exactly that type's generated fibre; hierarchical symbols recursively retain every enclosing boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-PRODUCT-ALPHABET-009"]
  generationRule := "Generate the complete eight-axis SYMREP-010 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-010 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "source-bound-dependent-symbol"
  exactResult := "SYMREP-010 uniquely retains source-bound-dependent-symbol, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A typed symbol retains its type label and a value from exactly that type's generated fibre; hierarchical symbols recursively retain every enclosing boundary.", "typed symbols retain their fibre and reject cross-fibre values"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","typed symbols retain their fibre and reject cross-fibre values",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns hierarchical and typed symbols and forbids omission or duplicate ownership."
  derivation := "A typed symbol retains its type label and a value from exactly that type's generated fibre; hierarchical symbols recursively retain every enclosing boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["hierarchical and typed symbols"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry010
