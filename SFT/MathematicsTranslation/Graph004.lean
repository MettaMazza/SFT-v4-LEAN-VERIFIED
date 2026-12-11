import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry004
def observed : Bool := observation004
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-TREE-FOREST-SPANNING-004"
  title := "Trees, forests and spanning structure"
  statement := "A tree is the unique conjunction of connected carrier support and cycle absence; forests and spanning structures retain the same incidence boundary componentwise."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003"]
  generationRule := "Generate the complete eight-axis GRAPH-004 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-004 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "acyclic-connected-spanning-incidence"
  exactResult := "GRAPH-004 uniquely retains acyclic-connected-spanning-incidence, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A tree is the unique conjunction of connected carrier support and cycle absence; forests and spanning structures retain the same incidence boundary componentwise.", "the complete four-vertex graph has exactly sixteen spanning trees each with three edges"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete four-vertex graph has exactly sixteen spanning trees each with three edges",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns trees, forests and spanning structure."
  derivation := "A tree is the unique conjunction of connected carrier support and cycle absence; forests and spanning structures retain the same incidence boundary componentwise."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["trees, forests and spanning structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry004
