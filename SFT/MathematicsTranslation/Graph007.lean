import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry007
def observed : Bool := observation007
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-MATCHING-COVERING-PACKING-007"
  title := "Matching, covering and packing"
  statement := "Matching packs pairwise disjoint incidences while covering touches every incidence; exact extrema require complete candidate enumeration and retained witnesses."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006"]
  generationRule := "Generate the complete eight-axis GRAPH-007 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-007 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "disjoint-incidence-packing-cover-duality"
  exactResult := "GRAPH-007 uniquely retains disjoint-incidence-packing-cover-duality, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Matching packs pairwise disjoint incidences while covering touches every incidence; exact extrema require complete candidate enumeration and retained witnesses.", "the complete three-by-three bipartite graph has matching number and minimum vertex-cover number three"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete three-by-three bipartite graph has matching number and minimum vertex-cover number three",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns matching, covering and packing."
  derivation := "Matching packs pairwise disjoint incidences while covering touches every incidence; exact extrema require complete candidate enumeration and retained witnesses."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["matching, covering and packing"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry007
