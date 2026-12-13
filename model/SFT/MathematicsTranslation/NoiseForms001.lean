import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-DISTINCTION-CLOSURE-001"
  title := "Noise as unrecorded distinction closure"
  statement := "Noise closes a distinction when multiple exact source/action paths share one received observation; every predecessor remains in the retained closed class."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018"]
  generationRule := "Generate the complete eight-axis NOISE-001 product before observation access."
  grammarBoundary := "Every positive finite NOISE-001 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "complete-predecessor-closure-ledger"
  exactResult := "NOISE-001 uniquely retains complete-predecessor-closure-ledger, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["Noise closes a distinction when multiple exact source/action paths share one received observation; every predecessor remains in the retained closed class.", "two exact sources merge to one received image and remain a retained closed predecessor class"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two exact sources merge to one received image and remain a retained closed predecessor class",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns noise as unrecorded distinction closure and forbids omission or duplicate ownership."
  derivation := "Noise closes a distinction when multiple exact source/action paths share one received observation; every predecessor remains in the retained closed class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["noise as unrecorded distinction closure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry001
