---
technique: PRIMM (Predict, Run, Investigate, Modify, Make) - Sentance
theme: frameworks-llm-tutoring
evidence: weak
---
## Claim
Teach programming by having learners first predict what given code does, run it, investigate (trace, annotate, explain), modify it, then make a new program. Reading before writing; builds on Use-Modify-Create.

## Evidence (what supports it, conditions)
- Sentance & Waite; evidence is small-scale studies and practitioner/teacher reports (Raspberry Pi Foundation, Univ. of Cambridge/QMUL). Reported benefit: teachers say it supports mixed-ability classes (qualitative). No large controlled trial found.
- Limitation reported: works well for small single-statement problems; pupils struggled with Make for complex multi-statement problems; developers extended it (PRIDAM).
- Grounded in sociocultural theory (talk/dialogue). Most accessible material is from developers; promotional sites call it "evidence-based" without citations.
- Consistent with Teaching Tech Together's read -> modify -> write ordering, and with notional-machine/tracing research.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- For each concept: give short working code; ask "predict the output / state of variables" (with a commit-before-reveal step); then provide run instructions; then investigation questions (trace table, "what does line 3 do?", explain in plain words); then modify tasks (change X so Y); only then a Make task with a blank-ish scaffold.
- Encourage pair talk-style prompts ("explain to a partner why...").
- For complex programs, add intermediate decomposition steps (PRIDAM-style planning) before Make.

## Pitfalls / common misapplications
- Skipping the actual prediction (learners just read the answer).
- Too-large code in Predict; use 3-10 lines.
- Make step with no scaffolding for multi-statement problems.

## Sources (title, authors, year, URL)
- Teaching computer programming with PRIMM: a sociocultural perspective (QMUL): https://qmro.qmul.ac.uk/xmlui/handle/123456789/57800
- Pedagogy summary: PRIMM, Raspberry Pi Foundation (PDF; binary only, text not read): https://static.raspberrypi.org/files/curriculum/quickreads/11-Pedagogy_Summary_PRIMM_V4_2023.pdf
- Teaching Programming with PRIMM, Raspberry Pi seminar: https://www.raspberrypi.org/app/uploads/2022/08/Teaching_Programming_with_PRIMM-1.pdf
