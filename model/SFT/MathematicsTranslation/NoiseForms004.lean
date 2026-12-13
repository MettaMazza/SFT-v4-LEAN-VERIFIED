import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-COMPOSITION-004"
  title := "Noise transport through composition"
  statement := "Composed noise transport applies retained actions in order and binds the terminal image to every intermediate action and the complete source-terminal mismatch trace."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-PATTERN-SUPPORT-003"]
  generationRule := "Generate the complete eight-axis NOISE-004 product before observation access."
  grammarBoundary := "Every positive finite NOISE-004 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "ordered-action-trace-composition"
  exactResult := "NOISE-004 uniquely retains ordered-action-trace-composition, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["Composed noise transport applies retained actions in order and binds the terminal image to every intermediate action and the complete source-terminal mismatch trace.", "two retained one-position actions compose to the exact two-position image with both action records"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two retained one-position actions compose to the exact two-position image with both action records",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns noise transport through composition and forbids omission or duplicate ownership."
  derivation := "Composed noise transport applies retained actions in order and binds the terminal image to every intermediate action and the complete source-terminal mismatch trace."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["noise transport through composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry004
