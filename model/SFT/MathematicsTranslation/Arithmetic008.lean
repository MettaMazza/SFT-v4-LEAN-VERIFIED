import SFT.MathematicsTranslation.ArithmeticCommon

namespace SFT.MathematicsTranslation.Arithmetic.Entry008

def observed : Bool := observation008

def spec : LawSpec where
  claimId := "SFT-MATH-ARITH-CANONICAL-FRACTION-008"
  title := "Canonical exact fractions and common refinement"
  statement := "An exact fraction is a held part of a generated whole in lowest terms; equality and arithmetic are forced by common refinement and canonical reduction."
  dependencies := ["SFT-MATH-EXACT-ARITHMETIC-001", "SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-ARITH-UNIQUE-FACTORIZATION-007"]
  generationRule := "Generate the complete eight-axis ARITH-008 structural product before opening any observation."
  grammarBoundary := "Every supplied positive finite ARITH-008 carrier inside the registered arithmetic question, with exact absence, orientation, provenance and successor boundaries retained."
  dimensions := dimensions "reduced-parts-common-refinement"
  exactResult := "ARITH-008 uniquely retains reduced-parts-common-refinement with canonical identity, complete enumeration, root-bound forcing, post-registry exact observation, finite-successor closure and no extra rule."
  laws := ["An exact fraction is a held part of a generated whole in lowest terms; equality and arithmetic are forced by common refinement and canonical reduction.", "canonical refinement reduces six-of-eight to three-of-four and joins one-of-three with one-of-four as seven-of-twelve"]
  inductionBase := "The One and the least complete carrier instantiate the relation with every required distinction held."
  inductionStep := "Appending one generated unit or one declared finite input preserves the prior trace and applies the same complete construction; omission, ambiguity or an extra rule halts."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "no semantic numerical zero, negative magnitude, irrational, imaginary or floating proof scalar", "structural absence is empty One; host 0 may only display absence or count artifacts", "no completed infinity, ungenerated continuum or infinite formal series is admitted", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","canonical refinement reduces six-of-eight to three-of-four and joins one-of-three with one-of-four as seven-of-twelve",observed⟩, ⟨"positive-finite","Every witness uses finite generated wholes, exact fractions or typed absence.",observed⟩, ⟨"no-target-selection","The survivor coordinates are preservation conditions fixed before observation access.",true⟩]
  why := "The frozen Mathematics census separately owns canonical exact fractions and common refinement."
  derivation := "An exact fraction is a held part of a generated whole in lowest terms; equality and arithmetic are forced by common refinement and canonical reduction."
  check := "Enumerate all 256 structural forms, retain one survivor, replay the exact witness, reject all four adverse controls and reconstruct through an implementation-distinct executable."
  limitations := "The law is depth-independent over supplied positive finite inputs; conventional continuum or completed-infinite statements require a separately registered correspondence certificate."
  correspondenceTerms := ["canonical exact fractions and common refinement"]

def registrationData := empiricalRegistration spec

end SFT.MathematicsTranslation.Arithmetic.Entry008
