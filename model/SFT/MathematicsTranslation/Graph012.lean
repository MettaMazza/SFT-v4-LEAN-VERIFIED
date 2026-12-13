import SFT.MathematicsTranslation.GraphCommon
namespace SFT.MathematicsTranslation.Graph.Entry012
def observed : Bool := observation012
def spec : LawSpec where
  claimId := "SFT-MATH-GRAPH-RELIABILITY-FAILURE-CUSTODY-012"
  title := "Network reliability and failure custody"
  statement := "Reliability is the exact retained fraction of lawful states in the complete failure-mask support; every favorable and adverse mask remains in custody."
  dependencies := ["SFT-MATH-COMB-COUNTING-LAWS-001", "SFT-MATH-COMB-RAMSEY-FORCING-011", "SFT-MATH-GRAPH-MATROID-INDEPENDENCE-011"]
  generationRule := "Generate the complete eight-axis GRAPH-012 product before observation access."
  grammarBoundary := "Every supplied positive finite GRAPH-012 structure with carrier, incidence, orientation and successor boundaries retained."
  dimensions := dimensions "complete-failure-mask-support"
  exactResult := "GRAPH-012 uniquely retains complete-failure-mask-support, complete incidence, exact enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Reliability is the exact retained fraction of lawful states in the complete failure-mask support; every favorable and adverse mask remains in custody.", "all eight triangle failure masks are retained and exactly four remain connected"]
  inductionBase := "The least nonempty generated graph exhibits the relation with every carrier and incidence retained."
  inductionStep := "Appending one carrier and all declared incidences preserves the prior graph and generates every new relation exactly once."
  boundaryExclusions := ["no target value, imported graph theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite graph family or continuum embedding", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","all eight triangle failure masks are retained and exactly four remain connected",observed⟩, ⟨"complete-incidence","The witness enumerates the declared finite incidence or state support.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns network reliability and failure custody."
  derivation := "Reliability is the exact retained fraction of lawful states in the complete failure-mask support; every favorable and adverse mask remains in custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact graph witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; unrestricted infinite families require separate certificates."
  correspondenceTerms := ["network reliability and failure custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Graph.Entry012
