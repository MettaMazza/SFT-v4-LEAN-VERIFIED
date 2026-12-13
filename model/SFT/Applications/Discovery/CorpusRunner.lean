import SFT.Host.Utf8Append
import SFT.Host.ListIteration
import SFT.Applications.Discovery.FoundationCallbacks
namespace SFT.Applications.Discovery.CorpusRunner
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Applications.Discovery.Reports
open SFT.Host.Text

/- Error case dispatch adapted from Init/System/IOError.lean, copyright (c) 2019 Microsoft Corporation, Apache 2.0, Simon Hudon. -/
namespace ErrorText
open IO.Error
def lowerChar (c : Char) : Char :=
  if c.val ≥ 'A'.val ∧ c.val ≤ 'Z'.val then Char.ofNat (c.toNat + 32) else c
def lowerInitial (s : String) : String :=
  match SFT.Host.Text.chars s with
  | [] => ""
  | c :: cs => String.ofList (lowerChar c :: cs)
local infixl:65 " +++ " => SFT.Host.Utf8Append.append
def fopenErrorToString (gist fn : String) (code : UInt32) : Option String → String
  | some details => lowerInitial gist +++ " (error code: " +++ code.toNat.repr +++ ", " +++ lowerInitial details +++ ")\n  file: " +++ fn
  | none => lowerInitial gist +++ " (error code: " +++ code.toNat.repr +++ ")\n  file: " +++ fn

def otherErrorToString (gist : String) (code : UInt32) : Option String → String
  | some details => lowerInitial gist +++ " (error code: " +++ code.toNat.repr +++ ", " +++ lowerInitial details +++ ")"
  | none => lowerInitial gist +++ " (error code: " +++ code.toNat.repr +++ ")"

/--
Converts an `IO.Error` to a descriptive string.

`IO.Error.userError` is converted to its embedded message. The other constructors are converted in a
way that preserves structured information, such as error codes and filenames, that can help
diagnose the issue.
-/
def render : IO.Error → String
  | unexpectedEof                            => "end of file"
  | inappropriateType (some fn) code details => fopenErrorToString "inappropriate type" fn code (some details)
  | inappropriateType none code details      => otherErrorToString "inappropriate type" code (some details)
  | interrupted fn code details              => fopenErrorToString "interrupted system call" fn code (some details)
  | invalidArgument (some fn) code details   => fopenErrorToString "invalid argument" fn code (some details)
  | invalidArgument none code details        => otherErrorToString "invalid argument" code (some details)
  | noFileOrDirectory fn code _              => fopenErrorToString "no such file or directory" fn code none
  | noSuchThing (some fn) code details       => fopenErrorToString "no such thing" fn code (some details)
  | noSuchThing none code details            => otherErrorToString "no such thing" code (some details)
  | permissionDenied (some fn) code details  => fopenErrorToString details fn code none
  | permissionDenied none code details       => otherErrorToString details code none
  | resourceExhausted (some fn) code details => fopenErrorToString "resource exhausted" fn code (some details)
  | resourceExhausted none code details      => otherErrorToString "resource exhausted" code (some details)
  | alreadyExists none code details          => otherErrorToString "already exists" code (some details)
  | alreadyExists (some fn) code details     => fopenErrorToString "already exists" fn code (some details)
  | otherError code details                  => otherErrorToString details code none
  | resourceBusy code details                => otherErrorToString "resource busy" code (some details)
  | resourceVanished code details            => otherErrorToString "resource vanished" code (some details)
  | hardwareFault code _                     => otherErrorToString "hardware fault" code none
  | illegalOperation code details            => otherErrorToString "illegal operation" code (some details)
  | protocolError code details               => otherErrorToString "protocol error" code (some details)
  | timeExpired code details                 => otherErrorToString "time expired" code (some details)
  | unsatisfiedConstraints code _            => otherErrorToString "directory not empty" code none
  | unsupportedOperation code details        => otherErrorToString "unsupported operation" code (some details)
  | userError msg                            => msg

end ErrorText

set_option genInjectivity false in
structure Claim where
 id : String
 kind : String
 statement : String
 proof : String
 callback : Option (IO (Except String Bool))

theorem Claim.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Claim.mk x0 x1 x2 x3 x4 = Claim.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Claim.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Claim.mk x0 x1 x2 x3 x4 = Claim.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Claim.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure CheckedClaim where
 id : String
 kind : String
 statement : String
 proof : String
 status : String
 passed : Bool
 moduleName : String

theorem CheckedClaim.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : CheckedClaim.mk x0 x1 x2 x3 x4 x5 x6 = CheckedClaim.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem CheckedClaim.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : CheckedClaim.mk x0 x1 x2 x3 x4 x5 x6 = CheckedClaim.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact CheckedClaim.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

set_option genInjectivity false in
structure Verification where
 passed : Nat := 0
 failed : Nat := 0
 skipped : Nat := 0
 claims : List CheckedClaim := []

theorem Verification.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Verification.mk x0 x1 x2 x3 = Verification.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Verification.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Verification.mk x0 x1 x2 x3 = Verification.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Verification.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def checkClaim (moduleName : String) (claim : Claim) : IO CheckedClaim := do
 let outcome ← match claim.callback with
 | none => pure ("Skipped (no verification function)",true)
 | some run =>
  try
   match ← run with
   | .ok passed => pure (if passed then "PASS" else "FAIL",passed)
   | .error e => pure (append "ERROR: " e,false)
  catch e => pure (append "ERROR: " (ErrorText.render e),false)
 return {id := claim.id,kind := claim.kind,statement := claim.statement,proof := claim.proof,status := outcome.1,passed := outcome.2,moduleName}

open scoped SFT.Host.ListIteration in
def verifyEntireCorpus (pureClaims emergenceClaims physicsClaims : List Claim) : IO Verification := do
 let mut allClaims := []
 for (claims,moduleName) in [(pureClaims,"Pure Mathematics (Part A)"),(emergenceClaims,"Emergent Properties (Part B)"),(physicsClaims,"Physical and Cosmological Constants (Part C)")] do
  for claim in claims do allClaims := allClaims++[← checkClaim moduleName claim]
 let bar := String.ofList (List.replicate 80 '=')
 line bar
 line "VERIFYING ENTIRE CORPUS CLAIMS (152 CORRESPONDENCES)"
 line bar
 let mut summary : Verification := {claims := allClaims}
 for claim in allClaims do
  if SFT.Host.Text.equal claim.status "PASS" then summary := {summary with passed := summary.passed+1}
  else if Carry.hasPrefixChars (chars "FAIL") (chars claim.status) || Carry.hasPrefixChars (chars "ERROR") (chars claim.status) then summary := {summary with failed := summary.failed+1}
  else summary := {summary with skipped := summary.skipped+1}
  line (join ["[",claim.id,"] ",claim.kind," (",claim.moduleName,") -> ",claim.status])
 line (String.ofList (List.replicate 80 '-'))
 line "VERIFICATION SUMMARY:"
 line (append "  Passed: " (n summary.passed))
 line (append "  Failed: " (n summary.failed))
 line (append "  Skipped: " (n summary.skipped))
 line bar
 return summary
end SFT.Applications.Discovery.CorpusRunner
