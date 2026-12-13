import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-AFFINE-INVARIANCE-003"
  title := "Affine combinations and affine invariance"
  statement := "Affine combinations use exact parts summing to the whole and remain invariant under common translation."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-EUCLIDEAN-DISTANCE-002"]
  generationRule := "Generate the complete eight-axis GEOM-003 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-003 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "exact-part-affine-combination"
  exactResult := "GEOM-003 uniquely retains exact-part-affine-combination, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["Affine combinations use exact parts summing to the whole and remain invariant under common translation.", "the exact midpoint is preserved by affine translation"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact midpoint is preserved by affine translation",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns affine combinations and affine invariance."
  derivation := "Affine combinations use exact parts summing to the whole and remain invariant under common translation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["affine combinations and affine invariance"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry003
