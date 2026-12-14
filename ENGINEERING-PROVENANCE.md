# Engineering provenance

The [xQc glossary](SOURCES.md) tracks what the commands mean. This note tracks the engineering choices, not upstream installation.

## Sources inspected

- **Lauren Tan's pstack**, the exact “[pstack](https://cursor.com/marketplace/cursor/pstack)” Cursor marketplace package, at [cursor/plugins revision `67f6abc`](https://github.com/cursor/plugins/tree/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack). Cursor's **Thermos is separate**.
- **Matt Pocock's skills** from [mattpocock/skills revision `dc4eb4d`](https://github.com/mattpocock/skills/tree/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills). `grill-me` and `grill-with-docs` delegate to the actual interview and domain skills.
- **Cursor's Thermos**, adjacent corroboration for strict scope and maintainability, read at [cursor/plugins revision `dd030dd`](https://github.com/cursor/plugins/tree/dd030dda751effb4c09931ecf0179c138b1ffa58/thermos).

## What we took, and why

| Decision | Primary skill text | Adaptation and omission |
| --- | --- | --- |
| Declare a clear endpoint and separate work from comparisons | pstack [swarm][ps-swarm], [arena][ps-arena], and [shared state][ps-state] | Separate by default; same-task alternatives compare against one predeclared rule and write into different locations. Exact revision and checks belong in each brief. Keep incomplete jobs visible. No forced launch of all workers together, model defaults, vendor/fast mode selection, workspace-rule changes, hidden second wave, or rerun quota. |
| Ask only for decisions the model cannot resolve | Matt [grilling][mp-grill], [grill-with-docs][mp-grilldocs], [domain-modeling][mp-domain]; pstack [poteto-mode][ps-route] | Learn the facts first; ask about a decision only when it changes meaningful scope or a risk cannot be inferred. Order genuine open decisions by prerequisite. Use one implementation standard regardless of reader wording. No automatic extended interview, glossaries, ADR creation, or dispatch for every reversible action. |
| Divide along verifiable seams, not arbitrary layers | Matt [to-tickets][mp-tickets] and [implement-spec][mp-implement]; pstack [figure-it-out][ps-play] | Work on ready, runnable slices with named blocking edges and one integration owner. Check troublesome assumptions before a write fanout. If warranted, adopt a compatibility-first sequence for an authorized structural change. No tracker prerequisite, publishing tickets, opening draft PRs, routine commits/merges, or mandatory cleanups beyond our own isolated outputs. |
| Prototype to learn; prove a real outcome proportionately | Matt [prototype][mp-proto] and [tdd][mp-tdd]; pstack [tdd][ps-tdd] and [prove it works][ps-proof] | Prototype answers one question and stays easy to run and discard; code paths with a cheap known regression can fail intentionally before fixing. Verify observable behavior with independent expected values, then rerun on the integrated result; mocks at external boundaries are limited evidence. No test-first ritual for exploratory drafts, no brittle internal tests, no automatic app/harness generation or broad fixture rewrite. |
| Review two different questions and trace real downstream effects | Matt [code-review][mp-review]; pstack [blast-radius][ps-radius] and [interrogate][ps-interrogate]; Thermos [correctness][th-correct] and [quality][th-quality] | Separate intent from repo standards/design quality. Deep checks focus on changed behavior and plausible affected boundaries, with strong evidence and concrete alternatives. An independent non-author is worthwhile for consequential work. No pomp, numerical file-size gate, adversarial panel by default, offensive testing, automatic patches on a review request, or merge-ready claims without evidence. |
| A compact decision record for substantial runs | pstack [show-me-your-work][ps-trail] | Keep evidence pointers and material decisions or corrections; no scripts copied, fixed log schema, mandatory transcript access, review theater, or automatic publication. A short task receives one final receipt, not a new file. |

[ps-swarm]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/swarm/SKILL.md
[ps-arena]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/arena/SKILL.md
[ps-state]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/principle-separate-before-serializing-shared-state/SKILL.md
[ps-route]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/poteto-mode/SKILL.md
[ps-play]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/figure-it-out/SKILL.md
[ps-tdd]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/tdd/SKILL.md
[ps-proof]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/principle-prove-it-works/SKILL.md
[ps-radius]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/blast-radius/SKILL.md
[ps-interrogate]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/interrogate/SKILL.md
[ps-trail]: https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/skills/show-me-your-work/SKILL.md
[mp-grill]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/productivity/grilling/SKILL.md
[mp-grilldocs]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/grill-with-docs/SKILL.md
[mp-domain]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/domain-modeling/SKILL.md
[mp-tickets]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/to-tickets/SKILL.md
[mp-implement]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/implement-spec/SKILL.md
[mp-proto]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/prototype/SKILL.md
[mp-tdd]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/tdd/SKILL.md
[mp-review]: https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/skills/engineering/code-review/SKILL.md
[th-correct]: https://github.com/cursor/plugins/blob/dd030dda751effb4c09931ecf0179c138b1ffa58/thermos/skills/thermo-nuclear-review/SKILL.md
[th-quality]: https://github.com/cursor/plugins/blob/dd030dda751effb4c09931ecf0179c138b1ffa58/thermos/skills/thermo-nuclear-code-quality-review/SKILL.md

## Licenses and scope

We read [pstack's MIT notice](https://github.com/cursor/plugins/blob/67f6abcbeaa4b549c30f7fd7074424b3f747dcab/pstack/LICENSE) (© 2026 Lauren Tan), [Thermos's MIT notice](https://github.com/cursor/plugins/blob/dd030dda751effb4c09931ecf0179c138b1ffa58/thermos/LICENSE) (© 2026 Cursor), and [Matt Pocock's MIT notice](https://github.com/mattpocock/skills/blob/dc4eb4d7e5e8c7a6720fb10d7823984ad11b49bf/LICENSE) (© 2026 Matt Pocock). This skill paraphrases the ideas; it bundles none of their code, prompts, templates, assets, or installers. No dependency or affiliation. Retain applicable notices if upstream material is added.
