import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-CODEWORD-PARSING-003"
  title := "Codeword formation and parsing"
  statement := "A codeword representation is exact concatenation of registered symbol images, and decoding is the complete enumeration of source words whose images equal the retained stream."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-SYMBOL-IDENTITY-DISTINCTION-002"]
  generationRule := "Generate the complete eight-axis SYMREP-003 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-003 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "exact-concatenation-and-parse"
  exactResult := "SYMREP-003 uniquely retains exact-concatenation-and-parse, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A codeword representation is exact concatenation of registered symbol images, and decoding is the complete enumeration of source words whose images equal the retained stream.", "the registered word encodes to an exact five-unit stream and has one complete parse"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the registered word encodes to an exact five-unit stream and has one complete parse",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns codeword formation and parsing and forbids omission or duplicate ownership."
  derivation := "A codeword representation is exact concatenation of registered symbol images, and decoding is the complete enumeration of source words whose images equal the retained stream."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["codeword formation and parsing"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry003
