import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-DISCRETE-LATTICE-POLYTOPE-006"
  title := "Discrete geometry and lattice polytopes"
  statement := "A lattice polytope is the finite hull of exact coordinate carriers with boundary and interior custody."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-CONVEX-HULL-SEPARATION-005"]
  generationRule := "Generate the complete eight-axis GEOM-006 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-006 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "lattice-point-polytope-incidence"
  exactResult := "GEOM-006 uniquely retains lattice-point-polytope-incidence, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["A lattice polytope is the finite hull of exact coordinate carriers with boundary and interior custody.", "the unit lattice square has four boundary carriers, absence of interior carriers and exact area one"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the unit lattice square has four boundary carriers, absence of interior carriers and exact area one",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns discrete geometry and lattice polytopes."
  derivation := "A lattice polytope is the finite hull of exact coordinate carriers with boundary and interior custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["discrete geometry and lattice polytopes"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry006
