import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry012
def group := "SCIX"
def slug := "exact-and-approximate-linear-system-solving"
def observed : Bool := ScientificObservations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-LINEAR-SYSTEM-012"
  title := "Exact and approximate linear-system solving"
  statement := "A linear-system solution retains every equation, exact elimination step and residual; approximate solving additionally retains conditioning and componentwise enclosures."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-STABILITY-001", "SFT-COMP-SCIX-ROOT-INTERVAL-011"]
  generationRule := "Generate the complete eight-axis SCIX-012 product before observation access."
  grammarBoundary := "Every positive finite SCIX-012 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "residual-certified-linear-solution"
  exactResult := "SCIX-012 uniquely retains residual-certified-linear-solution, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["A linear-system solution retains every equation, exact elimination step and residual; approximate solving additionally retains conditioning and componentwise enclosures.", "linear_system"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","linear_system",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns exact and approximate linear-system solving and forbids omission or duplicate ownership."
  derivation := "A linear-system solution retains every equation, exact elimination step and residual; approximate solving additionally retains conditioning and componentwise enclosures."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["exact and approximate linear-system solving"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry012
