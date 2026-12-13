"""Translate the inputs to each archived source-validity check literally."""
from pathlib import Path
import json

q=lambda x:json.dumps(x,ensure_ascii=False)
operations={
    "exact_list":("exactList","expected","actual"),
    "positive_integer":("positiveInteger","value"),
    "zero_nonzero_contradiction":("zeroNonzero","required","observed"),
    "token_coverage":("tokenCoverage","required","observed"),
    "distinct_identity":("distinctIdentity","left","right"),
    "all_false":("allFalse","values"),
}
for i in range(2769,2781):
    src=json.loads(Path(f"milestone2781/review/{i}-source.json").read_bytes())
    spec=json.loads((Path("milestone1500/pinned/claims")/src["id"]/"derivation_spec_v2.json").read_bytes())
    name=f"ValidityChecks{i}"
    expr=[]
    for c in spec["checks"]:
        op,*fields=operations[c["kind"]]
        expr.append("  ("+q(c["check_id"])+", "+op+" "+" ".join(q(c[k]) for k in fields)+")")
    text=("import SFT.MathematicsTranslation.ValidityChecks\n"
          f"namespace SFT.MathematicsTranslation.{name}\nopen ValidityChecks\n"
          "def checks : List (String × Bool) := [\n"+",\n".join(expr)+"]\n"
          f"end SFT.MathematicsTranslation.{name}\n")
    p=Path("SFT/MathematicsTranslation")/(name+".lean")
    if not p.exists() or p.read_text()!=text:
        assert not Path("milestone1500/checks",name+".json").exists()
        p.write_text(text)
