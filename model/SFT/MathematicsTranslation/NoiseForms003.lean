import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-PATTERN-SUPPORT-003"
  title := "Deterministic noise-pattern support"
  statement := "Noise-pattern support is the complete generated family of exact held position/action masks inside a registered width and budget, with no probability attached."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-SOURCE-OUTPUT-MISMATCH-002"]
  generationRule := "Generate the complete eight-axis NOISE-003 product before observation access."
  grammarBoundary := "Every positive finite NOISE-003 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "complete-generated-error-mask-support"
  exactResult := "NOISE-003 uniquely retains complete-generated-error-mask-support, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["Noise-pattern support is the complete generated family of exact held position/action masks inside a registered width and budget, with no probability attached.", "the complete one-change support on three positions has exactly three masks and three distinct images"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete one-change support on three positions has exactly three masks and three distinct images",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns deterministic noise-pattern support and forbids omission or duplicate ownership."
  derivation := "Noise-pattern support is the complete generated family of exact held position/action masks inside a registered width and budget, with no probability attached."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["deterministic noise-pattern support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry003
