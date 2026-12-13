"""Preserve the order, textual conclusions and every reference in the registered proof chains."""
import ast
import json
from pathlib import Path

review = Path("milestone2781/review")
pinned = Path("milestone1500/pinned")
out = Path("SFT/MathematicsTranslation")
quote = lambda value: json.dumps(value,ensure_ascii=False)
for i in range(2757,2781):
    validity = i >= 2769
    suffix = "source" if validity else "manifest-difference"
    row=json.loads((review/f"{i}-{suffix}.json").read_bytes())
    claim=row.get("id",row.get("claim"))
    spec=json.loads((pinned/"claims"/claim/("derivation_spec_v2.json" if validity else "derivation_spec_v1.json")).read_bytes())
    implementation="source_validity_v2.py" if validity else "derivation_v1.py"
    tree=ast.parse((pinned/"sft/openai_2026"/implementation).read_bytes())
    value=next(s.value for s in tree.body if isinstance(s,ast.Assign) and any(getattr(t,"id","")=="ALLOWED_RULES" for t in s.targets))
    rules=sorted(ast.literal_eval(value.args[0]))
    name=f"RegisteredChain{i}"
    lines=["import SFT.MathematicsTranslation.DerivationSteps",
           f"namespace SFT.MathematicsTranslation.{name}","open DerivationSteps",
           "def steps : List Step := ["]
    records=[]
    for s in spec["steps"]:
        fields=[s["step_id"],s["rule"],s["premises"],s["check_ids"],s.get("dependency_claims",[]),s["conclusion"]]
        records.append("  ⟨"+", ".join(map(quote,fields))+"⟩")
    lines.append(",\n".join(records)+"]")
    lines.extend(["def check := validate "+(".sourceValidity" if validity else ".reconstruction")+" "+quote(rules),
                  "  "+quote(spec["dependencies"])+" "+quote([c["check_id"] for c in spec["checks"]])+" steps",
                  f"end SFT.MathematicsTranslation.{name}"])
    path=out/(name+".lean")
    text="\n".join(lines)+"\n"
    if not path.exists() or path.read_text()!=text:
        assert not Path("milestone1500/checks",name+".json").exists()
        path.write_text(text)
