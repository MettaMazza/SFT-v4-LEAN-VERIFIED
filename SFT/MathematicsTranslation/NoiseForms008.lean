import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-ERASURE-SUBSTITUTION-008"
  title := "Erasure and substitution distinction"
  statement := "Erasure closes the received label while retaining its source position; substitution retains a different received label. Their action types and ledgers may not be collapsed."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-ESTIMATION-007"]
  generationRule := "Generate the complete eight-axis NOISE-008 product before observation access."
  grammarBoundary := "Every positive finite NOISE-008 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "typed-erasure-substitution-actions"
  exactResult := "NOISE-008 uniquely retains typed-erasure-substitution-actions, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["Erasure closes the received label while retaining its source position; substitution retains a different received label. Their action types and ledgers may not be collapsed.", "erasure and substitution retain different action tags and different received labels"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","erasure and substitution retain different action tags and different received labels",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns erasure and substitution distinction and forbids omission or duplicate ownership."
  derivation := "Erasure closes the received label while retaining its source position; substitution retains a different received label. Their action types and ledgers may not be collapsed."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["erasure and substitution distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry008
