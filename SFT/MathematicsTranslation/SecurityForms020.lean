import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry020
def group := "SECX"
def slug := "oblivious-transfer-correspondence-boundary"
def observed : Bool := SecurityObservations.observation 20
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-OBLIVIOUS-TRANSFER-020"
  title := "Oblivious-transfer correspondence boundary"
  statement := "Oblivious transfer delivers exactly the selected message, hides the receiver choice from the sender view and hides unselected messages from the receiver view only within its registered information and resource boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-MULTIPARTY-001", "SFT-COMP-SECX-MULTIPARTY-COMPUTATION-019"]
  generationRule := "Generate the complete eight-axis SECX-020 product before observation access."
  grammarBoundary := "Every positive finite SECX-020 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "choice-private-message-transfer"
  exactResult := "SECX-020 uniquely retains choice-private-message-transfer, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Oblivious transfer delivers exactly the selected message, hides the receiver choice from the sender view and hides unselected messages from the receiver view only within its registered information and resource boundary.", "oblivious_transfer"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","oblivious_transfer",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns oblivious-transfer correspondence boundary and forbids omission or duplicate ownership."
  derivation := "Oblivious transfer delivers exactly the selected message, hides the receiver choice from the sender view and hides unselected messages from the receiver view only within its registered information and resource boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["oblivious-transfer correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry020
