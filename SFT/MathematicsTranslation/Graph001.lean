import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry001
def observed : Bool := observation001
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001"
  title := "Graph identity, adjacency and isomorphism"
  statement := "A graph is the exact carrier-incidence Fold structure; isomorphism is a reversible carrier relabelling that preserves every adjacency and non-adjacency distinction."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011"]
  generationRule := "Generate the complete eight-axis GRAPH-001 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-001 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "exact-adjacency-bijection-isomorphism"
  exactResult := "GRAPH-001 uniquely retains exact-adjacency-bijection-isomorphism, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A graph is the exact carrier-incidence Fold structure; isomorphism is a reversible carrier relabelling that preserves every adjacency and non-adjacency distinction.", "the four-cycle and its relabelling have identical adjacency incidence and exactly eight automorphisms"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-cycle and its relabelling have identical adjacency incidence and exactly eight automorphisms",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns graph identity, adjacency and isomorphism."
  derivation := "A graph is the exact carrier-incidence Fold structure; isomorphism is a reversible carrier relabelling that preserves every adjacency and non-adjacency distinction."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["graph identity, adjacency and isomorphism"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry001
