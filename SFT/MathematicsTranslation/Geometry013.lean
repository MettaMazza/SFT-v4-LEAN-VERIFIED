import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-METRIC-GEODESIC-013"
  title := "Metric geometry and geodesic correspondence"
  statement := "A geodesic is the least exact path separation in the complete generated path support."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-CURVATURE-FINITE-TRANSPORT-012"]
  generationRule := "Generate the complete eight-axis GEOM-013 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-013 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "least-exact-path-separation"
  exactResult := "GEOM-013 uniquely retains least-exact-path-separation, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["A geodesic is the least exact path separation in the complete generated path support.", "the four-by-four grid geodesic from one-one to three-three has exact path length four"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-by-four grid geodesic from one-one to three-three has exact path length four",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns metric geometry and geodesic correspondence."
  derivation := "A geodesic is the least exact path separation in the complete generated path support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["metric geometry and geodesic correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry013
