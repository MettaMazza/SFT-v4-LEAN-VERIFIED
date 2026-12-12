import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry005
def group := "SCIX"
def slug := "conditioning-and-sensitivity"
def observed : Bool := ScientificObservations.observation 5
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-CONDITIONING-005"
  title := "Conditioning and sensitivity"
  statement := "Conditioning is the exact output-distinction amplification relative to an input distinction over a registered support; sensitivity is never inferred from one favorable perturbation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-STABILITY-001", "SFT-COMP-SCIX-FORWARD-BACKWARD-ERROR-004"]
  generationRule := "Generate the complete eight-axis SCIX-005 product before observation access."
  grammarBoundary := "Every positive finite SCIX-005 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "input-output-sensitivity-ratio"
  exactResult := "SCIX-005 uniquely retains input-output-sensitivity-ratio, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Conditioning is the exact output-distinction amplification relative to an input distinction over a registered support; sensitivity is never inferred from one favorable perturbation.", "conditioning"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","conditioning",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns conditioning and sensitivity and forbids omission or duplicate ownership."
  derivation := "Conditioning is the exact output-distinction amplification relative to an input distinction over a registered support; sensitivity is never inferred from one favorable perturbation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["conditioning and sensitivity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry005
