import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-BURST-CORRELATION-009"
  title := "Burst and correlated error structure"
  statement := "A burst is a nonempty contiguous changed-position interval; correlated error is a declared relation among mask positions or actions, including noncontiguous patterns."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-ERASURE-SUBSTITUTION-008"]
  generationRule := "Generate the complete eight-axis NOISE-009 product before observation access."
  grammarBoundary := "Every positive finite NOISE-009 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "contiguous-and-related-mask-structure"
  exactResult := "NOISE-009 uniquely retains contiguous-and-related-mask-structure, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["A burst is a nonempty contiguous changed-position interval; correlated error is a declared relation among mask positions or actions, including noncontiguous patterns.", "the width-two burst masks are exactly the two contiguous pairs while a separated pair is nonburst correlated structure"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the width-two burst masks are exactly the two contiguous pairs while a separated pair is nonburst correlated structure",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns burst and correlated error structure and forbids omission or duplicate ownership."
  derivation := "A burst is a nonempty contiguous changed-position interval; correlated error is a declared relation among mask positions or actions, including noncontiguous patterns."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["burst and correlated error structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry009
