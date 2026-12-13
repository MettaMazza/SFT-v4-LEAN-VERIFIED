import SFT.Chemistry.NMRSourceSurface
namespace SFT.Chemistry.NMRChemicalShiftAnalysis
open SFT.Host NuclideCarrierAnalysis
open NMRExactTranslations NMRSourceSurface
abbrev V := Canonical.Value
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
-- Source constants are emitted from the pinned original batch module below.
def authorities : List (String × String) := [("audits/CHEMISTRY_ANAL_001_022_FAMILY_BOUNDARY_2026-07-28.json","sha256:605cddeba92d16b319a24297668554cc206e625f5289cded52577ca887248260"),("audits/CHEMISTRY_ANAL_006_008_NMR_FAMILY_BOUNDARY_2026-07-28.json","sha256:2b8579803361ffe5b267a0e0d65cb3338c3d51b7ede1de20a99275328a49938e"),("experiments/external_sources/chemistry/anal_006_008_nmr_family_source_identity_registry_v1.json","sha256:950840a96de33154c23fa847add17399b65699352c97df693423f0033c2d7fa7"),("sft/chemistry/nmr_chemical_shift_law_v1.py","sha256:f00b7dc7c53519e7e4d6f062f4f23ab10ee410298692d1281587b360845fa17e"),("sft/chemistry/nmr_spin_coupling_law_v1.py","sha256:0d12a0a06c4174a145cc391e073a3be45f2671c7c18541c9f271b3685cdc9853"),("sft/chemistry/nmr_relaxation_exchange_law_v1.py","sha256:750b46fae6f5d13731510198ee2a02a70e7b1e2b16210bf3a241635205948dc2"),("experiments/external_sources/chemistry/anal_006_target_identities_v1.json","sha256:1f8af2daba858aa98d6ca18d94721550c61cc0885efb9bbce8f15d4a620c9ff9"),("experiments/external_sources/chemistry/anal_007_target_identities_v1.json","sha256:8eed065abaca7e37aa4816ff6e8a63fe0c2a86af83d5cb519765b0bdc81b7fba"),("experiments/external_sources/chemistry/anal_008_target_identities_v1.json","sha256:06822fa5fcb28bfe75289ec3e7343221fe21147eab781df0fb986714a1ae68be"),("experiments/sealed_predictions/chemistry_anal_006_pre_source_v1.json","sha256:bb7ae8fad44af4891c5fe714bef66acfe35c0c39319def26bc3d0ee477724aa7"),("experiments/sealed_predictions/chemistry_anal_007_pre_source_v1.json","sha256:57418fb9574d9d94649d7cce83c0b8540d61e35d40c37dd7b296d630717d4460"),("experiments/sealed_predictions/chemistry_anal_008_pre_source_v1.json","sha256:c0dc7b9c31d6f03961f2465804cdf0c3e3a409b41f962d10636ce655579e6ca4"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/source-inventory-v1.json","sha256:2120fe7316f1a09594cdbc68c58d3bb102e92511ed7818049ce384c6890eefc6"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/iupac-nmr-nomenclature-2001.html","sha256:862a0dab10d6146825f15a76b415685707e37883f8e25f750cdbf236eff3b4d9"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/iupac-nmr-nomenclature-2001.pdf","sha256:772abc498ad57710f93767c244a92711cd51e21fab59ba6827b1f7a6b87b0a2c"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmrb-68-summary.html","sha256:572e016ec0324915efee409c7ef1ba7ebf465987192fc0318afa8a0453cc841e"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmr68_3.str","sha256:40e4271ad186ac101cfdb9920a80ba59c1004656ca20e89fe4d359a9b24893f2"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmrb-16582-summary.html","sha256:f7b8cec5b11041dee84015757b352164ad1986d2b30732531c536836e504ea2c"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmr16582_3.str","sha256:96ff2c9aa43fb16cdd58b01305516c620ff9b6307aafe9f8995da1eaea6a9138"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmrb-52365-summary.html","sha256:ca70d61797ee432b9d7345e5a78cc56ad48a1d876de3d1d25ac0e5234a75e17d"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmr52365_3.str","sha256:6ac4bb1a545b0cf6e488591c0409500dbb99ad55c676b25e824eefef6032e28d"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmrb-27257-summary.html","sha256:4ccbde267dbef2832bd614e054bb1fcc80e09c3b14b9e33e1a81e32f4cb53184"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/bmr27257_3.str","sha256:08c3400a988ffe0eac00455f947f716a7b349ea0653b4fb5d5872ea17ee21306"),("experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/complete-postseal-analysis-v1.json","sha256:a95a8b59121d797be9d6603d39da196c08bfad173965090b879f6a0644c1280d"),("tools/capture_chemistry_anal_006_008_sources_v1.py","sha256:2cd42a682e0f107c562dd107380e67a4edbf8ee471549b6c6738169e5dee6b95"),("tools/build_chemistry_anal_006_008_external_v1.py","sha256:8b71d326afdcbd6d304dc725e5cbf058e24a6cb7340ca86c586eb1e213d2fcd3")]
def claimId : String := "SFT-CHEM-NMR-CHEMICAL-SHIFT-006"
def snapshotPrefix : String := "experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/"
def targetIds : List String := ["SFT-CHEM-ANAL-006-IDENTITY", "SFT-CHEM-ANAL-006-REFERENCE", "SFT-CHEM-ANAL-006-NUCLEUS-SITE", "SFT-CHEM-ANAL-006-SOLVENT-CONDITION", "SFT-CHEM-ANAL-006-COMPLETE-SHIFT-VECTOR", "SFT-CHEM-ANAL-006-UNCERTAINTY-AMBIGUITY", "SFT-CHEM-ANAL-006-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-006-COMPLETE-SOURCE"]


def fieldPath (v : V) (keys : List String) : Except String V := keys.foldlM field v
def first (v : V) : Except String V := do
 let xs ← array v
 match xs with
 | [] => throw "list index out of range"
 | x::_ => pure x

def fraction (v : DecimalToken) : Nat × Nat := match v.exponent with
 | .ofNat n => (v.coefficient*10^n,1)
 | .negSucc n => (v.coefficient,10^(n+1))

def decimalLE (a b : DecimalToken) : Bool :=
 let x := fraction a
 let y := fraction b
 let an := a.negative && a.coefficient != 0
 let bn := b.negative && b.coefficient != 0
 if an && !bn then true else if !an && bn then false
 else if an then y.1*x.2 ≤ x.1*y.2 else x.1*y.2 ≤ y.1*x.2

def sourcePrefix (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted) :
 Except String (String × Nat × Nat × Nat × Nat) := do
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (digest bytes) expected then throw (Text.append "ANAL-006--008 authority changed: " path)
  pure ()
 let fs ← fields analysis
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 let vector : V := .object (fs.filter (fun (k,_)=> !Text.equal k "complete_result_vector_sha256"))
 if !Text.equal (canonicalDigest vector) recorded then throw "ANAL-006--008 complete result vector changed"
 let (sources,pages,htmls,bytes) ← sourceSurface inventory analysis files extracted
 if sources != 10 || pages != 24 || htmls != 5 then throw "ANAL-006--008 registered source extent changed"
 let descriptions := [("bmr68_3.str","_Atom_chem_shift.","anal_006","complete_shift_vector","_Atom_chem_shift.Val","higher-frequency","lower-frequency",false),
  ("bmr16582_3.str","_Coupling_constant.","anal_007","complete_coupling_vector","_Coupling_constant.Val","preserving-hand","alternating-hand",false),
  ("bmr52365_3.str","_T1.","anal_008","complete_t1_vector","_T1.Val","positive-time","inadmissible-external-negative",false),
  ("bmr52365_3.str","_T1rho.","anal_008","complete_t1rho_vector","_T1rho.T1rho_val","positive-time-or-rate","inadmissible-external-negative",false),
  ("bmr27257_3.str","_H_exch_rate.","anal_008","complete_hydrogen_exchange_vector","_H_exch_rate.Val","positive-rate","inadmissible-external-negative",true)]
 let vectors ← descriptions.mapM fun (name,tagPrefix,sectionKey,key,mainTag,positive,negative,rateZero)=>do
  let rawBytes ← SFT.Materials.MaterialSource.readSnapshot files (Text.append snapshotPrefix name)
  let raw := String.ofList (Text.decode rawBytes.size rawBytes.data.toList)
  let independent ← NMRSourceLoops.independentlyReadLoop name tagPrefix raw
  let stored ← fieldPath analysis [sectionKey,key] >>= array
  let reduced ← stored.mapM fun row=>do
   return (.object [("saveframe",← field row "saveframe"),("raw",← field row "raw")] : V)
  if !equal (.array reduced) (.array independent) then throw "implementation-distinct NMR value-vector reconstruction disagreed"
  pure (stored,mainTag,positive,negative,rateZero)
 let _ ← vectors.mapM fun (rows,mainTag,positive,negative,rateZero)=>
  assertExactTranslations rows mainTag positive negative rateZero
 let iupac ← match extracted.find? (fun row=>Text.equal row.path (Text.append snapshotPrefix "iupac-nmr-nomenclature-2001.pdf")) with
  | none => .error "IUPAC NMR extraction absent"
  | some row => .ok row
 let identityText := SourceText.casefold (Text.intercalate "\n" iupac.pages)
 if !(["chemical shift","reference compound","nucleus","frequency","ppm"].all (Text.contains identityText)) then
  throw "IUPAC NMR identity surface changed"
 pure (recorded,sources,pages,htmls,bytes)

def resolvedAnalysis (analysis : V) (recorded : String) (sources pages htmls sourceBytes : Nat)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let row ← field analysis "anal_006"
 let values ← field row "complete_shift_vector" >>= array
 let reference ← field row "complete_reference_vector" >>= first >>= fun x=>field x "rows" >>= array
 let conditions ← field row "sample_conditions" >>= first >>= fun x=>field x "rows" >>= array
 let raw ← values.mapM (fun x=>field x "raw")
 let identities ← raw.mapM (fun x=>field x "_Atom_chem_shift.Entry_ID" >>= text)
 let referenceCheck ← if reference.length != 1 then pure false else do
  let r := reference.headD .null
  let name ← field r "_Chem_shift_ref.Mol_common_name" >>= text
  let units ← field r "_Chem_shift_ref.Chem_shift_units" >>= text
  let value ← field r "_Chem_shift_ref.Chem_shift_val" >>= text
  pure (Text.equal name "DSS" && Text.equal units "ppm" && Text.equal value "0")
 let nuclei ← field row "nucleus_counts"
 let sites ← raw.mapM fun x=>do
  return (.array [← field x "_Atom_chem_shift.Comp_index_ID",← field x "_Atom_chem_shift.Atom_ID"] : V)
 let unique := sites.foldl (fun acc x=>if acc.any (equal x) then acc else x::acc) []
 let conditionRows ← conditions.mapM fun x=>do
  return (.array [← field x "_Sample_condition_variable.Type",← field x "_Sample_condition_variable.Val",← field x "_Sample_condition_variable.Val_units"] : V)
 let solvent ← field row "sample_metadata" >>= first >>= fun x=>fieldPath x ["fields","_Sample.Solvent_system"] >>= text
 let decimals ← raw.mapM fun x=>do parseDecimal (← field x "_Atom_chem_shift.Val" >>= text)
 let lower : DecimalToken := ⟨false,11,-2⟩
 let upper : DecimalToken := ⟨false,982,-2⟩
 let span := decimals.all (fun d=>decimalLE lower d && decimalLE d upper) &&
  decimals.any (fun d=>decimalLE d lower) && decimals.any (fun d=>decimalLE upper d)
 let missingErrors ← fieldPath row ["missing_field_counts","_Atom_chem_shift.Val_err"] >>= nat
 let missingAmbiguity ← fieldPath row ["missing_field_counts","_Atom_chem_shift.Ambiguity_code"] >>= nat
 let missingValues ← fieldPath row ["missing_field_counts","_Atom_chem_shift.Val"] >>= nat
 let missingDetails ← fieldPath row ["missing_field_counts","_Atom_chem_shift.Details"] >>= nat
 let retained ← field row "all_values_errors_ambiguities_absences_and_sites_retained" >>= bool
 let noFiltering ← field analysis "no_target_selection_or_row_filtering" >>= bool
 let decisions := [values.length==556 && identities.all (Text.equal "68"),referenceCheck,
  equal nuclei (.object [("H",.integer 556)]) && unique.length==556,
  equal (.array conditionRows) (.array [.array [.text "pH",.text "4.7",.text "na"],.array [.text "temperature",.text "323",.text "K"]]) && Text.equal solvent ".",
  values.length==556 && span,missingErrors==556 && missingAmbiguity==0,missingValues==0 && missingDetails==556 && retained,sources==10 && noFiltering]
 let checks := targetIds.zip decisions
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then
  let failed := (checks.filter (fun x=> !x.2)).map (fun x=>Text.intercalate "" ["'",x.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered NMR comparison changed: ",tuple])
 let summary : V := .object [("measured_shift_rows",.integer 556),("observed_nucleus",.text "1H"),
  ("observed_shift_span_ppm",.array [.text "0.11",.text "9.82"]),
  ("reference",.text "DSS at externally inscribed reference 0 ppm; native representation is structural coincidence/EmptyOne"),
  ("conditions",.array [.text "pH 4.7",.text "323 K"]),("unreported_value_errors",.integer 556),
  ("complete_family_source_count",.integer (.ofNat sources)),("complete_family_pdf_pages",.integer (.ofNat pages)),
  ("complete_family_html_documents",.integer (.ofNat htmls)),("complete_family_source_bytes",.integer (.ofNat sourceBytes)),
  ("complete_family_measured_row_count",.integer 1633),("complete_result_vector_sha256",.text recorded),
  ("implementation_distinct_raw_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_error_ambiguity_bound_condition_unit_signed_and_external_zero_inscriptions_retained",.boolean true)]
 pure (summary,checks)

def exactAnalysis (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,sources,pages,htmls,bytes) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis recorded sources pages htmls bytes omitLast
end SFT.Chemistry.NMRChemicalShiftAnalysis
