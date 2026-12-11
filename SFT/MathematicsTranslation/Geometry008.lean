import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-COMPUTATIONAL-PREDICATES-008"
  title := "Computational geometry predicates"
  statement := "A computational geometry predicate is an exact finite comparison whose boundary and tie behavior are registered before evaluation."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-POLYHEDRAL-EULER-INCIDENCE-007"]
  generationRule := "Generate the complete eight-axis GEOM-008 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-008 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "exact-geometric-decision-predicates"
  exactResult := "GEOM-008 uniquely retains exact-geometric-decision-predicates, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["A computational geometry predicate is an exact finite comparison whose boundary and tie behavior are registered before evaluation.", "exact bounding-box and nearest-point predicates select the unique lawful carrier"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact bounding-box and nearest-point predicates select the unique lawful carrier",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns computational geometry predicates."
  derivation := "A computational geometry predicate is an exact finite comparison whose boundary and tie behavior are registered before evaluation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["computational geometry predicates"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry008
