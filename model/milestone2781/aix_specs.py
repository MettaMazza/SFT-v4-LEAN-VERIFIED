"""Lower the registered attention and learning specifications from their pinned AST."""
from pathlib import Path
import ast
import json

source=Path('milestone1500/pinned/sft/computation/aix_001_002_laws_v1.py')
tree=ast.parse(source.read_bytes())
values={n.targets[0].id:n.value for n in tree.body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
q=lambda x:json.dumps(x,ensure_ascii=False)
fields={'claim_id':'claimId','generation_rule':'generationRule','grammar_boundary':'grammarBoundary',
        'exact_result':'exactResult','induction_base':'inductionBase','induction_step':'inductionStep',
        'boundary_exclusions':'boundaryExclusions','correspondence_terms':'correspondenceTerms'}
for label,ops in [('ATTENTION','CausalAttentionParts'),('LEARNING','ExactTeacherPartition')]:
    name='AIX'+label.title()
    spec={item.arg:item.value for item in values[label+'_SPEC'].keywords}
    lines=[f'import SFT.MathematicsTranslation.{ops}', 'import SFT.MathematicsTranslation.FormalKernel',
           f'namespace SFT.MathematicsTranslation.{name}']
    for k in ['group','slug']:
        lines.append(f'def {k} := '+q(ast.literal_eval(spec[k])))
    lines.append('def dimensions : List Dimension := [')
    dims=values[spec['dimensions'].id]
    lines.append(',\n'.join('  binaryDimension '+' '.join(q(ast.literal_eval(a)) for a in x.args) for x in dims.elts)+']')
    comp=spec['witnesses'].args[0]
    witness=comp.elt
    fmt,text,passed=witness.args
    assert passed.id=='passed' and len(fmt.values)==2 and fmt.values[1].value.id=='index'
    lines.append('def specFromChecks (checks : List Bool) : LawSpec := {')
    for k,v in spec.items():
        if k in ['group','slug']:continue
        if k=='dimensions':expression='dimensions'
        elif k=='witnesses':
            expression='checks.zipIdx.map (fun (b,i) => ⟨'+q(fmt.values[0].value)+' ++ toString (i+1),'+q(ast.literal_eval(text))+',b⟩)'
        else:expression=q(ast.literal_eval(v))
        lines.append('    '+fields.get(k,k)+' := '+expression)
    lines.extend(['  }','def specification : Except String LawSpec := do'])
    if label=='ATTENTION':
        lines.append('  let some checks := CausalAttentionParts.witnesses | throw "attention witness evaluation failed"')
    else:
        lines.append('  let checks ← ExactTeacherPartition.witnesses')
    lines.extend(['  return specFromChecks checks',f'end SFT.MathematicsTranslation.{name}'])
    p=Path('SFT/MathematicsTranslation')/(name+'.lean')
    rendered='\n'.join(lines)+'\n'
    if not p.exists() or p.read_text()!=rendered:
        assert not Path('milestone1500/checks',name+'.json').exists()
        p.write_text(rendered)
