"""Construct a K6 monochromatic triangle for the exact edge numbering used in V3."""
from itertools import combinations
from pathlib import Path
edges=list(combinations(range(6),2))
triangles=list(combinations(range(6),3))
def edge(a,b):return edges.index((a,b))
def test(i):return f'mask.testBit {i}'
out=['import SFT.MathematicsTranslation.ReconstructionChecks2766','namespace SFT.MathematicsTranslation.RamseyColourings','open ReconstructionChecks','set_option maxRecDepth 12000','set_option maxHeartbeats 8000000', '''def covered (mask : Nat) :=
  (choose 3 (List.range 6)).any fun triangle =>
    let colors := (choose 2 triangle).mapM fun edge =>
      (((choose 2 (List.range 6)).zipIdx).lookup edge.mergeSort).map mask.testBit
    colors.any fun cs => cs.eraseDups.length == 1''']
for a,b,c in triangles:
    x,y,z=[test(edge(*e)) for e in combinations([a,b,c],2)]
    simplify = []
    for u,v in combinations([a,b,c],2):
        simplify.append(f'show List.lookup ([{u},{v}] : List Nat).mergeSort ((choose 2 (List.range 6)).zipIdx) = some {edge(u,v)} by cbv')
    reduce = f'show choose 2 ([{a},{b},{c}] : List Nat) = [[{a},{b}],[{a},{c}],[{b},{c}]] by decide +kernel'
    out.append(f'''private theorem tri{a}{b}{c} (mask : Nat) (h : {x} = {y}) (j : {y} = {z}) : covered mask = true := by
  apply List.any_eq_true.mpr
  refine ⟨[{a},{b},{c}], by decide, ?_⟩
  simp only [{reduce}, List.mapM_cons, List.mapM_nil, {", ".join(simplify)}, Option.map_some, Option.bind_some, pure, bind]
  rw [h,j]
  cases {z} <;> rfl''')
for a,b,c in combinations(range(1,6),3):
    u,v,w=[edge(0,i) for i in (a,b,c)]
    x,y,z=[edge(*e) for e in combinations((a,b,c),2)]
    out.append(f'''private theorem fork{a}{b}{c} (mask : Nat) (h : {test(u)} = {test(v)}) (j : {test(v)} = {test(w)}) : covered mask = true := by
  by_cases ab : {test(v)} = {test(x)}
  · exact tri0{a}{b} mask h ab
  by_cases ac : {test(w)} = {test(y)}
  · exact tri0{a}{c} mask (h.trans j) ac
  by_cases bc : {test(w)} = {test(z)}
  · exact tri0{b}{c} mask j bc
  apply tri{a}{b}{c} mask <;> revert ab ac bc <;> rw [j] <;>
    cases {test(w)} <;> cases {test(x)} <;> cases {test(y)} <;> cases {test(z)} <;> decide''')
out.append('theorem everyMask (mask : Nat) : covered mask = true := by')
out.append('  '+' <;> '.join(f'cases h{i} : {test(i)}' for i in range(5)) )
from itertools import product
for vals in product([False,True],repeat=5):
    group=next([i+1 for i,v in enumerate(vals) if v==color] for color in [False,True] if vals.count(color)>=3)
    a,b,c=group[:3]
    out.append(f'  · exact fork{a}{b}{c} mask (h{a-1}.trans h{b-1}.symm) (h{b-1}.trans h{c-1}.symm)')
out.append('theorem allMasks : ramseySix = true := List.all_eq_true.mpr fun mask _ => everyMask mask')
out.append('end SFT.MathematicsTranslation.RamseyColourings')
Path('SFT/MathematicsTranslation/RamseyColourings.lean').write_text('\n'.join(out)+'\n')
