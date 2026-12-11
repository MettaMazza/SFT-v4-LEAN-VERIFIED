import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry005
def observed : Bool := observation005
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-PLANARITY-EMBEDDING-005"
  title := "Planarity and embedding correspondence"
  statement := "A finite embedding retains cyclic incidence and face custody; planarity is admitted only with an exact embedding witness or an exact obstruction at the declared boundary."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-TREE-FOREST-SPANNING-004"]
  generationRule := "Generate the complete eight-axis GRAPH-005 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-005 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "face-edge-vertex-embedding-custody"
  exactResult := "GRAPH-005 uniquely retains face-edge-vertex-embedding-custody, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A finite embedding retains cyclic incidence and face custody; planarity is admitted only with an exact embedding witness or an exact obstruction at the declared boundary.", "the tetrahedral K4 incidence has four triangular faces and Euler total two while K5 exceeds the simple planar edge bound"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the tetrahedral K4 incidence has four triangular faces and Euler total two while K5 exceeds the simple planar edge bound",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns planarity and embedding correspondence."
  derivation := "A finite embedding retains cyclic incidence and face custody; planarity is admitted only with an exact embedding witness or an exact obstruction at the declared boundary."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["planarity and embedding correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry005
