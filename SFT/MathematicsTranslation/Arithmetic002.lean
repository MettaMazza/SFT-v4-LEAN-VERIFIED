import SFT.MathematicsTranslation.ArithmeticCommon

namespace SFT.MathematicsTranslation.Arithmetic.Entry002

def observed : Bool := observation002

def spec : LawSpec where
  claimId := "SFT-MATH-ARITH-JUNCTION-ADDITION-002"
  title := "Addition and disjoint-junction arithmetic"
  statement := "Addition is the complete junction of two held-disjoint generated traces, with every source unit retained exactly once."
  dependencies := ["SFT-MATH-EXACT-ARITHMETIC-001", "SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-ARITH-GENERATED-SUCCESSION-001"]
  generationRule := "Generate the complete eight-axis ARITH-002 structural product before opening any observation."
  grammarBoundary := "Every supplied positive finite ARITH-002 carrier inside the registered arithmetic question, with exact absence, orientation, provenance and successor boundaries retained."
  dimensions := dimensions "complete-disjoint-junction"
  exactResult := "ARITH-002 uniquely retains complete-disjoint-junction with canonical identity, complete enumeration, root-bound forcing, post-registry exact observation, finite-successor closure and no extra rule."
  laws := ["Addition is the complete junction of two held-disjoint generated traces, with every source unit retained exactly once.", "disjoint three-cell and five-cell traces join to eight cells"]
  inductionBase := "The One and the least complete carrier instantiate the relation with every required distinction held."
  inductionStep := "Appending one generated unit or one declared finite input preserves the prior trace and applies the same complete construction; omission, ambiguity or an extra rule halts."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "no semantic numerical zero, negative magnitude, irrational, imaginary or floating proof scalar", "structural absence is empty One; host 0 may only display absence or count artifacts", "no completed infinity, ungenerated continuum or infinite formal series is admitted", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","disjoint three-cell and five-cell traces join to eight cells",observed⟩, ⟨"positive-finite","Every witness uses finite generated wholes, exact fractions or typed absence.",observed⟩, ⟨"no-target-selection","The survivor coordinates are preservation conditions fixed before observation access.",true⟩]
  why := "The frozen Mathematics census separately owns addition and disjoint-junction arithmetic."
  derivation := "Addition is the complete junction of two held-disjoint generated traces, with every source unit retained exactly once."
  check := "Enumerate all 256 structural forms, retain one survivor, replay the exact witness, reject all four adverse controls and reconstruct through an implementation-distinct executable."
  limitations := "The law is depth-independent over supplied positive finite inputs; conventional continuum or completed-infinite statements require a separately registered correspondence certificate."
  correspondenceTerms := ["addition and disjoint-junction arithmetic"]

def registrationData := empiricalRegistration spec

end SFT.MathematicsTranslation.Arithmetic.Entry002
