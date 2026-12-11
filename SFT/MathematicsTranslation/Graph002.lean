import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry002
def observed : Bool := observation002
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-PATH-REACHABILITY-CYCLE-002"
  title := "Paths, walks, reachability and cycles"
  statement := "Paths are composable adjacent distinctions, reachability is their finite closure, and a cycle is a nonempty closed path with retained intermediate carriers."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-IDENTITY-ISOMORPHISM-001"]
  generationRule := "Generate the complete eight-axis GRAPH-002 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-002 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "generated-incidence-path-closure"
  exactResult := "GRAPH-002 uniquely retains generated-incidence-path-closure, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Paths are composable adjacent distinctions, reachability is their finite closure, and a cycle is a nonempty closed path with retained intermediate carriers.", "the four-cycle has complete reachability from each vertex and least simple cycle length four"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-cycle has complete reachability from each vertex and least simple cycle length four",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns paths, walks, reachability and cycles."
  derivation := "Paths are composable adjacent distinctions, reachability is their finite closure, and a cycle is a nonempty closed path with retained intermediate carriers."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["paths, walks, reachability and cycles"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry002
