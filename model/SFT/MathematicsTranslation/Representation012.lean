import SFT.MathematicsTranslation.RepresentationCommon
namespace SFT.MathematicsTranslation.Representation.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-SYMREP-AMBIGUITY-ALTERNATIVES-012"
  title := "Ambiguity detection and retained alternatives"
  statement := "Ambiguity exists exactly when complete parsing returns more than one source word; every alternative is retained and no preferred parse is silently selected."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-QUANTUM-CORRESPONDENCE-001", "SFT-INFO-SYMREP-CONVERSION-TRANSDUCTION-011"]
  generationRule := "Generate the complete eight-axis SYMREP-012 product before observation access."
  grammarBoundary := "Every positive finite SYMREP-012 alphabet, code, grammar, relation and registered successor boundary."
  dimensions := dimensions "complete-alternative-parse-ledger"
  exactResult := "SYMREP-012 uniquely retains complete-alternative-parse-ledger, complete representation custody, root forcing, post-registry observation and no extra rule."
  laws := ["Ambiguity exists exactly when complete parsing returns more than one source word; every alternative is retained and no preferred parse is silently selected.", "an ambiguous stream preserves both lawful parses rather than selecting one"]
  inductionBase := "The least representation contains one canonical symbol, one retained identity and one total observation row."
  inductionStep := "Appending one canonical symbol, code unit, grammar step, relation row or type fibre preserves prior records and generates every new representation relation exactly once."
  boundaryExclusions := ["no axiom, imported information model, coding theorem answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no imported semantic meaning, frequency prior or stochastic cause", "no sampled alphabet, hidden parse, omitted relation or unregistered infinite carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","an ambiguous stream preserves both lawful parses rather than selecting one",observed⟩, ⟨"complete-representation-census","Every declared symbol, codeword, parse, relation and boundary is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns ambiguity detection and retained alternatives and forbids omission or duplicate ownership."
  derivation := "Ambiguity exists exactly when complete parsing returns more than one source word; every alternative is retained and no preferred parse is silently selected."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact representation witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite representation and successor grammar; semantics, physical magnitudes and operational computation remain with their owning branches."
  correspondenceTerms := ["ambiguity detection and retained alternatives"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Representation.Entry012
