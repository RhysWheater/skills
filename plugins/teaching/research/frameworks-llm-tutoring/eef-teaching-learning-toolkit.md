---
technique: EEF Teaching & Learning Toolkit (feedback, metacognition, etc.)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Meta-synthesis of education research ranking approaches by average months' additional progress and cost. Metacognition and self-regulation currently ~+8 months (raised from +7 in 2025 update); feedback ~+6 months (Toolkit page) though EEF guidance page says high-quality feedback ~+8 months; feedback about the task/process/self-regulation beats feedback about the learner as a person.

## Evidence (what supports it, conditions)
- EEF metacognition estimate draws on a meta-analysis of 355 studies (search result; the toolkit page itself returned HTTP 403 when fetched, so figures are from search summaries).
- Discrepancies: older EEF blog reported metacognition dropping +8 -> +7; newer 2025 update says +7 -> +8. Feedback +6 (Toolkit) vs +8 (guidance page). Verify on the live site.
- Months-of-progress are averages across heterogenous studies; effect depends on implementation quality; not causal for any one classroom. CONTESTED-ish as a method: converting effect sizes to months is criticised in general (not verified here).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Build in metacognitive scaffolds: planning prompts ("what's your approach?"), monitoring prompts ("how confident are you?"), evaluation ("what would you do differently?").
- Teach strategies explicitly with modelling, then guided then independent use.
- Feedback in materials: specific, task/process-focused, tied to the goal, with next-step guidance; avoid praise-only or person-focused comments.
- Use the Toolkit as a prior when choosing between approaches, with caution on specific numbers.

## Pitfalls / common misapplications
- Quoting month figures as precise.
- Generic reflection prompts disconnected from content.
- Feedback that gives the answer (can reduce transfer) versus pointing to the error type.

## Sources (title, authors, year, URL)
- EEF Metacognition and self-regulation: https://educationendowmentfoundation.org.uk/education-evidence/teaching-learning-toolkit/metacognition-and-self-regulation
- EEF Feedback: https://educationendowmentfoundation.org.uk/education-evidence/teaching-learning-toolkit/feedback
- EEF latest updates to the Toolkit: https://educationendowmentfoundation.org.uk/news/latest-updates-to-the-toolkit/
- EEF Assessment and feedback guidance: https://educationendowmentfoundation.org.uk/guidance-for-teachers/assessment-feedback

## Verification
Date accessed: 2026-12-02. LIVE EEF pages (toolkit, news, technical appendix) all blocked (HTTP 403 / Cloudflare challenge); live values NOT read directly.
- Feedback +6 months: verified via official EEF Toolkit guide 2025 v3.0.0 PDF (https://d2tic4wvo1iusb.cloudfront.net/production/documents/toolkit/toolkit_guide_2025_v3.0.0.pdf): "'Feedback' strand ... average impact of 6 additional months' progress"; label "High impact for very low cost based on moderate evidence". Feedback was not among the 10 strands updated May 2025, so +6 should stand. The "+8 months" for feedback on the guidance page: NOT verified (likely conflation; secondary search snippets say verbal feedback +7, digital +4 on the strand page - secondary-only).
- Metacognition +7 -> +8 in the May 2025 update (21 May 2025; 107 new studies; 355 studies total per EEF strand page snippet): secondary-only (R.I.S.E. Magazine https://www.riseedumag.com/eef-teaching-and-learning-toolkit-updated/, 2 Jun 2025). A pre-update mirror (qrf.org) shows +7, 246 studies, 4 padlocks, very low cost - consistent with the update direction. The older "dropped +8 -> +7" note in Evidence is historical, not a contradiction. Padlock count for post-update metacognition: unresolved (snippets: "lost a padlock, evidence security high").
- Evidence-strength scale (official guide): padlocks by number of qualifying school-based comparison studies: 11-39 very limited, 40-59 limited, 60-79 moderate, 80-119 extensive, 120+ very extensive; padlocks lost for threats. Feedback strength: guide says "moderate" (could be an illustrative example); earlier note "extensive" from a snippet is unresolved. Tag downgraded strong -> moderate because live values unverified.
- Months-progress conversion (official table): +6 = effect size 0.45-0.52, +8 = 0.62-0.69; 1 month ~ 0.05 SD-ish steps. Confirms months are an effect-size translation, not independent measurement.
- Practical: keep "use as a prior, don't quote months as precise"; ordering (metacognition >= feedback, both high impact, very low cost) holds.
