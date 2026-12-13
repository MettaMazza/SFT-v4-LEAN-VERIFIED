"""Emit each archived finite check with its own typed inputs, without evaluating it."""
from pathlib import Path
import json

dest = Path("SFT/MathematicsTranslation")
review = Path("milestone2781/review")
pinned = Path("milestone1500/pinned/claims")
def literal(v):
    if type(v) is int:
        return str(v)
    if type(v) is str:
        return json.dumps(v, ensure_ascii=False)
    raise ValueError(v)

def vector(xs):
    typ = "String" if xs and type(xs[0]) is str else "Int"
    assert all(type(x) is (str if typ == "String" else int) for x in xs)
    return "([" + ", ".join(map(literal,xs)) + "] : List " + typ + ")"

def pair(xs):
    assert len(xs) == 2 and all(type(x) is int for x in xs)
    return "(" + ",".join(map(literal,xs)) + ")"

def expression(c):
    kind = c["kind"]
    if kind == "field_coverage":
        return "fieldCoverage " + vector(c["expected"]) + " " + vector(c["actual"])
    if kind in {"rational_order","rational_equality"}:
        test = "(fun x y => decide (x < y))" if kind == "rational_order" else "(· == ·)"
        return "rationalTest " + pair(c["left"]) + " " + pair(c["right"]) + " " + test
    if kind == "integer_equality":
        return "(" + literal(c["left"]) + " : Int) == " + literal(c["right"])
    if kind in {"successor_trace","strict_chain","all_unique","all_at_least"}:
        fn = {"successor_trace":"successorTrace","strict_chain":"strictChain",
              "all_unique":"uniqueValues","all_at_least":"atLeast"}[kind]
        return fn + " " + vector(c["values"]) + (" " + literal(c["bound"]) if kind=="all_at_least" else "")
    if kind == "finite_product_count":
        return "productCount " + vector(c["axes"]) + " " + literal(c["expected"])
    if kind == "factorial_table":
        assert all(type(n) is int and n > 0 for n in c['values'])
        return "factorialTable [" + ", ".join(map(literal,c["values"])) + "]"
    if kind == "bool_word_roundtrip":
        return "wordRoundtrip " + literal(c["maximum_length"])
    return {"ramsey_k6_two_colour":"ramseySix","implication_tautology":"implication",
            "contradiction_tautology":"contradiction"}[kind]

for i in range(2757,2769):
    info=json.loads((review/f"{i}-manifest-difference.json").read_bytes())
    spec=json.loads((pinned/info["claim"]/"derivation_spec_v1.json").read_bytes())
    name=f"ReconstructionChecks{i}"
    file=dest/(name+".lean")
    body="import SFT.MathematicsTranslation.ReconstructionChecks\n"
    body+=f"namespace SFT.MathematicsTranslation.{name}\nopen ReconstructionChecks\n"
    body+="def checks : List (String × Bool) := [\n  "
    body+=",\n  ".join("("+literal(c["check_id"])+","+expression(c)+")" for c in spec["checks"])
    body+=f"]\nend SFT.MathematicsTranslation.{name}\n"
    if not file.exists() or file.read_text()!=body:
        assert not Path("milestone1500/checks",name+".json").exists()
        file.write_text(body)
