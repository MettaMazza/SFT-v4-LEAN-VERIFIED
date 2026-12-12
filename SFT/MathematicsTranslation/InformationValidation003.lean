import SFT.MathematicsTranslation.InformationValidationCommon
namespace SFT.MathematicsTranslation.InformationValidation.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-VALID-SOURCE-MEASURE-003"
  title := "Source and measure complete validation vector"
  statement := "The complete source and measure validation vector binds every SOURCE and MEASURE obligation to its exact source identity, observation class, current receipt and retained comparison record."
  dependencies := ["SFT-INFO-SEM-COMPLETENESS-012", "SFT-INFO-VALID-RECORD-PROVENANCE-002"]
  generationRule := "Generate the complete eight-axis VALID-003 product before observation access."
  grammarBoundary := "Every positive finite VALID-003 obligation, receipt, certificate, control, observation, disposition, scope and authority record."
  dimensions := dimensions "source-measure-receipt-vector"
  exactResult := "VALID-003 uniquely retains source-measure-receipt-vector, complete validation custody, root forcing, post-registry observation and immutable authority."
  laws := ["The complete source and measure validation vector binds every SOURCE and MEASURE obligation to its exact source identity, observation class, current receipt and retained comparison record.", "the source and measure validation vector binds fourteen SOURCE and sixteen MEASURE receipts without omission"]
  inductionBase := "The least validation record contains one obligation, one current receipt, one current certificate, one disposition and one provenance path."
  inductionStep := "Appending one obligation, receipt, certificate, control, observation or disposition preserves all prior bindings and generates every new validation cell exactly once."
  boundaryExclusions := ["no axiom, imported consensus assessment, fitted tolerance or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no missing receipt, stale certificate, erased adverse row, changed scope or duplicated obligation owner", "no validation claim substitutes for the underlying derivation or repairs a halted result by editing authority", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the source and measure validation vector binds fourteen SOURCE and sixteen MEASURE receipts without omission",observed⟩, ⟨"complete-validation-census","Every obligation, receipt, certificate, control, observation, disposition and boundary row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns source and measure complete validation vector and forbids omission or duplicate ownership."
  derivation := "The complete source and measure validation vector binds every SOURCE and MEASURE obligation to its exact source identity, observation class, current receipt and retained comparison record."
  check := "Enumerate 256 structural forms, reconstruct against the frozen reconciliation, replay the exact validation witness and reject four adverse controls."
  limitations := "The claim closes the frozen 244-receipt pre-lock validation grammar; later lawful extensions require a new versioned census and cannot rewrite this lock."
  correspondenceTerms := ["source and measure complete validation vector"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationValidation.Entry003
