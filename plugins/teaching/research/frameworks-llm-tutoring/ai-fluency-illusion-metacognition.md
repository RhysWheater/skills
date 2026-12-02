---
technique: AI use inflates confidence (fluency illusion / metacognition gap) - Fernandes et al.
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Using an LLM improves task performance but leaves users unable to judge their own performance: they overestimate, the usual Dunning-Kruger pattern vanishes, and higher AI literacy correlated with worse calibration.

## Evidence (what supports it, conditions)
- Fernandes et al., arXiv 2409.16708 / Computers in Human Behavior (opened HTML). N=246 (+452 replication per search summary), LSAT logic problems with ChatGPT-4o: ~13/20 with AI vs ~9.5 no-AI sample; estimated ~16.5 vs actual ~13; confidence only slightly better than chance at separating correct from incorrect; 58.9% high trust, often copy-pasting.
- Limits: one task, one model, US Prolific sample, small correlations; missing D-K might reflect equal unawareness.
- Consistent with Bastani (students over-optimistic) and Make It Stick (illusions of mastery).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Don't let fluent explanations stand in for practice: require learner-generated answers before showing explanations.
- Build calibration exercises: ask confidence rating before reveal; show confidence vs correctness summary.
- Include "without-help" checkpoints and error-analysis tasks ("find what's wrong with this solution").
- Avoid over-reassuring language ("Great job!") that inflates confidence.

## Pitfalls / common misapplications
- Generalising to all tasks/models.
- Reflection prompts that are rote.

## Sources (title, authors, year, URL)
- AI Makes You Smarter, But None The Wiser: The Disconnect Between Performance and Metacognition, Fernandes et al., 2024: https://arxiv.org/html/2409.16708v1
- Aalto research page: https://research.aalto.fi/en/publications/ai-makes-you-smarter-but-none-the-wiser-the-disconnect-between-pe/
