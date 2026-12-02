---
technique: Cognitive Apprenticeship (Collins, Brown, Newman)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Make expert thinking visible and let learners gradually take over, via six methods: modeling (expert performs while verbalizing reasoning), coaching, scaffolding (support that fades), articulation (learner states reasoning), reflection (compare own process to expert's), exploration (open-ended problem solving at the end of fading).

## Evidence (what supports it, conditions)
- Primary: Collins, Brown & Newman 1987/1989 technical report (seen in search; not opened).
- Dennen & Burner (2008) review: many studies on modeling, scaffolding, coaching; articulation, reflection, exploration comparatively under-studied.
- Authors say the list is not exhaustive and execution is domain-dependent.
- Related support: Tutor CoPilot built on expert think-aloud data (see tutor-copilot).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Worked examples should narrate the expert's decision process (what I notice, why this step, what I'd check), including dead ends and fixes - not just the final solution.
- Produce a fading ladder: fully worked -> partially worked (learner fills blanks) -> prompt-only hints -> unaided open task.
- Add "articulation" prompts ("explain why you chose X") and "reflection" prompts ("compare your solution with this expert one; what differs?").
- Keep tasks authentic and varied.

## Pitfalls / common misapplications
- Showing polished solutions that hide expert reasoning/error-handling.
- Scaffolds that never fade.
- Asking for articulation without feedback on it.

## Sources (title, authors, year, URL)
- Cognitive Apprenticeship (Collins, Brown, Newman 1987 report, via METU OCW): https://ocw.metu.edu.tr/mod/resource/view.php?id=4314
- Dennen & Burner 2008, The cognitive apprenticeship model in educational practice: https://faculty.weber.edu/eamsel/Classes/Projects%20and%20Research%20(4800)/Teaching%20and%20Learning/Dennen%20&%20Burner%20(2008).pdf
- Cognitive apprenticeship, AFT: https://www.aft.org/node/18441
