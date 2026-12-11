"""Build navigation from the frozen manuscript and existing receipts without executing proofs."""
import os,re
from pathlib import Path
from urllib.parse import quote

def headings(body):
    lines=body.splitlines()
    found={}
    for i,line in enumerate(lines[:-2]):
        match=re.fullmatch(r'(\d+)\. (.+)',line)
        if match and not lines[i+1].strip() and lines[i+2].startswith('SFT-'):
            key=(int(match[1]),lines[i+2].strip())
            if key in found:raise ValueError(('duplicate manuscript heading',key))
            found[key]=(i+1,match[2])
    return found

def navigation(entries,body,paths):
    positions=headings(body)
    def link(label,path):
        if path not in paths:raise ValueError(('missing archive target',path))
        url=quote(os.path.relpath(path,'milestone1750/review'),safe='/')
        return '['+label+']('+url+')'
    lines=['# Translation evidence by dependency position','',
        'Line numbers refer to the '+link('frozen manuscript',('milestone1750/SFT-1750-corrected-manuscript.txt' if 'milestone1750/SFT-1750-corrected-manuscript.txt' in paths else 'milestone1750/SFT-1750-cumulative-manuscript.txt'))+'. Each receipt lists the individual compilation records. The lineage files distinguish direct source obligations from inherited dependencies. An inherited link alone does not establish mathematical equivalence.','',
        'For the V1 and V2 mappings, follow the position in '+link('earlier evidence','milestone1750/review/earlier-evidence.json')+'. For retained decisions and successors, see '+link('historical outcomes','milestone1750/review/historical-outcomes.json')+' and '+link('family history','milestone1750/review/family-history.json')+'.','',
        '| Position | Section and line | Claim | Pinned V3 | V4 Lean | Earlier sources |',
        '|---:|---|---|---|---|---|']
    previous=0
    for e in entries:
        n=e['position']
        section=n+261
        line,title=positions[section,e['claim']]
        if line<=previous:raise ValueError(('manuscript order',n))
        previous=line
        source=' · '.join(link(k,'milestone1500/pinned/'+e[k]) for k in ('source','validator','certificate'))
        lean=link('execution',e['module'].replace('.','/')+'.lean')+' · '+link('receipts',f'milestone1750/{n}.json')
        lineage=link('lineage',f'milestone1750/review/{n}-lineage.json')
        claim=e['claim']
        lines.append(f'| {n} | §{section}, line {line} | {claim} | {source} | {lean} | {lineage} |')
    lines.extend(['', '## Extremal finite-set systems', '',
        'The two archived searches return a size. The supplemental Lean results at position 1,725 identify the retained families and their mask encoding.', '',
        '| Result | Lean source | Compilation receipt |', '|---|---|---|'])
    for label,module in [
        ('Membership in the witness list', 'CombExtremalWitnessRetention'),
        ('Agreement of the two family encodings', 'CombExtremalCorrespondence'),
        ('Agreement of the two search updates', 'CombExtremalFoldAgreement'),
        ('The unique family of six incomparable subsets', 'CombExtremalFamilies'),
        ('Identity of the attaining mask', 'CombExtremalMaskIdentity')]:
        source=link('source',f'SFT/MathematicsTranslation/{module}.lean')
        evidence=link('receipt',f'milestone1500/checks/{module}.json')
        lines.append(f'| {label} | {source} | {evidence} |')
    lines.extend(['', 'The '+link('first compilation log','milestone1750/antichain-first-attempt.log')+
        ' records deterministic timeouts in the original reduction attempt.'])
    lines.append('The '+link('source used for that attempt','milestone1750/review/1725-first-attempt.lean')+' matches its recorded pre-recovery digest.')
    lines.append('The '+link('subsequent diagnostics','milestone1750/antichain-scalar-attempt.log')+' identify timeouts while converting the proven scalar equalities to Boolean observations in the '+link('archived execution source','milestone1750/review/1725-scalar-attempt.lean')+'.')
    lines.append('The '+link('maximum proof','SFT/MathematicsTranslation/CombAntichainMaximum.lean')+' and its '+link('compilation receipt','milestone1500/checks/CombAntichainMaximum.json')+' give the primary bound and the independent scalar equality.')
    recovery='milestone1750/antichain-before-joined-rewrite.log'
    if recovery in paths:
        lines.append('The subsequent '+link('kernel diagnostic',recovery)+' and '+link('corresponding input','milestone1750/review/1725-before-joined-rewrite.lean')+' identify the proof term that still timed out after the scalar comparison rewrite.')
    lines.extend(['', '## Further finite derivations', '',
                  '| Position | Derivation | Lean source | Compilation receipt |',
                  '|---|---|---|---|'])
    for position, description, module in [
        ('1,726', 'Finite-support averaging and the binary-word witness', 'CombAverageSupport'),
        ('1,727', 'Point and pair multiplicities under block insertion', 'CombFanoIncidence'),
        ('1,728', 'The unique distance-three partner', 'CombComplementCodes'),
        ('1,729', 'Monochromatic triangle in both colour representations', 'CombRamseyFaces'),
        ('1,729', 'Five-vertex counterexample and the six-vertex boundary', 'CombRamseyPredecessor'),
        ('1,729', 'Both Boolean observations and source specification', 'CombRamseyObservation'),
        ('1,730', 'Partition multiplicities and relabelling', 'CombPartitionTransport'),
        ('1,733, 1,737, 1,742', 'Directed cut traffic, optimal witnesses and all failure masks', 'GraphWitnessSupport'),
        ('1,732, 1,734, 1,735', 'Least cycle, spanning triples and face incidence', 'GraphFiniteIncidences')]:
        source=link('source',f'SFT/MathematicsTranslation/{module}.lean')
        evidence=link('receipt',f'milestone1500/checks/{module}.json')
        lines.append(f'| {position} | {description} | {source} | {evidence} |')
    return '\n'.join(lines)+'\n'
