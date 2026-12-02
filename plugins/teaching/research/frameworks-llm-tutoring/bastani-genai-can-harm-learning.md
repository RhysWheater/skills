---
technique: Bastani et al. - Generative AI without guardrails can harm learning
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Unrestricted access to a ChatGPT-style assistant improved practice performance but harmed later unassisted performance; a guardrailed tutor version (hints, teacher input) avoided the harm.

## Evidence (what supports it, conditions)
- Bastani et al., PNAS 122(26), 2025 (earlier SSRN title "Generative AI Can Harm Learning"); field experiment, ~1,000 high-school math students in Turkey, fall 2023. Details from Wharton summary (opened) and search snippets; SSRN page returned 403 and the paper itself was not opened.
- Practice: GPT Base +48% vs control, GPT Tutor +127%. Exam without AI: GPT Base -17% vs control; GPT Tutor about equal to control (no gain).
- Students with AI were overly optimistic about their learning (Wharton). Hallucinations noted as possible additional harm. Limits: one school, novel technology, math only. Specific GPT-4 error rates I recall from the paper are UNVERIFIED here.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Default to learner-effort-preserving designs: attempt first, hint ladder, withhold full solution until attempt or explicit request with a note on consequences.
- Add unaided check items (no-AI retrieval) so learners and authors see true mastery.
- Don't treat learner satisfaction or practice scores as evidence of learning.
- Note that even the guarded tutor did not beat control: guardrails prevent harm but are not sufficient for gain.

## Pitfalls / common misapplications
- Quoting "-17%" without context (specific population, one exam).
- Assuming "tutor mode" prompt = proven effective.

## Sources (title, authors, year, URL)
- Without Guardrails, Generative AI Can Harm Education, Wharton Knowledge (opened): https://knowledge.wharton.upenn.edu/article/without-guardrails-generative-ai-can-harm-education
- Generative AI without guardrails can harm learning (PNAS 2025) record: https://econpapers.repec.org/RePEc:nas:journl:v:122:y:2025:p:e2422633122
- SSRN: https://papers.ssrn.com/abstract=4895486 (not retrievable)

## Verification
Version read: abstract of SSRN preprint "Generative AI Can Harm Learning" (as quoted in search results; SSRN abstract page https://papers.ssrn.com/abstract=4895486) plus PsyPost summary of the PNAS 2025 paper (https://www.psypost.org/unrestricted-generative-ai-harms-high-school-math-learning-by-acting-as-a-crutch/). Full text of neither version opened (PNAS/SSRN blocked): figures are abstract-level/secondary.
- +48% (GPT Base) and +127% (GPT Tutor) vs control: verified as PRACTICE-phase (AI-assisted) performance, not exam. 
- -17% GPT Base vs control on later unassisted exam: verified (abstract: GPT Base diminished performance by 17%).
- GPT Tutor exam: statistically the same as control: verified (abstract: harm "largely mitigated"; PsyPost: no significant difference).
- Sample: nearly 1,000 students, grades 9-11, ~50 classrooms, one large Turkish high school, fall 2023: verified (PsyPost; abstract "nearly a thousand").
- Perception: GPT Tutor students felt they performed significantly better though exam matched control; GPT Base students felt they learned as much as peers: secondary-only (PsyPost). Slightly different from Wharton "overly optimistic" wording above.
- Hallucination/GPT-4 error rates: still unverified.
