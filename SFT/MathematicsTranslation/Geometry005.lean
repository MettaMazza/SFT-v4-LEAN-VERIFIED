import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-CONVEX-HULL-SEPARATION-005"
  title := "Convex hulls and separation"
  statement := "A convex hull contains exactly the lawful exact-part combinations; separation is witnessed by an exact support comparison."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-PROJECTIVE-PERSPECTIVE-004"]
  generationRule := "Generate the complete eight-axis GEOM-005 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-005 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "exact-convex-combination-separation"
  exactResult := "GEOM-005 uniquely retains exact-convex-combination-separation, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["A convex hull contains exactly the lawful exact-part combinations; separation is witnessed by an exact support comparison.", "the exact centre one-half one-half lies in the unit-square convex hull while coordinate two is separated by the upper support line"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact centre one-half one-half lies in the unit-square convex hull while coordinate two is separated by the upper support line",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns convex hulls and separation."
  derivation := "A convex hull contains exactly the lawful exact-part combinations; separation is witnessed by an exact support comparison."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["convex hulls and separation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry005
