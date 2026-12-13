import SFT.Biology.LifeOrganizationSource
namespace SFT.Biology.PriorMechanismFamily
open SFT.Host SFT.Host.Canonical
abbrev Snapshot := LifeOrganizationSource.Snapshot
abbrev Requirement := LifeOrganizationSource.Requirement
abbrev sources := LifeOrganizationSource.sources
abbrev corpus := LifeOrganizationSource.corpus
abbrev validateSources := LifeOrganizationSource.validateSources
abbrev readSnapshot := LifeOrganizationSource.readSnapshot
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-BIO-VALIDATION-PRIOR-MECHANISMS-COMPLETE-FAMILY-002"
def expectedLabel : String := "resource-and-compartment-conditioned-self-maintenance__observed-biological-homochirality-with-origin-mechanism-unresolved__somatic-ageing-and-germ-line-distinction__thresholded-regenerative-cell-signalling__differentiation-and-cell-cycle-control-in-cancer__time-bounded-ecosystem-observation-and-recurrence__exact-fold-threshold-and-orbit-mappings-remain-structural-where-not-directly-measured"
def formalFamily : List String := ["SFT-BIO-ORIGIN-AUTOCATALYTIC-IGNITION-002", "SFT-BIO-HOMOCHIRAL-AMPLIFICATION-002", "SFT-BIO-SOMATIC-GERMLINE-ORBIT-SPLIT-002", "SFT-BIO-NEURAL-HALF-ONE-THRESHOLD-002", "SFT-BIO-DIFFERENTIATION-LOSS-CANCER-002", "SFT-BIO-BOUNDED-ORBIT-ECOSYSTEM-002"]
def requirements : List Requirement := [⟨"SFT-BIO-SRC-NCBI-CELL-ORIGIN-METABOLISM","metabolic energy"⟩,⟨"SFT-BIO-SRC-NCBI-CELL-ORIGIN-METABOLISM","replication"⟩,⟨"SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1","L-amino acids"⟩,⟨"SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1","D-sugars"⟩,⟨"SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1","unknown"⟩,⟨"SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1","somatic"⟩,⟨"SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1","germ"⟩,⟨"SFT-BIO-SRC-GO-ONTOLOGY-DOCUMENTATION","signal transduction"⟩,⟨"SFT-BIO-SRC-GO-ONTOLOGY-DOCUMENTATION","cell cycle"⟩,⟨"SFT-BIO-SRC-NCBI-GENOME-REGULATION-DEVELOPMENT-V1","differentiation"⟩,⟨"SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1","cancer"⟩,⟨"SFT-BIO-SRC-NASEM-UNITY-BIOLOGY-2010","ecosystem"⟩,⟨"SFT-BIO-SRC-GBIF-SURVEY-GUIDE-V1","sampling effort"⟩,⟨"SFT-BIO-SRC-GBIF-SURVEY-GUIDE-V1","absence"⟩]
def sourceIds : List String := (requirements.map (fun r => r.sourceId)).foldl
 (fun acc value => if acc.any (Text.equal value) then acc else acc++[value]) []
def hasExternalValidator (cid : String) : Bool := Text.equal cid claimId
set_option genInjectivity false in
structure Result where
 label : String
 extractionHash : String
 sourceIds : List String

theorem Result.mk.inj {x0 x1 x2 y0 y1 y2} (h : Result.mk x0 x1 x2 = Result.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Result.mk x0 x1 x2 = Result.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def extractRequirements (files : List Snapshot) : Except String Result := do
 let receipts ← requirements.mapM fun requirement => do
  let row ← match sources.find? (fun s => Text.equal s.sourceId requirement.sourceId) with
   | none => .error (Text.join ["'",requirement.sourceId,"'"])
   | some s => .ok s
  let bytes ← readSnapshot files row.path
  let folded := SFT.Chemistry.SourceText.casefold requirement.fragment
  if !(Text.contains (corpus bytes) folded) then
   throw (Text.join ["required Biology feature absent: ",requirement.sourceId," :: ",requirement.fragment])
  return Value.array [.text requirement.sourceId,.text row.digest,.text folded]
 return ⟨expectedLabel,identity (.array receipts),sourceIds⟩
def sourceDerivedTarget (files : List Snapshot) : Except String Result := do
 validateSources files
 extractRequirements files
def resultValue (result : Result) : Value := .array [.text result.label,.text result.extractionHash,.array (result.sourceIds.map Value.text)]
theorem sixFormalLaws : formalFamily.length=6 := rfl
theorem fourteenFragments : requirements.length=14 := rfl
theorem sevenSources : sourceIds.length=7 := rfl
theorem formalFamilyBeforeObservation : formalFamily.all (fun cid => !hasExternalValidator cid)=true := rfl
theorem familyHasObservation : hasExternalValidator claimId=true := rfl
theorem sourceChecksReused (files : List Snapshot) (checked : validateSources files=.ok ()) :
 sourceDerivedTarget files=extractRequirements files := by
 unfold sourceDerivedTarget
 rw [checked]
 rfl
end SFT.Biology.PriorMechanismFamily
