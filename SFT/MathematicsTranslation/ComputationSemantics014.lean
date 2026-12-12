import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry014
def group := "SEMX"
def slug := "dependent-evidence-and-proposition-as-type-correspondence"
def observed : Bool := SemanticsObservations.observation 14
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-DEPENDENT-EVIDENCE-014"
  title := "Dependent evidence and proposition-as-type correspondence"
  statement := "Dependent evidence retains an index in the type carrier and a witness whose generated structure matches that index; propositions correspond to types only at this explicit evidence boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-TYPE-001", "SFT-COMP-SEMX-POLYMORPHISM-PARAMETRICITY-013"]
  generationRule := "Generate the complete eight-axis SEMX-014 product before observation access."
  grammarBoundary := "Every positive finite SEMX-014 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "type-indexed-evidence-carrier"
  exactResult := "SEMX-014 uniquely retains type-indexed-evidence-carrier, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Dependent evidence retains an index in the type carrier and a witness whose generated structure matches that index; propositions correspond to types only at this explicit evidence boundary.", "dependent_evidence"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","dependent_evidence",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns dependent evidence and proposition-as-type correspondence and forbids omission or duplicate ownership."
  derivation := "Dependent evidence retains an index in the type carrier and a witness whose generated structure matches that index; propositions correspond to types only at this explicit evidence boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["dependent evidence and proposition-as-type correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry014
