import SFT.Applications.Discovery.FoundationCallbacks
namespace SFT.Applications.Discovery.CorpusRunner
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Applications.Discovery.Reports
open SFT.Host.Text

structure Claim where
 id : String
 kind : String
 statement : String
 proof : String
 callback : Option (IO (Except String Bool))
structure CheckedClaim where
 id : String
 kind : String
 statement : String
 proof : String
 status : String
 passed : Bool
 moduleName : String
structure Verification where
 passed : Nat := 0
 failed : Nat := 0
 skipped : Nat := 0
 claims : List CheckedClaim := []

def checkClaim (moduleName : String) (claim : Claim) : IO CheckedClaim := do
 let outcome ← match claim.callback with
 | none => pure ("Skipped (no verification function)",true)
 | some run =>
  try
   match ← run with
   | .ok passed => pure (if passed then "PASS" else "FAIL",passed)
   | .error e => pure (append "ERROR: " e,false)
  catch e => pure (append "ERROR: " e.toString,false)
 return {id := claim.id,kind := claim.kind,statement := claim.statement,proof := claim.proof,status := outcome.1,passed := outcome.2,moduleName}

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
