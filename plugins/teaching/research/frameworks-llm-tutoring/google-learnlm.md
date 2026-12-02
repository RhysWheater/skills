---
technique: Google LearnLM / pedagogical instruction following
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Treat pedagogy as instruction following: give the model system-level instructions that specify teaching behaviour (hard constraints like "don't reveal answers", soft guidelines like tone) and train/evaluate on that. Google's pedagogical framework names five principles: encourage active learning, manage cognitive load, stimulate curiosity/motivation, adapt to the learner, deepen metacognition.

## Evidence (what supports it, conditions)
- LearnLM team 2024/2025 arXiv:2412.16429 (opened HTML): 49 learning scenarios; pedagogy experts role-played learners (>=10 turns); separate experts rated on a pedagogy rubric. Expert preference +31% vs GPT-4o, +11% vs Claude 3.5 Sonnet, +13% vs Gemini 1.5 Pro. Strongest on active learning, metacognition, curiosity; themes: stays on topic, challenges learner, not giving answers.
- Limits (paper): point-in-time models, role-play not real students, longer turns (174 vs 130 words), qualitative analysis ~20% of explanations, inconsistent participant counts, Google authors. Others preferred for clarity/information amount.
- Search results: pre-registered RCT in Sierra Leone (Fab AI, Guided Learning, >=12 h over 8 wks) and an Eedi tutoring study (+5.5 pp novel problems vs human tutors alone) - Google-reported, not opened. Treat as vendor claims.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Write explicit behaviour specs separating HARD rules (never reveal the answer before attempt; stay on topic) from SOFT ones (warm tone).
- Operationalise five principles as checks: active (learner produces something each turn), load (one idea per turn, short), curiosity (real-world hook), adaptation (probe level; adjust), metacognition (ask confidence/reflection).
- Evaluate generated lessons using a rubric with these attributes, with human spot checks.

## Pitfalls / common misapplications
- Preference of expert raters on role-play != learning gain.
- Over-challenging learners; "not giving answers" can frustrate (some raters preferred other models for clarity).

## Sources (title, authors, year, URL)
- LearnLM: Improving Gemini for Learning, LearnLM Team Google, 2024-25: https://arxiv.org/abs/2412.16429
- Google pedagogical framework PDF (listed in search, not opened): https://services.google.com/fh/files/misc/googlespedagogicalframework.pdf
- Guided Learning in Gemini, Google: https://blog.google/outreach-initiatives/education/guided-learning/
