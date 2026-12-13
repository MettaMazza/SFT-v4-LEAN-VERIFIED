import SFT.MathematicsTranslation.ArithmeticCommon

namespace SFT.MathematicsTranslation.Arithmetic.Entry010

def observed : Bool := observation010

def spec : LawSpec where
  claimId := "SFT-MATH-ARITH-CONGRUENCE-010"
  title := "Residue classes and congruence"
  statement := "Two wholes are congruent at a generated modulus exactly when complete grouping leaves the same held remainder class."
  dependencies := ["SFT-MATH-EXACT-ARITHMETIC-001", "SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-ARITH-CONTINUED-FRACTION-009"]
  generationRule := "Generate the complete eight-axis ARITH-010 structural product before opening any observation."
  grammarBoundary := "Every supplied positive finite ARITH-010 carrier inside the registered arithmetic question, with exact absence, orientation, provenance and successor boundaries retained."
  dimensions := dimensions "same-held-remainder-class"
  exactResult := "ARITH-010 uniquely retains same-held-remainder-class with canonical identity, complete enumeration, root-bound forcing, post-registry exact observation, finite-successor closure and no extra rule."
  laws := ["Two wholes are congruent at a generated modulus exactly when complete grouping leaves the same held remainder class.", "seventeen and two occupy one residue class modulo five while eighteen does not"]
  inductionBase := "The One and the least complete carrier instantiate the relation with every required distinction held."
  inductionStep := "Appending one generated unit or one declared finite input preserves the prior trace and applies the same complete construction; omission, ambiguity or an extra rule halts."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "no semantic numerical zero, negative magnitude, irrational, imaginary or floating proof scalar", "structural absence is empty One; host 0 may only display absence or count artifacts", "no completed infinity, ungenerated continuum or infinite formal series is admitted", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","seventeen and two occupy one residue class modulo five while eighteen does not",observed⟩, ⟨"positive-finite","Every witness uses finite generated wholes, exact fractions or typed absence.",observed⟩, ⟨"no-target-selection","The survivor coordinates are preservation conditions fixed before observation access.",true⟩]
  why := "The frozen Mathematics census separately owns residue classes and congruence."
  derivation := "Two wholes are congruent at a generated modulus exactly when complete grouping leaves the same held remainder class."
  check := "Enumerate all 256 structural forms, retain one survivor, replay the exact witness, reject all four adverse controls and reconstruct through an implementation-distinct executable."
  limitations := "The law is depth-independent over supplied positive finite inputs; conventional continuum or completed-infinite statements require a separately registered correspondence certificate."
  correspondenceTerms := ["residue classes and congruence"]

def registrationData := empiricalRegistration spec

end SFT.MathematicsTranslation.Arithmetic.Entry010
