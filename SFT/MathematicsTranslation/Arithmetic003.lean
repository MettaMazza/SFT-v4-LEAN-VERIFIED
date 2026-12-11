import SFT.MathematicsTranslation.ArithmeticCommon

namespace SFT.MathematicsTranslation.Arithmetic.Entry003

def observed : Bool := observation003

def spec : LawSpec where
  claimId := "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003"
  title := "Multiplication and complete pair-cell arithmetic"
  statement := "Multiplication is the complete product of every unit of one generated trace with every unit of the other, producing one pair cell per ordered incidence."
  dependencies := ["SFT-MATH-EXACT-ARITHMETIC-001", "SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002"]
  generationRule := "Generate the complete eight-axis ARITH-003 structural product before opening any observation."
  grammarBoundary := "Every supplied positive finite ARITH-003 carrier inside the registered arithmetic question, with exact absence, orientation, provenance and successor boundaries retained."
  dimensions := dimensions "complete-pair-cell-product"
  exactResult := "ARITH-003 uniquely retains complete-pair-cell-product with canonical identity, complete enumeration, root-bound forcing, post-registry exact observation, finite-successor closure and no extra rule."
  laws := ["Multiplication is the complete product of every unit of one generated trace with every unit of the other, producing one pair cell per ordered incidence.", "three-by-four pair cells enumerate exactly twelve products"]
  inductionBase := "The One and the least complete carrier instantiate the relation with every required distinction held."
  inductionStep := "Appending one generated unit or one declared finite input preserves the prior trace and applies the same complete construction; omission, ambiguity or an extra rule halts."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "no semantic numerical zero, negative magnitude, irrational, imaginary or floating proof scalar", "structural absence is empty One; host 0 may only display absence or count artifacts", "no completed infinity, ungenerated continuum or infinite formal series is admitted", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three-by-four pair cells enumerate exactly twelve products",observed⟩, ⟨"positive-finite","Every witness uses finite generated wholes, exact fractions or typed absence.",observed⟩, ⟨"no-target-selection","The survivor coordinates are preservation conditions fixed before observation access.",true⟩]
  why := "The frozen Mathematics census separately owns multiplication and complete pair-cell arithmetic."
  derivation := "Multiplication is the complete product of every unit of one generated trace with every unit of the other, producing one pair cell per ordered incidence."
  check := "Enumerate all 256 structural forms, retain one survivor, replay the exact witness, reject all four adverse controls and reconstruct through an implementation-distinct executable."
  limitations := "The law is depth-independent over supplied positive finite inputs; conventional continuum or completed-infinite statements require a separately registered correspondence certificate."
  correspondenceTerms := ["multiplication and complete pair-cell arithmetic"]

def registrationData := empiricalRegistration spec

end SFT.MathematicsTranslation.Arithmetic.Entry003
