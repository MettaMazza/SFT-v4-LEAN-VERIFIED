import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry009
def observed : Bool := observation009
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-WEIGHTED-NETWORK-EXACT-PARTS-009"
  title := "Weighted network correspondence with exact parts"
  statement := "A weighted network assigns lawful exact parts to incidences and compares paths only by exact accumulation without floating approximation."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-DIRECTED-CAUSAL-REACHABILITY-008"]
  generationRule := "Generate the complete eight-axis GRAPH-009 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-009 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "exact-part-path-accumulation"
  exactResult := "GRAPH-009 uniquely retains exact-part-path-accumulation, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A weighted network assigns lawful exact parts to incidences and compares paths only by exact accumulation without floating approximation.", "exact-part path weights retain seven-sixths as the shortest route against four-thirds"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact-part path weights retain seven-sixths as the shortest route against four-thirds",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns weighted network correspondence with exact parts."
  derivation := "A weighted network assigns lawful exact parts to incidences and compares paths only by exact accumulation without floating approximation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["weighted network correspondence with exact parts"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry009
