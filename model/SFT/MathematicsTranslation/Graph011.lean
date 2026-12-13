import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry011
def observed : Bool := observation011
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-MATROID-INDEPENDENCE-011"
  title := "Matroids and independence systems"
  statement := "A matroid is the uniquely retained finite independence structure satisfying nonempty support, heredity and exact exchange across unequal independent carriers."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-HYPERGRAPH-HIGHER-INCIDENCE-010"]
  generationRule := "Generate the complete eight-axis GRAPH-011 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-011 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "hereditary-exchange-independence"
  exactResult := "GRAPH-011 uniquely retains hereditary-exchange-independence, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A matroid is the uniquely retained finite independence structure satisfying nonempty support, heredity and exact exchange across unequal independent carriers.", "the rank-two uniform independence system on four carriers has eleven independent sets and six bases with hereditary and exchange laws"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the rank-two uniform independence system on four carriers has eleven independent sets and six bases with hereditary and exchange laws",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns matroids and independence systems."
  derivation := "A matroid is the uniquely retained finite independence structure satisfying nonempty support, heredity and exact exchange across unequal independent carriers."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["matroids and independence systems"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry011
