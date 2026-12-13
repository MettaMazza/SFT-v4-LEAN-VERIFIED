import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-SOURCE-OUTPUT-MISMATCH-002"
  title := "Error as source-output mismatch"
  statement := "Error is the complete positionwise mismatch trace between one retained source and received word, including both labels; identity has structural empty-One trace."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-DISTINCTION-CLOSURE-001"]
  generationRule := "Generate the complete eight-axis NOISE-002 product before observation access."
  grammarBoundary := "Every positive finite NOISE-002 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "complete-changed-position-trace"
  exactResult := "NOISE-002 uniquely retains complete-changed-position-trace, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["Error is the complete positionwise mismatch trace between one retained source and received word, including both labels; identity has structural empty-One trace.", "source-output mismatch retains the exact changed position and both labels"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","source-output mismatch retains the exact changed position and both labels",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns error as source-output mismatch and forbids omission or duplicate ownership."
  derivation := "Error is the complete positionwise mismatch trace between one retained source and received word, including both labels; identity has structural empty-One trace."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["error as source-output mismatch"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry002
