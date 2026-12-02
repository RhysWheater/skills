---
technique: Parsons problems (scrambled-code exercises)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Giving learners scrambled code blocks to order (optionally with distractors) is a lower-load alternative to writing code from scratch that yields comparable learning in less time.

## Evidence (what supports it, conditions)
- Ericson et al. ITiCSE 2022 systematic literature review: tracks origins and documents benefits.
- Hou, Ericson & Wang ITiCSE 2023: Parsons-practice students had better practice performance and efficiency than code-writers with the same posttest scores.
- Hou & Ericson Koli 2023: scaffolding helped low-self-efficacy students' practice performance/efficiency; higher-prior-knowledge students used scaffolding better.
- Another cited work: equal learning across conditions on posttests (efficiency, not superior learning). Most studies small, many from Univ. of Michigan; mostly intro programming.
- Parsons problems also recommended in Teaching Tech Together as load-reducing tools.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Offer as mid-ladder exercise between worked example and write-from-scratch: provide correct blocks shuffled; add 1-2 distractor blocks (plausible wrong lines) for intermediate level; add indentation requirement for harder level.
- Keep to 5-12 blocks; ensure a unique or checkable valid ordering (or provide a checker) and generate feedback pointing at the first wrong block.
- Works for non-code too: ordering proof steps, algorithm steps, recipe/sentence structure.
- Follow up with a write-it-yourself variant of a similar problem.

## Pitfalls / common misapplications
- Multiple valid solutions without a checker -> wrong feedback.
- Using only Parsons forever; learners must also generate code.
- Too many distractors for novices.

## Sources (title, authors, year, URL)
- Parsons Problems and Beyond: Systematic Literature Review and Empirical Study Designs, Ericson et al., 2022: https://acris.aalto.fi/ws/portalfiles/portal/131069230/Parsons_Problems_and_Beyond_-_Systematic_Literature_Review_and_Empirical_Study_Designs_.pdf
- Hou & Ericson (2023) Parsons scaffolding study: https://arxiv.org/pdf/2311.18115
- Efficiency of Learning from Proof Blocks Versus Writing Proofs: https://arxiv.org/pdf/2211.09609
(Search-result level; not opened in full.)
