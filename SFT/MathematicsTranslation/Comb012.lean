import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry012
def observed : Bool := observation012
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-SPECIES-COMPOSITION-012"
  title := "Species and compositional enumeration"
  statement := "A combinatorial species is the complete set of structures transported by label bijections, with composition retaining every component and symmetry quotient."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-RAMSEY-FORCING-011"]
  generationRule := "Generate the complete eight-axis COMB-012 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-012 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "structure-species-composition-census"
  exactResult := "COMB-012 uniquely retains structure-species-composition-census, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A combinatorial species is the complete set of structures transported by label bijections, with composition retaining every component and symmetry quotient.", "the four-label set-partition species contains exactly fifteen complete structures"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-label set-partition species contains exactly fifteen complete structures",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns species and compositional enumeration."
  derivation := "A combinatorial species is the complete set of structures transported by label bijections, with composition retaining every component and symmetry quotient."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["species and compositional enumeration"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry012
