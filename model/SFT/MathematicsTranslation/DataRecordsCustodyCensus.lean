import SFT.MathematicsTranslation.DataRecords012
import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DataRecordsCustodyCheck
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def specFor (seen : Bool) : LawSpec where
  claimId := "SFT-INFO-RECORD-CUSTODY-REPRODUCIBILITY-012"
  title := "Record custody and reproducibility certificate"
  statement := "A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-DATASET-COMPLETENESS-011"]
  generationRule := "Generate the complete eight-axis RECORD-012 product before observation access."
  grammarBoundary := "Every positive finite RECORD-012 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := DataRecords.dimensions "reconstructing-custody-package"
  exactResult := "RECORD-012 uniquely retains reconstructing-custody-package, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts.", "the custody package reproduces the same source, metadata, provenance and integrity identity"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the custody package reproduces the same source, metadata, provenance and integrity identity",seen⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",seen⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns record custody and reproducibility certificate and forbids omission or duplicate ownership."
  derivation := "A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["record custody and reproducibility certificate"]

def checkFor (s : LawSpec) : Bool :=
  match InformationKernel.candidateRecords s, survivorId s with
  | .ok rs, .ok ident => artifactPass rs ident
  | _, _ => false
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem census : checkFor (specFor true) = true := by decide +kernel
end SFT.MathematicsTranslation.DataRecordsCustodyCheck
