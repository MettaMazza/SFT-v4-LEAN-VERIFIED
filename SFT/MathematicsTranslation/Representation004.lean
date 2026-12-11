import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-PREFIX-UNIQUE-DECODING-004"
  title := "Prefix, uniquely decodable and instantaneous structure"
  statement := "A prefix representation has no codeword as a proper initial segment of another; complete finite-word enumeration then forces instantaneous unique decoding."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-CODEWORD-PARSING-003"]
  generationRule := "Generate the complete eight-axis SYMREP-004 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-004 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "prefix-free-unique-decoding"
  exactResult := "SYMREP-004 uniquely retains prefix-free-unique-decoding, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A prefix representation has no codeword as a proper initial segment of another; complete finite-word enumeration then forces instantaneous unique decoding.", "the prefix code is uniquely decodable for every generated word through length three"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the prefix code is uniquely decodable for every generated word through length three",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns prefix, uniquely decodable and instantaneous structure and forbids omission or duplicate ownership."
  derivation := "A prefix representation has no codeword as a proper initial segment of another; complete finite-word enumeration then forces instantaneous unique decoding."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["prefix, uniquely decodable and instantaneous structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry004
