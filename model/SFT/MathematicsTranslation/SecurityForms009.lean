import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry009
def group := "SECX"
def slug := "public-key-encryption-correspondence-boundary"
def observed : Bool := SecurityObservations.observation 9
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-PUBLIC-KEY-BOUNDARY-009"
  title := "Public-key encryption correspondence boundary"
  statement := "Public-key encryption requires separate public forward and secret reverse structures; any claimed secrecy retains key generation, adversary resources, correctness and the finite-enumeration boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECRECY-001", "SFT-COMP-SECX-SYMMETRIC-ENCRYPTION-008"]
  generationRule := "Generate the complete eight-axis SECX-009 product before observation access."
  grammarBoundary := "Every positive finite SECX-009 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "trapdoor-and-enumeration-boundary"
  exactResult := "SECX-009 uniquely retains trapdoor-and-enumeration-boundary, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Public-key encryption requires separate public forward and secret reverse structures; any claimed secrecy retains key generation, adversary resources, correctness and the finite-enumeration boundary.", "public_key_boundary"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","public_key_boundary",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns public-key encryption correspondence boundary and forbids omission or duplicate ownership."
  derivation := "Public-key encryption requires separate public forward and secret reverse structures; any claimed secrecy retains key generation, adversary resources, correctness and the finite-enumeration boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["public-key encryption correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry009
