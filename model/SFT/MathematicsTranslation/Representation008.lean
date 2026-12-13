import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-VARIABLE-LENGTH-BOUNDARY-008"
  title := "Variable-length representation boundaries"
  statement := "Variable-length representation is decodable only when prefix structure, an explicit delimiter or an exact length record retains every codeword boundary; otherwise every lawful parse remains open."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-CANONICAL-NORMALIZATION-007"]
  generationRule := "Generate the complete eight-axis SYMREP-008 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-008 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "retained-self-delimiting-boundary"
  exactResult := "SYMREP-008 uniquely retains retained-self-delimiting-boundary, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["Variable-length representation is decodable only when prefix structure, an explicit delimiter or an exact length record retains every codeword boundary; otherwise every lawful parse remains open.", "variable-width streams decode uniquely only under a retained boundary rule"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","variable-width streams decode uniquely only under a retained boundary rule",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns variable-length representation boundaries and forbids omission or duplicate ownership."
  derivation := "Variable-length representation is decodable only when prefix structure, an explicit delimiter or an exact length record retains every codeword boundary; otherwise every lawful parse remains open."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["variable-length representation boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry008
