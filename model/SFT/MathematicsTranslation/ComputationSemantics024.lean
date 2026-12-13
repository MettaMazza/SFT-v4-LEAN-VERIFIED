import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry024
def group := "SEMX"
def slug := "proof-carrying-program-and-certificate-checking"
def observed : Bool := SemanticsObservations.observation 24
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-PROOF-CARRYING-024"
  title := "Proof-carrying program and certificate checking"
  statement := "A proof-carrying program contains a finite certificate whose independent checker reconstructs well-formedness, type, specification and resource claims without trusting the producer."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-VERIFICATION-001", "SFT-COMP-SEMX-INTERMEDIATE-COMPOSITION-023"]
  generationRule := "Generate the complete eight-axis SEMX-024 product before observation access."
  grammarBoundary := "Every positive finite SEMX-024 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "proof-carrying-certificate-check"
  exactResult := "SEMX-024 uniquely retains proof-carrying-certificate-check, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["A proof-carrying program contains a finite certificate whose independent checker reconstructs well-formedness, type, specification and resource claims without trusting the producer.", "proof_carrying_program"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","proof_carrying_program",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns proof-carrying program and certificate checking and forbids omission or duplicate ownership."
  derivation := "A proof-carrying program contains a finite certificate whose independent checker reconstructs well-formedness, type, specification and resource claims without trusting the producer."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["proof-carrying program and certificate checking"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry024
