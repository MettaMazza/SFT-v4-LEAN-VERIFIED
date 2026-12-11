import SFT.MathematicsTranslation.AnalysisCommon
namespace SFT.MathematicsTranslation.Analysis.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-ANAL-SERIES-REMAINDER-004"
  title := "Series convergence and remainder enclosures"
  statement := "A series certificate retains every partial term and an exact remainder enclosure whose refinement is independently witnessed."
  dependencies := ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014", "SFT-MATH-ANAL-COMPLETENESS-CORRESPONDENCE-003"]
  generationRule := "Generate the complete eight-axis ANAL-004 product before observation access."
  grammarBoundary := "Every supplied positive finite ANAL-004 support with carrier, relation, phase and successor boundaries retained."
  dimensions := dimensions "partial-sum-remainder-ledger"
  exactResult := "ANAL-004 uniquely retains partial-sum-remainder-ledger, complete analytic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A series certificate retains every partial term and an exact remainder enclosure whose refinement is independently witnessed.", "the geometric series truncation has exact remainder one-over-two-to-the-n"]
  inductionBase := "The least nonempty analytic support exhibits the relation with every carrier retained."
  inductionStep := "Appending one term, coordinate or truncation preserves the prior support and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum, infinity, imaginary scalar, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite sequence space or continuum function space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the geometric series truncation has exact remainder one-over-two-to-the-n",observed⟩, ⟨"complete-support-census","Every declared term, transform or truncation is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns series convergence and remainder enclosures."
  derivation := "A series certificate retains every partial term and an exact remainder enclosure whose refinement is independently witnessed."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact analysis witness and reject four controls."
  limitations := "The claim closes the declared finite-support successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["series convergence and remainder enclosures"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Analysis.Entry004
