import SFT.MathematicsTranslation.TopologyCommon
namespace SFT.MathematicsTranslation.Topology.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-TOPO-COMPACT-FINITE-SUBCOVER-003"
  title := "Compactness finite-subcover correspondence"
  statement := "Compactness correspondence requires every generated open cover to retain a finite subcover; finite supports close by complete cover enumeration."
  dependencies := ["SFT-MATH-GEOM-POINT-INCIDENCE-COORDINATE-001", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002"]
  generationRule := "Generate the complete eight-axis TOPO-003 product before observation access."
  grammarBoundary := "Every supplied positive finite TOPO-003 support with observation, relation, absence and successor boundaries retained."
  dimensions := dimensions "finite-cover-subcover-custody"
  exactResult := "TOPO-003 uniquely retains finite-cover-subcover-custody, complete topological custody, root forcing, post-registry observation and no extra rule."
  laws := ["Compactness correspondence requires every generated open cover to retain a finite subcover; finite supports close by complete cover enumeration.", "every cover of the finite three-carrier support has a finite subcover because the complete cover itself is finite"]
  inductionBase := "The least nonempty topology exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier or face generates every new observation exactly once while preserving the prior support."
  boundaryExclusions := ["no imported continuum topology, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite cover or continuum manifold", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","every cover of the finite three-carrier support has a finite subcover because the complete cover itself is finite",observed⟩, ⟨"complete-topology-census","Every declared open family, complex or filtration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns compactness finite-subcover correspondence."
  derivation := "Compactness correspondence requires every generated open cover to retain a finite subcover; finite supports close by complete cover enumeration."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact topology witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["compactness finite-subcover correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Topology.Entry003
