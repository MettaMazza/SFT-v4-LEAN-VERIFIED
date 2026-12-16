import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.InformationHandoff004
import SFT.MathematicsTranslation.Binding2234
import SFT.MathematicsTranslation.InformationHandoffExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.InformationHandoff004Execution
open InformationHandoff.Entry004

def binding := binding2234
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InformationHandoffIndependent.witness 4 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

def joinedCheck : Bool :=
  FiniteProductCensus.join (InformationKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.info spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("subject","complete-owned-information-law"), ("ownership","exactly-one-derivation-owner"), ("relation","reversible-comparison-boundary-vocabulary"), ("dependency","directed-consumer-dependency"), ("records","complete-paired-record-custody"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","dated-complete-versioned-extension")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, InformationHandoff.dimensions]
    refine Admitted.step (c := ⟨"complete-owned-information-law",true,"The exported Information Science law is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exactly-one-derivation-owner",true,"Every law has one declared branch owner."⟩) rfl ?_
    refine Admitted.step (c := ⟨"reversible-comparison-boundary-vocabulary",true,"The complete directed handoff relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"directed-consumer-dependency",true,"The consumer names the source dependency."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-paired-record-custody",true,"Source, consumer, evidence and dispositions remain explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-versioned-extension",true,"New lawful claims append without rewriting history."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.InformationHandoff004Execution
