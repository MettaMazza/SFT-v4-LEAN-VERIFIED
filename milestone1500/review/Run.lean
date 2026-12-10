import SFT.Chemistry.OwnershipMaterialsHandoffExecution
import SFT.Chemistry.OwnershipBiologyHandoffExecution
import SFT.Chemistry.OwnershipMedicineHandoffExecution
import SFT.Chemistry.OwnershipEarthHandoffExecution
import SFT.Chemistry.OwnershipAstronomyHandoffExecution
import SFT.Chemistry.OwnershipCompleteGraphHandoffExecution
import SFT.Materials.CrysDiffractionAmplitudeExecution
import SFT.Materials.CrysStructureFactorExecution
import SFT.Materials.CrysTextureOrientationExecution
import SFT.Materials.CrysShortRangeDiffuseExecution
import SFT.Materials.CrysStackingFaultDiffractionExecution
import SFT.Materials.CrysTwinDomainExecution
import SFT.Materials.CrysModulatedIncommensurateExecution
import SFT.Chemistry.HandoffGraph
import SFT.Materials.CrystallographyDerivations
import Lean.Data.Json
open SFT.Chemistry SFT.Materials SFT.Host.Canonical SFT.Physics ValidationVectorV2Source HandoffSource
open SFT.Foundation.AdmissionControls (admissionIdentity)
namespace SFT.Translation1500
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
def load (p : System.FilePath) : IO Value := do IO.ofExcept (decode (← IO.FS.readBinFile p))
def snapshotFiles (root : System.FilePath) (paths : List String) :
    IO (List File × HostilePackage.Snapshot) := do
 let files : List File ← paths.mapM fun (p : String) => do pure ⟨p,← IO.FS.readBinFile (root / p)⟩
 let hashes := files.map fun f => (f.path,fileHash f.bytes)
 let digest := admissionIdentity (HostilePackage.snapshotPayload root.toString hashes)
 pure (files,⟨root.toString,hashes,digest⟩)

inductive Family where
 | hand (spec : HandoffExperiment.Spec)
 | crys (spec : CrysExperiment.Spec)

structure Entry where
 id : String
 manifestHash : String
 family : Family
 program : String → Value

def entry : String → Except String Entry
 | "SFT-CHEM-MATERIALS-OWNERSHIP-HANDOFF-001" => pure ⟨"SFT-CHEM-MATERIALS-OWNERSHIP-HANDOFF-001","sha256:84149933b84994da8167cb5464ccc448e6b91769e043d2e64ccfbff9973ef183",.hand SFT.Chemistry.OwnershipMaterialsHandoffExecution.specification,SFT.Chemistry.OwnershipMaterialsHandoffExecution.program⟩
 | "SFT-CHEM-BIOLOGY-OWNERSHIP-HANDOFF-002" => pure ⟨"SFT-CHEM-BIOLOGY-OWNERSHIP-HANDOFF-002","sha256:6fb1ca127997ac4d47465039d99a34d679be44a88fd9a8a748f52248a41883d4",.hand SFT.Chemistry.OwnershipBiologyHandoffExecution.specification,SFT.Chemistry.OwnershipBiologyHandoffExecution.program⟩
 | "SFT-CHEM-MEDICINE-OWNERSHIP-HANDOFF-003" => pure ⟨"SFT-CHEM-MEDICINE-OWNERSHIP-HANDOFF-003","sha256:695527d64b6972f19ac35c93531266d2eec314982198ec2dbc6c2f470f12f500",.hand SFT.Chemistry.OwnershipMedicineHandoffExecution.specification,SFT.Chemistry.OwnershipMedicineHandoffExecution.program⟩
 | "SFT-CHEM-EARTH-ENVIRONMENT-OWNERSHIP-HANDOFF-004" => pure ⟨"SFT-CHEM-EARTH-ENVIRONMENT-OWNERSHIP-HANDOFF-004","sha256:c556bb94401562c5d98af17f95e8090ae40a2ba58b80c3a1b0e04870acd0226e",.hand SFT.Chemistry.OwnershipEarthHandoffExecution.specification,SFT.Chemistry.OwnershipEarthHandoffExecution.program⟩
 | "SFT-CHEM-ASTRONOMY-OWNERSHIP-HANDOFF-005" => pure ⟨"SFT-CHEM-ASTRONOMY-OWNERSHIP-HANDOFF-005","sha256:177675ea5e0b2f12f1265f53b966eb74502fffde433439c79617c82d03212276",.hand SFT.Chemistry.OwnershipAstronomyHandoffExecution.specification,SFT.Chemistry.OwnershipAstronomyHandoffExecution.program⟩
 | "SFT-CHEM-CROSS-BRANCH-ONE-OWNER-COMPLETENESS-006" => pure ⟨"SFT-CHEM-CROSS-BRANCH-ONE-OWNER-COMPLETENESS-006","sha256:ae800fd5a6813dfbc6447318d13230f25db6ea94fe24150d3b8dc78af60ee69b",.hand SFT.Chemistry.OwnershipCompleteGraphHandoffExecution.specification,SFT.Chemistry.OwnershipCompleteGraphHandoffExecution.program⟩
 | "SFT-MAT-CRYS-DIFFRACTION-AMPLITUDE-001" => pure ⟨"SFT-MAT-CRYS-DIFFRACTION-AMPLITUDE-001","sha256:1d969bc2fb8dd266df6bd325e65242143c606db2ee126e2dc620a466e5a4a0c2",.crys SFT.Materials.CrysDiffractionAmplitudeExecution.specification,SFT.Materials.CrysDiffractionAmplitudeExecution.program⟩
 | "SFT-MAT-CRYS-STRUCTURE-FACTOR-002" => pure ⟨"SFT-MAT-CRYS-STRUCTURE-FACTOR-002","sha256:437b3a8756bc97af522d1f37a49d5b516d6b339268f3e45dda9b031d001884c7",.crys SFT.Materials.CrysStructureFactorExecution.specification,SFT.Materials.CrysStructureFactorExecution.program⟩
 | "SFT-MAT-CRYS-TEXTURE-ORIENTATION-003" => pure ⟨"SFT-MAT-CRYS-TEXTURE-ORIENTATION-003","sha256:d9350a3274d5c68aa4cd592e5f8cdcc9600a97b3f691f8d15d14488bf927a1d7",.crys SFT.Materials.CrysTextureOrientationExecution.specification,SFT.Materials.CrysTextureOrientationExecution.program⟩
 | "SFT-MAT-CRYS-SHORT-RANGE-DIFFUSE-004" => pure ⟨"SFT-MAT-CRYS-SHORT-RANGE-DIFFUSE-004","sha256:94e3e0bf5d0976ba5f64f7cb541f4b7174e2adb37dd9568c63d647a20484912d",.crys SFT.Materials.CrysShortRangeDiffuseExecution.specification,SFT.Materials.CrysShortRangeDiffuseExecution.program⟩
 | "SFT-MAT-CRYS-STACKING-FAULT-DIFFRACTION-005" => pure ⟨"SFT-MAT-CRYS-STACKING-FAULT-DIFFRACTION-005","sha256:f75c5846ee3749e3efd34835496d4cdff39b1d458f37a6f586e59401550b9152",.crys SFT.Materials.CrysStackingFaultDiffractionExecution.specification,SFT.Materials.CrysStackingFaultDiffractionExecution.program⟩
 | "SFT-MAT-CRYS-TWIN-DOMAIN-006" => pure ⟨"SFT-MAT-CRYS-TWIN-DOMAIN-006","sha256:fea627ec346677b7ede6121f7d1e249e4d6e7271345db6ae0b4b1ccf6dc5f8f4",.crys SFT.Materials.CrysTwinDomainExecution.specification,SFT.Materials.CrysTwinDomainExecution.program⟩
 | "SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007" => pure ⟨"SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007","sha256:9727a3945b14ac18d23d86b08e6bf3b01f49a80bbfa4c44bb4e834a3e4b5269b",.crys SFT.Materials.CrysModulatedIncommensurateExecution.specification,SFT.Materials.CrysModulatedIncommensurateExecution.program⟩
 | _ => throw "entry outside this translation interval"

def readValue (files : List File) (path : String) := fileBytes files path >>= decode

def manifest (files : List File) : Value := .array (files.map fun f =>
 .object [("path",.text f.path),("content_hash",.text (fileHash f.bytes))])

def handRegistry := "census/chemistry_hand_001_006_dependency_registry_v2.json"
def handVector := "experiments/external_sources/chemistry/hand_001_006_complete_handoff_vector_v2.json"
def crysRegistry := "census/materials_crys_001_008_target_registry_v1.json"
def crysManifest := "experiments/external_sources/materials/crys_001_008_v3/source_custody_manifest.json"
def crysVector := "experiments/external_sources/materials/crys_001_008_v3/complete_evidence_vector_v1.json"

def beginExperiment (e : Entry) (files : List File) (hash host implementation : String)
    (before : HostilePackage.Snapshot) : Except String (HostilePackage.Snapshot → Except String Value) := do
 match e.family with
 | .hand spec => HandoffExperiment.validate spec (← readValue files handRegistry) (← readValue files handVector) files hash host implementation before
 | .crys spec => CrysExperiment.validate spec (← readValue files crysRegistry) (← readValue files crysManifest) (← readValue files crysVector) files hash host implementation before

def independent (e : Entry) (files : List File) (sealed : Value) : Except String Value := do
 match e.family with
 | .hand spec => HandoffIndependent.verify spec.number (← readValue files handRegistry) (← readValue files handVector) sealed
 | .crys spec => CrysIndependent.verify spec.claimId (← readValue files crysVector) files sealed

def graphRows (files : List File) (registry : Value) : Except String (List HandoffGraph.Row) := do
 (← rows registry "complete_owner_dependency_graph").mapM fun row => do
  let path ← str row "registration_path"
  HandoffGraph.bindRow row (← readValue files path)

def graphOrder (files : List File) (order : List String) : Except String Nat := do
 let registry ← readValue files handRegistry
 let graph ← graphRows files registry
 let ordered ← order.mapM fun id =>
  match graph.find? (fun row => row.id == id) with
  | none => throw "unknown graph vertex"
  | some row => pure row
 unless graph.length == ordered.length do throw "incomplete graph order"
 HandoffGraph.verify registry ordered

def pathsFor (e : Entry) (config : Value) : Except String (List String) := do
 let records ← rows config "manifest"
 unless CanonicalExecutionChunks.identity (.array records) == e.manifestHash do throw "wrong pinned source manifest"
 records.mapM (fun row => str row "path")

def run (folder : System.FilePath) (config : Value) (host implementation : String) : IO Value := do
 let e ← IO.ofExcept (str config "id" >>= entry)
 let paths ← IO.ofExcept (pathsFor e config)
 let (files,before) ← snapshotFiles folder paths
 let actual := CanonicalExecutionChunks.identity (manifest files)
 unless actual == e.manifestHash do throw (IO.userError "source bytes changed")
 let program := e.program actual
 let hash := CanonicalExecutionChunks.identity program
 let fields ← IO.ofExcept (object program)
 let sealed := Value.object ([("claim_id",.text e.id),("seal_hash",.text hash)] ++ fields)
 let finish ← IO.ofExcept (beginExperiment e files hash host implementation before)
 let (_,afterState) ← snapshotFiles folder paths
 let empirical ← IO.ofExcept (finish afterState)
 let result ← IO.ofExcept (independent e files sealed)
 pure (.object [("sealed",sealed),("empirical",empirical),("independent",result)])
end SFT.Translation1500

def main (args : List String) : IO Unit := do
 let [folder,config,host,implementation] := args | throw (IO.userError "expected pinned folder, entry manifest, host and implementation")
 let result ← SFT.Translation1500.run folder (← SFT.Translation1500.load config) host implementation
 IO.println (render result)
