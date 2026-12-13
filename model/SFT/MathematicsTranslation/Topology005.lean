import SFT.MathematicsTranslation.TopologyCommon
namespace SFT.MathematicsTranslation.Topology.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-TOPO-SEPARATION-FINITE-005"
  title := "Separation properties on finite observations"
  statement := "Separation properties are exact statements about which generated observations distinguish each carrier pair."
  dependencies := ["SFT-MATH-GEOM-POINT-INCIDENCE-COORDINATE-001", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007", "SFT-MATH-TOPO-CONNECTED-COMPONENT-004"]
  generationRule := "Generate the complete eight-axis TOPO-005 product before observation access."
  grammarBoundary := "Every supplied positive finite TOPO-005 support with observation, relation, absence and successor boundaries retained."
  dimensions := dimensions "finite-observation-separation"
  exactResult := "TOPO-005 uniquely retains finite-observation-separation, complete topological custody, root forcing, post-registry observation and no extra rule."
  laws := ["Separation properties are exact statements about which generated observations distinguish each carrier pair.", "the discrete three-carrier topology separates every ordered pair by singleton observations"]
  inductionBase := "The least nonempty topology exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier or face generates every new observation exactly once while preserving the prior support."
  boundaryExclusions := ["no imported continuum topology, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite cover or continuum manifold", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the discrete three-carrier topology separates every ordered pair by singleton observations",observed⟩, ⟨"complete-topology-census","Every declared open family, complex or filtration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns separation properties on finite observations."
  derivation := "Separation properties are exact statements about which generated observations distinguish each carrier pair."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact topology witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["separation properties on finite observations"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Topology.Entry005
