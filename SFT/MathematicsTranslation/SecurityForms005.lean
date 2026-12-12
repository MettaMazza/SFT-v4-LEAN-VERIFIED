import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry005
def group := "SECX"
def slug := "hard-core-distinction-correspondence-boundary"
def observed : Bool := SecurityObservations.observation 5
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-HARD-CORE-BOUNDARY-005"
  title := "Hard-core distinction correspondence boundary"
  statement := "A hard-core distinction is admissible only when its predictor and advantage are separately generated from the one-way relation; finite examples establish the correspondence boundary, not unrestricted hardness."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-ONE-WAYNESS-001", "SFT-COMP-SECX-ONE-WAY-RESOURCE-004"]
  generationRule := "Generate the complete eight-axis SECX-005 product before observation access."
  grammarBoundary := "Every positive finite SECX-005 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "predictor-advantage-boundary"
  exactResult := "SECX-005 uniquely retains predictor-advantage-boundary, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A hard-core distinction is admissible only when its predictor and advantage are separately generated from the one-way relation; finite examples establish the correspondence boundary, not unrestricted hardness.", "hard_core_boundary"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","hard_core_boundary",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns hard-core distinction correspondence boundary and forbids omission or duplicate ownership."
  derivation := "A hard-core distinction is admissible only when its predictor and advantage are separately generated from the one-way relation; finite examples establish the correspondence boundary, not unrestricted hardness."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["hard-core distinction correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry005
