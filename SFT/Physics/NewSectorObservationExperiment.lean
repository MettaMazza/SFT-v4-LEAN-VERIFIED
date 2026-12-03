import SFT.Foundation.AdmissionControls
import SFT.Host.SHA256Chunks
import SFT.Physics.ObservationPrediction
import SFT.Physics.NewSectorObservationEvidence
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
namespace SFT.Physics.NewSectorObservationExperiment
open SFT.Host SFT.Host.Canonical
open SFT.Foundation.AdmissionControls (admissionIdentity)
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def nonblank := CapabilityValues.nonblank

abbrev TargetRow := ObservationCarrier.ExternalTargetRow
def claimId : String := "SFT-PHYS-VALIDATION-NEW-SECTOR-COMPLETE-FAMILY-095"
def experimentId : String := "SFT-EXP-PHYS-NEW-SECTOR-COMPLETE-FAMILY-095"
def expectedLabel : String := "complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"
def frozenRelation : String := "The known external anchors reproduce three weak carriers, three colour charges and eight gluons and retain the known lepton/quark categories used in the 110-kind census. PDG lists axion-like, heavy-neutral-lepton and supersymmetric classes as search subjects, not confirmed additions in this record. ATLAS searches semi-visible/emerging confining dark jets and missing momentum and reports model-dependent exclusions, establishing the relevance of the sealed signature classes but not the specific 24/48 inventories, slopes 4/6 or a Smithion discovery. The existing dark record supports exact 27/5 abundance correspondence and additional gravitating support while retaining no registered Smithion mass. Thus every penta/hepta quantity remains a precise standing test; current non-observation neither confirms nor retires it."
def sourcePath : String := "experiments/external_sources/physics/snapshots/new-sector-complete-family-source-record-2026-07-28.json"
def snapshotHash : String := "sha256:6174396364e66e1367accedb5b46d67eaa1e8a1290084c35850df27f3def63e7"
def falsification : String := "Reject if any formal receipt, preregistration, artifact or row changes; if a known count/category, searched hypothesis, collider signature/limit, abundance/gravity row or unmeasured-standing status is omitted; if a search is relabelled as discovery; if non-observation is relabelled as retirement; or if observation alters a formal survivor."
def program := ObservationPrediction.predictionProgram experimentId expectedLabel
def programValue : Value := CapabilityExecution.canonicalProgram program
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text program.programId),("instructions",.array (program.instructions.map CapabilityExecution.canonicalInstruction))]
def targetRows : List TargetRow := [⟨"KNOWN-SECTOR-CARRIER-ANCHORS","PDG-FORCE-SECTOR-ANCHORS-2025","Complete known-sector counts plus unmeasured new-sector boundary","complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"⟩,⟨"KNOWN-FERMION-KIND-INVENTORY","PDG-SUMMARY-TABLES-2025","Known gauge/Higgs, lepton and quark summary categories","complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"⟩,⟨"OUTSIDE-LIST-SEARCH-STATUS","PDG-SEARCHES-HYPOTHETICAL-PARTICLES-2025","Axion-like, heavy-neutral-lepton and supersymmetric search categories","complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"⟩,⟨"CONFINING-JET-AND-MISSING-MOMENTUM-SEARCH","ATLAS-DARK-SECTOR-JETS-2025","Semi-visible and emerging dark jets, missing momentum and model-dependent exclusions","complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"⟩,⟨"SMITHION-ABUNDANCE-GRAVITY-AND-MEASUREMENT-STATUS","DARK-SMITHION-STANDING-RECORD-2026","Abundance, gravitating support and no-registered-Smithion-mass boundary","complete-new-sector-record__known-three-eight-anchors__known-fermion-categories__outside-list-classes-searched-not-confirmed__dark-jets-and-missing-momentum-searched__penta-hepta-and-smithions-remain-standing"⟩]

def registration : Value := .object [
 ("experiment_id",.text experimentId),("claim_id",.text claimId),
 ("frozen_relation",.text frozenRelation),("source_snapshot_path",.text sourcePath),
 ("source_snapshot_hash",.text snapshotHash),
 ("target_ids",.array (targetRows.map fun row => .text row.targetId)),
 ("target_locators",.array (targetRows.map fun row => .array [.text row.targetId,.text row.sourceId,.text row.sourceLocator])),
 ("prediction_program",programDocument),("expected_observation_label",.text expectedLabel),
 ("falsification_condition",.text falsification),("all_rows_required",.boolean true),
 ("target_inaccessible_before_seal",.boolean true)]

def registrationHash : String := admissionIdentity registration

def sourceMatches (bytes : ByteArray) : Bool :=
 Text.equal (Text.append "sha256:" (SHA256Chunks.digest bytes)) snapshotHash

def checkSource (bytes : ByteArray) : Except String Unit :=
 if sourceMatches bytes then .ok () else .error "ValueError: external measurement snapshot differs from registration"

def envelope (derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (admissionIdentity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array (targetRows.map fun row => .text row.targetId)),
 ("frozen_relation_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash)]

def targets : List (String × Value) := targetRows.map fun row =>
 (row.targetId,labelValue "external-observation" row.observedLabel)

def targetsValue : Value := .object targets

theorem completeTargetCount : targetRows.length = 5 := rfl

theorem completeTargetLabels : targetRows.map ObservationCarrier.ExternalTargetRow.observedLabel = [expectedLabel,expectedLabel,expectedLabel,expectedLabel,expectedLabel] := rfl

theorem changedSourceRejected (bytes : ByteArray) (changed : sourceMatches bytes = false) :
 checkSource bytes = .error "ValueError: external measurement snapshot differs from registration" := by
 unfold checkSource
 rw [changed]
 rfl

def specDependencies : List String := ["SFT-PHYS-PENTA-COMPLETE-PHENOTYPE-088", "SFT-PHYS-HEPTA-COMPLETE-PHENOTYPE-089", "SFT-PHYS-PENTA-BETA-SLOPE-090", "SFT-PHYS-HEPTA-BETA-SLOPE-091", "SFT-PHYS-CATEGORY-CLEAN-PARTICLE-CENSUS-092", "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093", "SFT-PHYS-SMITHION-INTERACTION-SEARCH-SIGNATURES-094", "SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001", "SFT-PHYS-MEAS-TARGET-CUSTODY-001", "SFT-PHYS-MEAS-UNCERTAINTY-001", "SFT-MATH-EXACT-ARITHMETIC-001"]
def specDimensions : List (String × List Bool) := [("carrier",[false,true]),("relation",[false,true]),("provenance",[false,true]),("prediction",[false,true]),("record",[false,true]),("rows",[false,true]),("generality",[false,true]),("extension",[false,true])]

def uniqueNames : List String → Bool
 | [] => true
 | head::tail => !(tail.any (Text.equal head)) && uniqueNames tail

def specWitnesses : Except String Bool := .ok (NewSectorObservationWitnesses.witnesses.all NewSectorObservationWitnesses.Witness.passed)

def validateSpec : Except String Unit := do
 if !(Text.chars "SFT-PHYS-").isPrefixOf (Text.chars claimId) ||
    !(Text.chars "SFT-EXP-PHYS-").isPrefixOf (Text.chars experimentId) then
   .error "ValueError: empirical Physics identity is invalid"
 else if specDependencies.isEmpty || specDimensions.length != 8 || targetRows.isEmpty then
   .error "ValueError: empirical Physics law lacks dependencies, eight dimensions or targets"
 else if !uniqueNames (specDimensions.map Prod.fst) then
   .error "ValueError: empirical Physics law contains duplicate dimensions"
 else if !(specDimensions.all (fun d => d.2.length == 2)) then
   .error "ValueError: each empirical dimension must exhaust two registered forms"
 else if !(specDimensions.all (fun d => (d.2.filter id).length == 1)) then
   .error "ValueError: dimension requires one preserving form"
 else if !nonblank expectedLabel || !nonblank falsification then
   .error "ValueError: empirical prediction or falsification condition is missing"
 else if !uniqueNames (targetRows.map ObservationCarrier.ExternalTargetRow.targetId) then
   .error "ValueError: empirical target identities are duplicated"
 else
   let witnesses ← specWitnesses
   if witnesses then .ok () else .error "ValueError: empirical Physics operational witness failed"

theorem specWitnessesPassed : specWitnesses = .ok true := congrArg (fun value : Bool => (Except.ok value : Except String Bool)) NewSectorObservationWitnesses.allWitnessesPass

theorem registeredSpecValid : validateSpec = .ok () := by
 unfold validateSpec
 rewrite [specWitnessesPassed]
 rfl
#print axioms registeredSpecValid

theorem sourceMatchesOriginal (bytes : ByteArray) :
 sourceMatches bytes = Text.equal (Text.append "sha256:" (SHA256.digest bytes)) snapshotHash := by
 unfold sourceMatches
 rw [SHA256Chunks.digestPreserved]

end SFT.Physics.NewSectorObservationExperiment
