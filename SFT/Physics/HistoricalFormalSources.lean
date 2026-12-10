import Lean.Data.Json
import SFT.Physics.CollectiveObservationValidation
import SFT.Physics.StellarObservationValidation

namespace SFT.Physics.HistoricalFormalSources
open SFT.Host.Canonical

-- The two pinned JSON documents use only integral numbers and unique keys.
-- Their complete byte sequences remain subject to the original hash checks.
def convert : Nat → Lean.Json → Except String Value
 | 0,_ => .error "record nesting exceeds limit"
 | _+1,.null => pure .null
 | _+1,.bool b => pure (.boolean b)
 | _+1,.str s => pure (.text s)
 | _+1,.num n => if n.exponent == 0 then pure (.integer n.mantissa) else throw "noninteger"
 | n+1,.arr a => do pure (.array (← a.toList.mapM (convert n)))
 | n+1,.obj o => do
   let fields ← o.toList.mapM fun (k,v) => do pure (k,← convert n v)
   pure (.object fields)

def decode (bytes : ByteArray) : Except String Value := do
 let some s := String.fromUTF8? bytes | throw "invalid UTF-8"
 convert 64 (← Lean.Json.parse s)

abbrev Files := List (String × ByteArray)

-- Use the same lookup as authoritativeRecord, including its first-match rule.
def fromSource {α : Type} (files : Files) (path : String)
    (parse : ByteArray → Except String Value)
    (validate : Files → Value → Except String α) : Except String α :=
 match PostNewtonianRecords.fileBytes files path with
 | .error e => .error e
 | .ok bytes =>
   match parse bytes with
   | .error e => .error e
   | .ok record => validate files record

theorem successUsesSelectedBytes {α : Type} (files : Files) (path : String)
    (parse : ByteArray → Except String Value)
    (validate : Files → Value → Except String α) (result : α)
    (success : fromSource files path parse validate = .ok result) :
    ∃ bytes record, PostNewtonianRecords.fileBytes files path = .ok bytes ∧
      parse bytes = .ok record ∧ validate files record = .ok result := by
 unfold fromSource at success
 cases found : PostNewtonianRecords.fileBytes files path with
 | error e => rw [found] at success; cases success
 | ok bytes =>
   rw [found] at success
   change (match parse bytes with | .error e => Except.error e | .ok record => validate files record) = Except.ok result at success
   cases parsed : parse bytes with
   | error e => rw [parsed] at success; cases success
   | ok record =>
     rw [parsed] at success
     exact ⟨bytes,record,rfl,parsed,success⟩

def collective (files : Files) (sealId host implementation : String)
    (before after : HostilePackage.Snapshot) :=
 fromSource files CollectiveObservationRecords.sourcePath decode (fun same record =>
   CollectiveObservationValidation.validate same record CollectiveObservationExperiment.claimId
     sealId host implementation before after)

def stellar (files : Files) (sealId host implementation : String)
    (before after : HostilePackage.Snapshot) :=
 fromSource files StellarObservationRecords.sourcePath decode (fun same record =>
   StellarObservationValidation.validate same record StellarObservationExperiment.claimId
     sealId host implementation before after)
end SFT.Physics.HistoricalFormalSources
