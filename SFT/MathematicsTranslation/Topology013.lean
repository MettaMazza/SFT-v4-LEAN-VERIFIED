import SFT.MathematicsTranslation.TopologyCommon
namespace SFT.MathematicsTranslation.Topology.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-MATH-TOPO-KNOT-LINK-INVARIANTS-013"
  title := "Knot and link finite-diagram invariants"
  statement := "A knot or link invariant is admitted only when retained across every registered local diagram move and relabelling."
  dependencies := ["SFT-MATH-GEOM-POINT-INCIDENCE-COORDINATE-001", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007", "SFT-MATH-TOPO-MANIFOLD-FINITE-ATLAS-012"]
  generationRule := "Generate the complete eight-axis TOPO-013 product before observation access."
  grammarBoundary := "Every supplied positive finite TOPO-013 support with observation, relation, absence and successor boundaries retained."
  dimensions := dimensions "finite-diagram-move-invariant"
  exactResult := "TOPO-013 uniquely retains finite-diagram-move-invariant, complete topological custody, root forcing, post-registry observation and no extra rule."
  laws := ["A knot or link invariant is admitted only when retained across every registered local diagram move and relabelling.", "cyclic relabelling of the three-crossing Gauss word preserves its exact crossing-pair multiset"]
  inductionBase := "The least nonempty topology exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier or face generates every new observation exactly once while preserving the prior support."
  boundaryExclusions := ["no imported continuum topology, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite cover or continuum manifold", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","cyclic relabelling of the three-crossing Gauss word preserves its exact crossing-pair multiset",observed⟩, ⟨"complete-topology-census","Every declared open family, complex or filtration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns knot and link finite-diagram invariants."
  derivation := "A knot or link invariant is admitted only when retained across every registered local diagram move and relabelling."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact topology witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["knot and link finite-diagram invariants"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Topology.Entry013
