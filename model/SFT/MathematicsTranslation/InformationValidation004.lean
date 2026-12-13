import SFT.MathematicsTranslation.InformationValidationCommon
namespace SFT.MathematicsTranslation.InformationValidation.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-VALID-SIGNAL-SAMPLING-004"
  title := "Signal and sampling complete validation vector"
  statement := "The complete signal and sampling validation vector binds every SIGNAL obligation to one exact signal support, sampling boundary, reconstruction witness, current receipt and adverse control set."
  dependencies := ["SFT-INFO-SEM-COMPLETENESS-012", "SFT-INFO-VALID-SOURCE-MEASURE-003"]
  generationRule := "Generate the complete eight-axis VALID-004 product before observation access."
  grammarBoundary := "Every positive finite VALID-004 obligation, receipt, certificate, control, observation, disposition, scope and authority record."
  dimensions := dimensions "signal-sampling-receipt-vector"
  exactResult := "VALID-004 uniquely retains signal-sampling-receipt-vector, complete validation custody, root forcing, post-registry observation and immutable authority."
  laws := ["The complete signal and sampling validation vector binds every SIGNAL obligation to one exact signal support, sampling boundary, reconstruction witness, current receipt and adverse control set.", "the signal and sampling validation vector binds all fourteen SIGNAL receipts without omission"]
  inductionBase := "The least validation record contains one obligation, one current receipt, one current certificate, one disposition and one provenance path."
  inductionStep := "Appending one obligation, receipt, certificate, control, observation or disposition preserves all prior bindings and generates every new validation cell exactly once."
  boundaryExclusions := ["no axiom, imported consensus assessment, fitted tolerance or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no missing receipt, stale certificate, erased adverse row, changed scope or duplicated obligation owner", "no validation claim substitutes for the underlying derivation or repairs a halted result by editing authority", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the signal and sampling validation vector binds all fourteen SIGNAL receipts without omission",observed⟩, ⟨"complete-validation-census","Every obligation, receipt, certificate, control, observation, disposition and boundary row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before observation access.",true⟩]
  why := "The frozen census separately owns signal and sampling complete validation vector and forbids omission or duplicate ownership."
  derivation := "The complete signal and sampling validation vector binds every SIGNAL obligation to one exact signal support, sampling boundary, reconstruction witness, current receipt and adverse control set."
  check := "Enumerate 256 structural forms, reconstruct against the frozen reconciliation, replay the exact validation witness and reject four adverse controls."
  limitations := "The claim closes the frozen 244-receipt pre-lock validation grammar; later lawful extensions require a new versioned census and cannot rewrite this lock."
  correspondenceTerms := ["signal and sampling complete validation vector"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InformationValidation.Entry004
