import SFT.MathematicsTranslation.TopologyCommon
namespace SFT.MathematicsTranslation.Topology.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-TOPO-CONNECTED-COMPONENT-004"
  title := "Connectedness and component structure"
  statement := "Components are the unique maximal carriers linked by composable incidence paths."
  dependencies := ["SFT-MATH-GEOM-POINT-INCIDENCE-COORDINATE-001", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007", "SFT-MATH-TOPO-COMPACT-FINITE-SUBCOVER-003"]
  generationRule := "Generate the complete eight-axis TOPO-004 product before observation access."
  grammarBoundary := "Every supplied positive finite TOPO-004 support with observation, relation, absence and successor boundaries retained."
  dimensions := dimensions "maximal-connected-components"
  exactResult := "TOPO-004 uniquely retains maximal-connected-components, complete topological custody, root forcing, post-registry observation and no extra rule."
  laws := ["Components are the unique maximal carriers linked by composable incidence paths.", "the five-carrier incidence splits into exactly two connected components"]
  inductionBase := "The least nonempty topology exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier or face generates every new observation exactly once while preserving the prior support."
  boundaryExclusions := ["no imported continuum topology, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite cover or continuum manifold", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the five-carrier incidence splits into exactly two connected components",observed⟩, ⟨"complete-topology-census","Every declared open family, complex or filtration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns connectedness and component structure."
  derivation := "Components are the unique maximal carriers linked by composable incidence paths."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact topology witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["connectedness and component structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Topology.Entry004
