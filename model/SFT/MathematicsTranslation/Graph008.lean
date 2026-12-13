import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry008
def observed : Bool := observation008
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-DIRECTED-CAUSAL-REACHABILITY-008"
  title := "Directed graphs and causal reachability"
  statement := "Directed incidence retains source and target labels, so causal reachability composes only orientation-compatible transitions."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007"]
  generationRule := "Generate the complete eight-axis GRAPH-008 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-008 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "orientation-retained-causal-closure"
  exactResult := "GRAPH-008 uniquely retains orientation-retained-causal-closure, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Directed incidence retains source and target labels, so causal reachability composes only orientation-compatible transitions.", "the directed acyclic network has nine distinct causal reachability pairs and one exact topological order"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the directed acyclic network has nine distinct causal reachability pairs and one exact topological order",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns directed graphs and causal reachability."
  derivation := "Directed incidence retains source and target labels, so causal reachability composes only orientation-compatible transitions."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["directed graphs and causal reachability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry008
