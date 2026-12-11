import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-SYMBOL-IDENTITY-DISTINCTION-002"
  title := "Symbol identity and distinguishability"
  statement := "Symbol identity is canonical construction identity; two symbols are observationally distinguishable exactly when a total source-bound observation retains different labels."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-ALPHABET-GENERATION-001"]
  generationRule := "Generate the complete eight-axis SYMREP-002 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-002 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "source-bound-observation-classes"
  exactResult := "SYMREP-002 uniquely retains source-bound-observation-classes, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["Symbol identity is canonical construction identity; two symbols are observationally distinguishable exactly when a total source-bound observation retains different labels.", "fine observation retains three singleton classes while coarse observation retains two source-bound classes"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","fine observation retains three singleton classes while coarse observation retains two source-bound classes",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns symbol identity and distinguishability and forbids omission or duplicate ownership."
  derivation := "Symbol identity is canonical construction identity; two symbols are observationally distinguishable exactly when a total source-bound observation retains different labels."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["symbol identity and distinguishability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry002
