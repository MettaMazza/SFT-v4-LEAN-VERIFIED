import SFT.MathematicsTranslation.TopologyCommon
namespace SFT.MathematicsTranslation.Topology.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-MATH-TOPO-SIMPLICIAL-INCIDENCE-007"
  title := "Simplicial complexes and incidence"
  statement := "A simplicial complex is a generated face family closed under every retained subface."
  dependencies := ["SFT-MATH-GEOM-POINT-INCIDENCE-COORDINATE-001", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007", "SFT-MATH-TOPO-PRODUCT-QUOTIENT-SUBSPACE-006"]
  generationRule := "Generate the complete eight-axis TOPO-007 product before observation access."
  grammarBoundary := "Every supplied positive finite TOPO-007 support with observation, relation, absence and successor boundaries retained."
  dimensions := dimensions "downward-closed-simplex-incidence"
  exactResult := "TOPO-007 uniquely retains downward-closed-simplex-incidence, complete topological custody, root forcing, post-registry observation and no extra rule."
  laws := ["A simplicial complex is a generated face family closed under every retained subface.", "the filled triangle simplicial complex has seven nonempty faces and is closed under every nonempty subface"]
  inductionBase := "The least nonempty topology exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier or face generates every new observation exactly once while preserving the prior support."
  boundaryExclusions := ["no imported continuum topology, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite cover or continuum manifold", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the filled triangle simplicial complex has seven nonempty faces and is closed under every nonempty subface",observed⟩, ⟨"complete-topology-census","Every declared open family, complex or filtration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns simplicial complexes and incidence."
  derivation := "A simplicial complex is a generated face family closed under every retained subface."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact topology witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["simplicial complexes and incidence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Topology.Entry007
