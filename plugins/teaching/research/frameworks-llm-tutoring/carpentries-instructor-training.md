---
technique: The Carpentries instructor training (participatory live coding, formative assessment)
theme: frameworks-llm-tutoring
evidence: weak
---
## Claim
Core Carpentries practices: participatory live coding (instructor types, learners follow along), frequent formative assessment (roughly every 10-15 min per trainee notes), verifiable learning objectives, mistakes as learning opportunities, backward lesson design.

## Evidence (what supports it, conditions)
- Curriculum pages describe practice; rationale: live coding lets instructors follow learners and exposes real error handling; formative = during teaching to guide, summative = end.
- The Carpentries curriculum "Good learning objectives identify specific events that can be evaluated through formative assessment" (search-result excerpt).
- Evidence of effectiveness is mostly program evaluation/experience; I did not find controlled trials. The "10-15 min" figure is from workshop notes (etherpad), not a research finding.
- Curriculum is built on same sources as Teaching Tech Together (see teaching-tech-together).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Write lessons as a typed-along script: each code cell preceded by a predict prompt; include expected output and a "common error here" note.
- Insert a formative check (multiple-choice with diagnostic distractors, or short exercise) after every chunk (~10-15 min of material).
- Provide minute-level "challenge" exercises with collapsible solutions; leave learners time to attempt before reveal.
- Include instructor notes: timing, likely misconceptions, what to do if it fails.

## Pitfalls / common misapplications
- Live coding that outpaces learners; skipping the check-ins.
- Formative checks that are trivial recall.
- Equating a lesson repository template with pedagogy quality.

## Sources (title, authors, year, URL)
- Carpentries Instructor Training key points: https://carpentries.github.io/instructor-training/key-points.html
- Live Coding (trainer training): https://carpentries.github.io/trainer-training/08-live-coding.html
- Instructor Training Curriculum Updates (2018): https://carpentries.org/blog/2018/12/instructor-training-curriculum-updates/
(Search-result level only.)
