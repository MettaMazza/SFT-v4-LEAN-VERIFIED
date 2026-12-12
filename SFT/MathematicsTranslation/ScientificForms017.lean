import SFT.MathematicsTranslation.ScientificFormsCommon
import SFT.MathematicsTranslation.ScientificObservations
namespace SFT.MathematicsTranslation.ScientificForms.Entry017
def group := "SCIX"
def slug := "monte-carlo-support-and-sampling-correspondence"
def observed : Bool := ScientificObservations.observation 17
def spec : LawSpec where
  claimId := "SFT-COMP-SCIX-MONTE-CARLO-017"
  title := "Monte-Carlo support and sampling correspondence"
  statement := "Monte Carlo corresponds to a declared subset or complete generated support with exact branch averages and sampling custody; a sampled estimate never becomes an exact whole without enclosure evidence."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-LEARNX-COMPLETENESS-026", "SFT-COMP-SCI-SIMULATION-001", "SFT-COMP-SCIX-STOCHASTIC-SUPPORT-016"]
  generationRule := "Generate the complete eight-axis SCIX-017 product before observation access."
  grammarBoundary := "Every positive finite SCIX-017 exact value, enclosure, model, mesh, trace, dataset and registered validation boundary."
  dimensions := dimensions "support-average-sampling-ledger"
  exactResult := "SCIX-017 uniquely retains support-average-sampling-ledger, complete numerical custody, root forcing, post-registry execution and no extra rule."
  laws := ["Monte Carlo corresponds to a declared subset or complete generated support with exact branch averages and sampling custody; a sampled estimate never becomes an exact whole without enclosure evidence.", "monte_carlo_support"]
  inductionBase := "The least scientific computation has one exact input, one operation and one retained result or enclosure."
  inductionStep := "Adding one input, coordinate, mesh point, operation, body or observation preserves prior identities and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported numerical model or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden precision, tolerance, sample, mesh, approximation, input or external target", "no favorable simulation substitutes for verification and external validation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-scientific-execution","monte_carlo_support",observed⟩, ⟨"complete-scientific-census","Every declared input, operation, error, result and validation row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns monte-carlo support and sampling correspondence and forbids omission or duplicate ownership."
  derivation := "Monte Carlo corresponds to a declared subset or complete generated support with exact branch averages and sampling custody; a sampled estimate never becomes an exact whole without enclosure evidence."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact scientific execution and reject four adverse controls."
  limitations := "The claim closes only its declared exact model and data support; physical-domain application claims remain branch-owned."
  correspondenceTerms := ["monte-carlo support and sampling correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ScientificForms.Entry017
