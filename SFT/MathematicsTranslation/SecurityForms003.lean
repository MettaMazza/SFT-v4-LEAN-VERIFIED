import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry003
def group := "SECX"
def slug := "computational-indistinguishability-correspondence"
def observed : Bool := SecurityObservations.observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-INDISTINGUISHABILITY-003"
  title := "Computational indistinguishability correspondence"
  statement := "Computational indistinguishability is indexed by a generated observer and resource ledger: two ensembles correspond only when every observer in that complete class has the admitted exact success relation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECURITY-DEFINITION-001", "SFT-COMP-SECX-INFORMATION-THEORETIC-SECRECY-002"]
  generationRule := "Generate the complete eight-axis SECX-003 product before observation access."
  grammarBoundary := "Every positive finite SECX-003 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "resource-indexed-view-indistinguishability"
  exactResult := "SECX-003 uniquely retains resource-indexed-view-indistinguishability, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Computational indistinguishability is indexed by a generated observer and resource ledger: two ensembles correspond only when every observer in that complete class has the admitted exact success relation.", "computational_indistinguishability"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","computational_indistinguishability",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns computational indistinguishability correspondence and forbids omission or duplicate ownership."
  derivation := "Computational indistinguishability is indexed by a generated observer and resource ledger: two ensembles correspond only when every observer in that complete class has the admitted exact success relation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["computational indistinguishability correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry003
