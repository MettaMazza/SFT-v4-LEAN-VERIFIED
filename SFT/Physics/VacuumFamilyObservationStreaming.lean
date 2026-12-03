import SFT.Physics.VacuumFamilyObservationValidation
import SFT.Host.SHA256Chunks
set_option maxHeartbeats 100000
set_option maxRecDepth 20000
namespace SFT.Physics.VacuumFamilyObservationStreaming
open SFT.Host SFT.Host.Canonical
open VacuumFamilyObservationDirect (sourcePath sourceHash preregistrationPath preregistrationHash sourceFiles SourceTexts certificate)
open SFT.Chemistry.NuclideCarrierAnalysis (Snapshot field bool)
def streamHash (bytes : ByteArray) : String := Text.append "sha256:" (SHA256Chunks.digest bytes)
theorem streamHashSame (bytes : ByteArray) : streamHash bytes=SFT.Materials.MaterialSource.bytesHash bytes := by
 unfold streamHash SFT.Materials.MaterialSource.bytesHash
 rw [SHA256Chunks.digestPreserved,SHA256Window.digestPreserved]
def verifySources (files : List Snapshot) : Except String Unit := do
 let record ← SFT.Materials.MaterialSource.readSnapshot files sourcePath
 if !Text.equal (streamHash record) sourceHash then throw "vacuum/inertia source record differs from its bound identity"
 let prereg ← SFT.Materials.MaterialSource.readSnapshot files preregistrationPath
 if !Text.equal (streamHash prereg) preregistrationHash then throw "vacuum/inertia preregistration differs from its frozen identity"
 let _ ← sourceFiles.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (streamHash bytes) expected then throw (Text.append "vacuum/inertia source differs: " path)
  pure ()
 pure ()
private theorem bindSame {α β : Type} (x : Except String α) (f g : α → Except String β)
 (h : ∀ a, f a=g a) : x.bind f=x.bind g := by
 cases x with
 | error e => rfl
 | ok a => exact h a
private theorem mapSame {α β : Type} (xs : List α) (f g : α → Except String β)
 (h : ∀ a, f a=g a) : xs.mapM f=xs.mapM g := by
 unfold List.mapM
 have loop : ∀ (ys : List α) (bs : List β), List.mapM.loop f ys bs=List.mapM.loop g ys bs := by
  intro ys
  induction ys with
  | nil => intro bs; rfl
  | cons a ys ih =>
   intro bs
   simp only [List.mapM.loop]
   rw [h a]
   apply bindSame
   intro b
   exact ih (b::bs)
 exact loop xs []
theorem verifySourcesSame (files : List Snapshot) : verifySources files=VacuumFamilyObservationDirect.verifySources files := by
 unfold verifySources VacuumFamilyObservationDirect.verifySources
 apply bindSame
 intro record
 rw [streamHashSame record]
 split <;> rename_i hrecord
 · dsimp only [Bind.bind, Except.bind, throw, throwThe, MonadExceptOf.throw]
 · dsimp only
   apply bindSame
   intro prereg
   rw [streamHashSame prereg]
   split <;> rename_i hprereg
   · dsimp only [Bind.bind, Except.bind, throw, throwThe, MonadExceptOf.throw]
   · have hm : (sourceFiles.mapM fun (path, expected) => do
       let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
       if !Text.equal (streamHash bytes) expected then throw (Text.append "vacuum/inertia source differs: " path)
       pure ()) = (sourceFiles.mapM fun (path, expected) => do
       let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
       if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) expected then throw (Text.append "vacuum/inertia source differs: " path)
       pure ()) := by
      apply mapSame
      intro (path, expected)
      apply bindSame
      intro bytes
      rw [streamHashSame bytes]
     rw [hm]

def directSourceCertificate (files : List Snapshot) (record : Value) (raw : SourceTexts) : Except String Value := do
 verifySources files
 certificate record raw
theorem directSame (files : List Snapshot) (record : Value) (raw : SourceTexts) :
 directSourceCertificate files record raw=VacuumFamilyObservationDirect.directSourceCertificate files record raw := by
 unfold directSourceCertificate VacuumFamilyObservationDirect.directSourceCertificate
 rw [verifySourcesSame]
def validate (files : List Snapshot) (record : Value) (raw : SourceTexts) (recordBytes : ByteArray)
 (derivationSeal host implementation : String) (before after : HostilePackage.Snapshot) : Except String Value := do
 let direct ← directSourceCertificate files record raw
 let directPassed ← field direct "all_passed" >>= bool
 let supported ← field direct "apparatus_measurement_not_invented" >>= bool
 let channel ← field direct "formal_channel_not_falsified_by_absent_apparatus_row" >>= bool
 if !directPassed || !supported || !channel then throw "vacuum/inertia direct source reconstruction failed"
 let base ← VacuumFamilyObservationBaseValidation.validate recordBytes derivationSeal host implementation before after
 VacuumFamilyObservationValidation.merge base.value direct
theorem validateSame (files : List Snapshot) (record : Value) (raw : SourceTexts) (bytes : ByteArray)
 (derivationSeal host implementation : String) (before after : HostilePackage.Snapshot) :
 validate files record raw bytes derivationSeal host implementation before after=
 VacuumFamilyObservationValidation.validate files record raw bytes derivationSeal host implementation before after := by
 unfold validate VacuumFamilyObservationValidation.validate
 rw [directSame]
end SFT.Physics.VacuumFamilyObservationStreaming
