import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry006
def observed : Bool := observation006
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-COLOURING-CONSTRAINT-006"
  title := "Colouring and constraint partitions"
  statement := "A colouring is an exact label partition whose adjacent carriers remain distinguishable; the chromatic boundary is the least complete label support that survives every constraint."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-PLANARITY-EMBEDDING-005"]
  generationRule := "Generate the complete eight-axis GRAPH-006 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-006 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "least-lawful-distinction-partition"
  exactResult := "GRAPH-006 uniquely retains least-lawful-distinction-partition, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A colouring is an exact label partition whose adjacent carriers remain distinguishable; the chromatic boundary is the least complete label support that survives every constraint.", "the five-cycle rejects every two-colouring and admits a three-colouring"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the five-cycle rejects every two-colouring and admits a three-colouring",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns colouring and constraint partitions."
  derivation := "A colouring is an exact label partition whose adjacent carriers remain distinguishable; the chromatic boundary is the least complete label support that survives every constraint."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["colouring and constraint partitions"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry006
