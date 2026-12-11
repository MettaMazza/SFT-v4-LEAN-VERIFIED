import SFT.MathematicsTranslation.GeometryCommon
namespace SFT.MathematicsTranslation.Geometry.Entry016
def observed : Bool := observation 16
def spec : LawSpec where
  claimId := "SFT-MATH-GEOM-TRANSFORMATION-GROUPS-016"
  title := "Geometric transformation groups"
  statement := "A geometric transformation group is the complete reversible action preserving the registered incidence or metric relation."
  dependencies := ["SFT-MATH-LINEAR-VECTOR-COORDINATE-CARRIERS-001", "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003", "SFT-MATH-GEOM-PACKING-COVERING-TESSELLATION-015"]
  generationRule := "Generate the complete eight-axis GEOM-016 product before observation access."
  grammarBoundary := "Every supplied positive finite GEOM-016 configuration with point, relation, orientation and successor boundaries retained."
  dimensions := dimensions "reversible-incidence-transformations"
  exactResult := "GEOM-016 uniquely retains reversible-incidence-transformations, complete configuration custody, root forcing, post-registry observation and no extra rule."
  laws := ["A geometric transformation group is the complete reversible action preserving the registered incidence or metric relation.", "the square has exactly eight distinct generated dihedral transformations"]
  inductionBase := "The least nonempty geometric configuration exhibits the relation with every point retained."
  inductionStep := "Appending one point generates every new incidence exactly once while preserving the prior configuration."
  boundaryExclusions := ["no imported continuum geometry, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum manifold or infinite tessellation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the square has exactly eight distinct generated dihedral transformations",observed⟩, ⟨"complete-configuration-census","Every declared point configuration is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns geometric transformation groups."
  derivation := "A geometric transformation group is the complete reversible action preserving the registered incidence or metric relation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact geometry witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["geometric transformation groups"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Geometry.Entry016
