from pathlib import Path
import argparse,json,re,collections,datetime
p=argparse.ArgumentParser();p.add_argument('--code-commit',required=True);a=p.parse_args();assert re.fullmatch('[0-9a-f]{40}',a.code_commit)
r=Path('work/turn1064_recovery');pub=r/'publication';cov=json.loads((r/'COVERAGE.json').read_text());stats=cov['summary'];assert stats['fully_reconstructed_claims']==1250 and sum(x['lean_status']=='complete'for x in cov['claims'])==1250
old=json.loads(Path('work/review1250_baseline1000_coverage.json').read_text());oldids={x['claim_id']for x in old['claims']if x['lean_status']=='complete'};delta=collections.Counter(x['branch']for x in cov['claims']if x['lean_status']=='complete'and x['claim_id']not in oldids);assert sum(delta.values())==250
from normalize_review1250_text import normalize
text=normalize((r/'ZENODO_PAPER_DRAFT.txt').read_text());text=text.replace('Working cumulative manuscript toward the 1,250-entry review milestone. Published edition 0.5 remains the immutable 1,000-entry release.','Unpublished 1,250-entry author-review edition 0.6. Published edition 0.5 remains the immutable 1,000-entry release.')
focus='''Edition focus: chemistry, Earth, cosmic records and collective systems

This cumulative 1,250-entry edition adds 250 completed source entries to the published 1,000-entry edition: 55 in chemistry, one in materials, 73 in Earth and environmental science, 72 in astronomy and cosmology, and 49 in social and collective systems. Each preserves the original definitions, source-specific derivation, full grammar, controls and empirical binding, with native Lean proofs and source correspondence.

The exact recurring and partitioned carriers used across these constructions include

\\[
\\frac13\\xrightarrow{F}\\frac23\\xrightarrow{F}\\frac13,
\\qquad \\frac17\\xrightarrow{F}\\frac27\\xrightarrow{F}\\frac47\\xrightarrow{F}\\frac17,
\\qquad \\frac17+\\frac27+\\frac47=1.
\\]

Their branch calculations, ordered histories, directed relations and observation distinctions accompany the individual derivations throughout the new sections. The source's retained-history distinction is explicit:

\\[
\\frac14\\ne\\frac34,\\qquad F(\\tfrac14)=\\tfrac12=F(\\tfrac34).
\\]

The manuscript retains the fine-structure result and Unified Constants assembly as the opening route into the full model. Its existing consciousness derivations remain part of the cumulative exposition below. New mathematical exposition and source/Lean/timeline references accompany the entire newly covered sequence. Native branch sources: SFT/AstronomyCosmology/StructuralModel.lean and SFT/SocialCollectiveSystems/StructuralModel.lean. Original branch sources: sft/astronomy_cosmology/structural_model.py and sft/social_collective_systems/structural_model.py. Entry-level verification and chronological references are given with each construction.

Previous 1,000-entry featured derivation: consciousness, observation and retained identity'''
text=text.replace('Edition focus: consciousness, observation and retained identity',focus,1)
count=int(re.search(r'([0-9,]+) candidate records matched',(r/'README.md').read_text())[1].replace(',',''))
text=re.sub(r'This working manuscript covers [0-9,]+ completed entries of the 2,781-entry V3 census, [0-9,]+ audited theorems and [0-9,]+ audited definitions and theorems, all with zero axiom dependencies\.',f'This review edition covers 1,250 completed entries of the 2,781-entry V3 census, {stats["axiom_free_exported_results"]:,} audited theorems and {stats["axiom_free_audited_definitions_and_theorems"]:,} audited definitions and theorems, all with zero axiom dependencies.',text)
text=re.sub(r'The completed entries cover [0-9,]+ original candidate forms\.',f'The completed entries cover {count:,} original candidate forms.',text)
text=re.sub(r'(Verified Lean checkpoint: https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/tree/)[0-9a-f]{40}',lambda m:m[1]+a.code_commit,text)
for namespace in ['AstronomyCosmology','SocialCollectiveSystems']:
 text=text.replace(f'SFT/{namespace}/StructuralModel.lean, Source.lean,',f'SFT/{namespace}/StructuralModel.lean, SFT/{namespace}/Source.lean,')
(r/'ZENODO_PAPER_DRAFT.txt').write_text(text)
previous=json.loads((pub/'editions/0.5-review/RELEASE_INDEX.json').read_text());published=json.loads((pub/'PUBLICATION_RECEIPT.json').read_text());meta=json.loads((pub/'ZENODO_METADATA.json').read_text());title=text.splitlines()[0];meta.pop('publication_date',None);meta.pop('doi',None);base='https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED'
meta.update(title=title,version='0.6',notes='Unpublished 1,250-entry cumulative author-review edition. Scientific author: Maria Smith. Publication requires explicit approval of this edition.')
meta['description']=f'''<p><strong>Smithian Fold Theory: zero axioms, zero free scientific parameters. From chemistry and Earth to cosmic records and collective systems.</strong></p><p>This cumulative 1,250-entry Lean 4 author-review edition adds 250 source-bound formalised entries: 55 chemistry, one materials, 73 Earth/environment, 72 astronomy/cosmology and 49 social/collective systems. It retains the fine-structure result, Unified Constants construction, consciousness work and all earlier completed sectors.</p><p>The full manuscript presents the mathematical derivations alongside their explanations, original pinned V3 source, native Lean verification and chronological record. Exact candidate grammars, controls and empirical distinctions are preserved one-to-one.</p><p><strong><a href="{base}/blob/main/publication/SFT_REVIEW.pdf">Read the full review PDF</a></strong> · <a href="{base}/blob/main/publication/CONTENTS.txt">Contents</a> · <a href="{base}/blob/main/publication/SECTION_SOURCE_INDEX.json">Source and proof index</a> · <a href="{base}/blob/main/TIMELINE.txt">Chronological record</a></p><p>This review edition is not published on Zenodo. The full SFT_PAPER.pdf is the required default preview after the author's explicit publication approval. The next scientific checkpoint after approval and explicit resumption is 1,500, followed by every further 250 entries and final completion at 2,781.</p>'''
meta['keywords']=['Smithian Fold Theory','SFT','Lean 4','formal verification','zero axioms','zero free parameters','fine-structure constant','unified constants','chemistry','Earth and environmental science','astronomy','social and collective systems']
meta['related_identifiers']=[dict(identifier=base+'/tree/'+a.code_commit,relation='isSupplementedBy',scheme='url'),dict(identifier='10.5281/zenodo.24560920',relation='isNewVersionOf',scheme='doi')]
(pub/'ZENODO_METADATA.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n');(pub/'ZENODO_LANDING_PAGE.html').write_text('<!doctype html><html lang="en"><meta charset="utf-8"><title>'+title+'</title><body>'+meta['description']+'</body></html>\n')
heads=re.findall(r'(?m)^\d+(?:\.\d+)*\. [^\n]+$',text);main=re.findall(r'(?m)^\d+\. [^\n]+$',text);ids=[int(x.split('.')[0])for x in main];assert ids==sorted(set(ids))
index=dict(status='PREPARING_AUTHOR_REVIEW',version='0.6',title=title,author='Maria Smith',source_commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1',verified_code_commit=a.code_commit,completed_entries=1250,total_entries=2781,audited_theorems=stats['axiom_free_exported_results'],audited_declarations=stats['axiom_free_audited_definitions_and_theorems'],candidate_rows=count,manuscript='ZENODO_PAPER_DRAFT.txt',pdf='publication/SFT_PAPER.pdf',review_pdf='publication/SFT_REVIEW.pdf',default_preview='SFT_PAPER.pdf',timeline='TIMELINE.txt',coverage='COVERAGE.json',source_correspondence='reference/CORRESPONDENCE.json',section_source_index='publication/SECTION_SOURCE_INDEX.json',numbered_sections=len(main),numbered_subsections=len(heads)-len(main),publication_approval_required=True,future_versions_require_explicit_approval=True,previous_published_edition=dict(version='0.5',doi='10.5281/zenodo.24560920',url='https://zenodo.org/records/24560920'),new_entries_by_branch=dict(delta),edition_focus='chemistry, Earth, astronomy and collective systems',review_status='Full final PDF and release bundle QA required before author-review handoff',release_policy=dict(next_milestone=1500,entry_milestones=[1250,1500,1750,2000,2250,2500,2750,2781],full_paper_updated_and_checked_before_each_review_pause=True))
(pub/'RELEASE_INDEX.json').write_text(json.dumps(index,indent=2)+'\n');(pub/'ZENODO_REVIEW_PREVIEW_SETTINGS.json').write_text(json.dumps(dict(default_preview='SFT_PAPER.pdf',publication_status='unpublished author review',publish_only_after_explicit_approval=True),indent=2)+'\n')
(pub/'REVIEW_GUIDE.txt').write_text('AUTHOR REVIEW EDITION 0.6 — 1,250 COMPLETED ENTRIES\n\nMaria Smith is the scientific author. This edition is unpublished and requires her approval before Zenodo publication. Start with SFT_REVIEW.pdf. SFT_PAPER.pdf contains the same full manuscript and must be the eventual Zenodo default preview.\n\nThe cumulative paper retains the alpha introduction, Unified Constants and consciousness derivations while adding chemistry, materials, Earth/environment, astronomy/cosmology and social/collective constructions. Contents and the source index link prose, mathematics, original sources, Lean implementations and timeline steps.\n\nReview the paper together with COVERAGE.json, reference/CORRESPONDENCE.json, original-source pin, native Lean sources, verification evidence and TIMELINE.txt. The full source-and-evidence archive has a checked file manifest.\n\nNo Zenodo publication is authorized by this review preparation. Scientific work stops at this milestone; the next checkpoint is 1,500 only after explicit resumption.\n')
readme=(r/'README.md').read_text()
start=readme.index('## 1,000-entry milestone — edition 0.5') if '## 1,000-entry milestone — edition 0.5' in readme else readme.index('## 1,250-entry milestone — review edition 0.6')
end=readme.index('# One model. Every derivation. Machine-checked.',start)
block="""## 1,250-entry milestone — review edition 0.6

**Chemistry, Earth, cosmic records and collective systems. Zero axioms. Zero free scientific parameters.**

This cumulative edition adds 250 completed V3 entries: 55 chemistry, one materials, 73 Earth/environment, 72 astronomy/cosmology and 49 social/collective systems. It retains the fine-structure derivation, Unified Constants, all77consciousness entries and the earlier completed sectors. Prose, intermediate mathematics, original-source references, Lean verification and chronological references accompany the results.

**[Read the full review PDF](publication/SFT_REVIEW.pdf)** · [Manuscript](ZENODO_PAPER_DRAFT.txt) · [Contents](publication/CONTENTS.txt) · [Review guide](publication/REVIEW_GUIDE.txt) · [Release index](publication/RELEASE_INDEX.json)

**Edition0.6is unpublished and requires the author's review and explicit approval before Zenodo publication.** Scientific work stops at this milestone. The next checkpoint is1,500only after explicit resumption, then every further250entries and final completion at2,781.

Previously published: [1,000-entry edition0.5](https://doi.org/10.5281/zenodo.24560920), with its [full PDF](https://zenodo.org/records/24560920/files/SFT_PAPER.pdf), and [750-entry edition0.4](https://doi.org/10.5281/zenodo.24320778).

"""
# Ordinary spacing in reader-facing numerical phrases.
for old,new in [('all77consciousness','all 77 consciousness'),('Edition0.6is','Edition 0.6 is'),('is1,500only','is 1,500 only'),('further250entries','further 250 entries'),('at2,781','at 2,781'),('edition0.5','edition 0.5'),('edition0.4','edition 0.4')]:block=block.replace(old,new)
readme=readme[:start]+block+readme[end:]
readme=readme.replace('Scientific translation has resumed in dependency order toward the 1,250-entry review milestone.','Scientific translation has reached the 1,250-entry review milestone.')
readme=readme.replace('SFT - Consciousness, observation and retained identity.','SFT - Chemistry, Earth, cosmic records and collective systems.')
(r/'README.md').write_text(readme)
banner=r/'docs/assets/sft-banner.svg';svg=banner.read_text().replace('Consciousness. Observation. Retained identity.','Chemistry. Earth. Cosmic records. Collective systems.');banner.write_text(svg)
print('Prepared1250review metadata and landing presentation; no publication')
