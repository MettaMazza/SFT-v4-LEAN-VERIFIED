import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry007
def group := "SECX"
def slug := "pseudorandom-function-correspondence"
def observed : Bool := SecurityObservations.observation 7
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-PSEUDORANDOM-FUNCTION-007"
  title := "Pseudorandom function correspondence"
  statement := "A pseudorandom function family is a keyed generated set of total input-output maps whose complete query transcripts are compared against the registered function support for a declared observer budget."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECURITY-DEFINITION-001", "SFT-COMP-SECX-PSEUDORANDOM-GENERATOR-006"]
  generationRule := "Generate the complete eight-axis SECX-007 product before observation access."
  grammarBoundary := "Every positive finite SECX-007 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "keyed-function-family-relation"
  exactResult := "SECX-007 uniquely retains keyed-function-family-relation, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A pseudorandom function family is a keyed generated set of total input-output maps whose complete query transcripts are compared against the registered function support for a declared observer budget.", "pseudorandom_function"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","pseudorandom_function",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns pseudorandom function correspondence and forbids omission or duplicate ownership."
  derivation := "A pseudorandom function family is a keyed generated set of total input-output maps whose complete query transcripts are compared against the registered function support for a declared observer budget."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["pseudorandom function correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry007
