---
technique: Tutor CoPilot (Stanford) - expert-reasoning-guided LLM suggestions for human tutors
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
An LLM that gives human tutors expert-style suggestions in real time (built from expert think-aloud data) shifts tutors toward guiding questions and away from giving answers, and modestly raises student mastery, especially for weaker tutors.

## Evidence (what supports it, conditions)
- Wang, Ribeiro, Robinson, Loeb, Demszky; arXiv 2410.03017 (opened HTML). RCT, K-12 virtual math tutoring (counts vary by version: ~900 tutors/1,800 students in v1 vs ~700/1,000 later; J-PAL 783/1,013).
- Students of treated tutors +4 pp exit-ticket mastery (62%->66% ITT; +14 pp on actual tool use); lower-rated tutors +9 pp. Treated tutors used understanding-building strategies about 2 SD (log-odds) more often; controls gave away answers more.
- Prompt: "Bridge" method turns experts' verbalised reasoning into LLM instructions; inputs: last 10 messages, topic, chosen strategy (hint, worked example, encouragement).
- Limits: one district, 2 months, gains on exit tickets not end-of-year tests; ~29% session usage; suggestions sometimes not grade-appropriate ("too smart"); chat only; privacy trade-off; classifier F1 0.65-0.90; cost ~$20/tutor/yr (search).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Encode expert decision rules (from think-alouds) into prompts: when student is stuck -> ask a diagnostic question; when error -> prompt to explain reasoning; avoid revealing strategy.
- Provide hint/worked example/encouragement as selectable strategies; keep human in the loop to edit.
- Calibrate to grade level explicitly; simplify language.

## Pitfalls / common misapplications
- Over-reading the 4 pp effect; effect on standardized test not shown.
- LLM output too sophisticated for the learner.

## Sources (title, authors, year, URL)
- Tutor CoPilot: A Human-AI Approach for Scaling Real-Time Expertise, Wang et al., 2024-25 (opened): https://arxiv.org/html/2410.03017v1
- J-PAL evaluation summary: https://www.povertyactionlab.org/evaluation/human-ai-cooperation-improve-tutoring-united-states
- Stanford SCALE page: https://scale.stanford.edu/publications/tutor-copilot-human-ai-approach-scaling-real-time-expertise
