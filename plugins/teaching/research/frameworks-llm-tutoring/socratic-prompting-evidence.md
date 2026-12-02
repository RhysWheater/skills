---
technique: Socratic prompting for LLM tutors
theme: frameworks-llm-tutoring
evidence: contested
---
## Claim
Having an LLM ask guiding questions instead of explaining improves learning and long-term learning-with-AI habits.

## Evidence (what supports it, conditions)
- Thin and early. Search results (not opened; PDFs unreadable via fetch): arXiv 2611.20061 reports Socratic tutoring beat explanation-only on practised-skill questions but not related-skill transfer, with low-prior-knowledge learners; arXiv 2607.03303 (graduate robotics) found similar task performance during use, different later learning/LLM use, with students rating Socratic tutor less efficient; arXiv 2509.12107 only measured instructor engagement; ACL AIME-Con 2026 found small (0.5-1B) open models Socratic-tutor poorly.
- Indirect support: Tutor CoPilot behaviour shift, Kestin RCT (engineered tutor), LearnLM expert preference; counter-signal: Edutopia notes guidance/doing-the-work line unclear; novices with little prior knowledge may need direct instruction/worked examples (expertise reversal; not verified here).
- Verdict: contested/unproven; "Socratic" label hides many implementations.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Use hybrid: direct worked example for new material, Socratic questions for practice/transfer; escalate hint specificity after repeated failure; give the answer eventually with explanation.
- Ask questions with diagnostic value (predict, explain why, what if), one at a time.
- Don't use Socratic-only with true novices.

## Pitfalls / common misapplications
- Interrogation loops, rhetorical questions, "guess what I'm thinking".
- Treating question count as pedagogy.
- Small models imitating Socratic style badly.

## Sources (title, authors, year, URL)
- Turning Errors into Successes: Designing LLM Tutoring Around Scaffolded Error Correction: https://arxiv.org/pdf/2611.20061
- Socratic-guidance vs prompt-refinement tutor, graduate robotics: https://arxiv.org/abs/2607.03303
- Exploring Conversational Design Choices in LLMs for Pedagogical Purposes: https://arxiv.org/pdf/2509.12107
- Socratic tutoring in small models, AIME-Con 2026: https://aclanthology.org/2026.aimecon-main.67.pdf
(Search-result summaries only.)
