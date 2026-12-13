"""Record the two formal AIX entries only after their new Lean proofs compile."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
from compile_new import module

d=Path("milestone2781")
pin=Path("milestone1500/pinned")
def read(p):
    return json.loads(Path(p).read_bytes())
def save(p,obj):
    p=Path(p)
    tmp=p.with_suffix(".aix-new")
    tmp.write_text(json.dumps(obj,indent=2,ensure_ascii=False)+"\n")
    tmp.replace(p)
def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

equations={
2755:r"""For target position t, the source positions are the integers j from 0 through t. The registered one-coordinate witness uses exact oriented parts. Equal magnitudes of opposite orientation join to structural absence. A nonzero part retains its orientation and positive rational magnitude. Let s_j denote the oriented product of the target query and the j-th key and let m be the least score under the registered orientation order. A zero departure is represented by structural absence and receives unit mass.
\[
 d_j=s_j-m,\quad a_j=1+|d_j|,\qquad w_j=a_j/\sum_{k=0}^t a_k,\qquad o_t=\mathop{\mathrm{join}}_{j=0}^t w_jv_j .
\]
Normalization subtracts the mean by oriented joins. If every departure is absent it returns an all-absent vector. Otherwise it rescales each present departure by the vector length divided by the sum of departure magnitudes. For magnitude u the two complement-gate branches have shares (1+u)/(2+u) and 1/(2+u). The source appends a third token to the two-token prefix, retains both heads, normalizes, gates, and joins each update to its source. The independent calculation uses signed rational representations and checks that scores (−1, 1/2) partition as (2/7, 5/7).""",
2756:r"""For a finite, nonnegative binary32 observation let e be its biased exponent and f its 23-bit fraction. A zero record denotes structural absence. For positive subnormal and normal records respectively the exact masses are
\[
 m=f\,2^{-149}\quad(e=0),\qquad m=(2^{23}+f)\,2^{e-150}\quad(1\le e\le254).
\]
The source divides each present mass by their sum and checks that the normalized parts sum to one. Two absent coordinates agree. One present and one absent coordinate contribute the present mass. Unequal present coordinates contribute their absolute difference. The objective records the count of disagreements and their total magnitude, with absence for an empty ledger. The primary comparison minimizes total discrepancy first, then disagreement count, retains all equally best named candidates in input order and updates only under strict improvement.
\[
 T=(1/4,1/2,1/4),\quad S=(1/2,1/4,1/4),\quad S'=(3/8,3/8,1/4).
\]
The current objective is (2,1/2) and the improved objective is (2,1/4). Both improving directions survive the tie, and the unchanged-only candidate set yields a hold. The independent validator uses the native tuple minimum on its nonempty scores, comparing count first. Its fixture has equal counts, so both orderings retain the two tied improving candidates. The persisted student artifact records its parent, candidates and tie ledger."""}

def record(i):
    state=read("CONTINUATION_STATE.json")
    pos=state["translation_cursor"]["next_position"]
    if pos>i:return
    assert pos==i
    src=read(d/"review"/f"{i}-source.json")
    c=read(pin/src["certificate"])
    reg=read(pin/"claims"/src["id"]/"registration.json")
    assert c["empirical_validation_hash"] is None and c["candidate_count"]==256
    modules=["CausalAttentionParts","ExactTeacherPartition","AIXAttention","AIXLearning","AIXIndependent","AIXExecution",f"AIXEntry{i}"]
    refs={}; paths=[]
    for name in modules:
        module("SFT.MathematicsTranslation."+name)
        p=Path("milestone1500/checks")/(name+".json")
        receipt=read(p)
        assert receipt["exit"]==0 and sha(receipt["spec"]["src"])==receipt["spec"]["source"]
        paths.append(receipt["spec"]["src"])
        refs[str(p)]=sha(p)
    sec=i+261
    nxt=read("historical-fidelity/assembly/dependency-order.json")["plan"][i+1-1487]["id"]
    paper=Path("ZENODO_PAPER_DRAFT.txt")
    title=f"{sec}. {reg['title']}"
    content="\n\n".join([title,src["id"],reg["statement"],equations[i],
        f"{sec}.1. Candidate grammar and controls",reg["candidate_grammar"]["generator"],reg["candidate_grammar"]["boundary"],
        c["exact_result"],"The eight binary dimensions give 256 candidates. The registered control kinds are false premise, tampered source, tampered artifact and boundary.",
        f"{sec}.2. Independent reconstruction", "The V3 certificate records formal evidence and the independent validator identity. The new Lean entry checks both operational reconstructions and the product identifiers, cardinality and survivor.",
        "Registered dependencies","\n".join(reg["dependencies"]),"Source correspondence",src["pin"],src["execution"],src["validator"],"\n".join(paths),
        str(d/"review"/f"{i}-lineage.json"),"V3 derivation seal",c["derivation_seal_hash"]])+"\n"
    body=paper.read_text()
    if "\n"+title+"\n" in body:assert content in body
    else:
        with paper.open("a") as f:f.write("\n\n"+content)
    receipt_path=d/f"{i}.json"
    save(receipt_path,dict(position=i,claim=src["id"],compiled=refs,manifest=str(d/"review"/f"{i}-source.json"),section=sec,next=nxt,scope="Compiled formal translation with retained independent validation evidence."))
    cov=read("COVERAGE.json")
    row=next(r for r in cov["claims"] if r["claim_id"]==src["id"])
    row.update(lean_status="compiled",lean_modules=paths,translation_position=i,translation_evidence=str(receipt_path))
    statuses=[r["lean_status"] for r in cov["claims"]]
    cov["summary"].update(compiled_translation_only=statuses.count("compiled"),pending=statuses.count("pending"),translated_entries=i,translation_through_position=i)
    stamp=datetime.now(timezone.utc).isoformat()
    cov["updated_at"]=stamp
    save("COVERAGE.json",cov)
    state["translation_cursor"]=dict(position=i,completed=src["id"],next=nxt,next_position=i+1,next_milestone=2781,receipt=str(receipt_path))
    save("CONTINUATION_STATE.json",state)
    with open("TIMELINE.txt","a") as f:f.write(f"\n{stamp} Compiled {i}, {src['id']}. Manuscript section {sec}. Next {i+1}, {nxt}.\n")
    print("Recorded",i,flush=True)

if __name__=="__main__":
    for position in [2755,2756]:record(position)
