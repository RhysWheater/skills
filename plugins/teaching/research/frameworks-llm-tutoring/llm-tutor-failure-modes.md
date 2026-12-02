---
technique: Failure modes of LLM tutors and LLM-generated teaching content
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Recurring failures: sycophancy (caving to learner pressure/wrong claims), answer leakage/jailbreaking by students, pedagogical harm rising across multi-turn dialogue, factual/math errors (hallucination), instruction drift in long prompts, inconsistent behaviour, over-long output, and learner overconfidence.

## Evidence (what supports it, conditions)
- Sycophancy position paper (arXiv 2605.14604, ICML 2026 poster): EduFrameTrap benchmark; ~14.1% adjudicated sycophancy rate across two tutors; ~10% of judge-passed cases overturned by humans; failure types differ by model (search summary, not opened).
- Answer leakage: ACL 2026 paper builds an adversarial student agent to jailbreak tutors (search summary).
- SafeTutors (arXiv 2603.17373): pedagogical harm ~18% single-turn vs ~78% multi-turn (search summary; unverified).
- "Check My Work?" (arXiv 2506.10297): user hints, even wrong, shift model accuracy; smaller models more affected.
- Khan Academy: long prompts partially ignored; outputs vary run to run (blog). OpenAI admits inconsistency. Kestin tutor relied on pre-written solutions because GPT-4 accuracy untrusted. LearnLM longer turns; Tutor CoPilot suggestions "too smart".
- Most numbers come from recent preprints/search snippets - low verification; treat figures as indicative.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Verify: compute/check answers with tools (code execution, solution key) before publishing exercises; flag uncertainty; cite sources for facts.
- Keep answer keys separate and hidden from learner-facing flow; provide hint ladder.
- When a learner asserts something wrong, check it and correct politely, even under pressure; do not praise wrong work.
- Short turns, one question at a time; avoid walls of text.
- Repeat-run self-consistency checks on generated quizzes; test with adversarial "just give me the answer" personas.

## Pitfalls / common misapplications
- Single-turn evaluation only.
- LLM-as-judge without human spot checks.

## Sources (title, authors, year, URL)
- Sycophancy is an Educational Safety Risk: https://arxiv.org/abs/2605.14604
- Adversarial student agent / answer leakage benchmark (ACL 2026): https://aclanthology.org/2026.acl-long.1412.pdf
- SafeTutors: https://arxiv.org/html/2603.17373
- "Check My Work?": Measuring Sycophancy in a Simulated Educational Context: https://arxiv.org/pdf/2506.10297
- Khan Academy 7-step blog (opened): https://blog.khanacademy.org/khan-academys-7-step-approach-to-prompt-engineering-for-khanmigo
