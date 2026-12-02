---
technique: Minimalist Instruction (Carroll)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Training/instructional text should get out of the learner's way: let people start real tasks immediately, cut step-by-step narrative and reading, support error recognition and recovery, use learners' prior knowledge and initiative, and keep reference material separable.

## Evidence (what supports it, conditions)
- Origin: Carroll, The Nurnberg Funnel (1990), Minimalism Beyond the Nurnberg Funnel (1998); empirical work on software manuals by Carroll, van der Meij and others (I saw summaries only; primary studies not opened).
- Summaries state: instruction based on other theories is "too passive", doesn't exploit prior knowledge or use errors as learning opportunities; design should include error recognition and recovery activities.
- Mostly software/technical-communication contexts; likely transfers to procedural skills, less clearly to conceptual domains.
- Overlaps with Diátaxis tutorial guidance (see diataxis).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Open with a real, meaningful task within the first screen; defer background.
- Keep each step short; no restating what the screen/output will show beyond what's needed to verify success.
- Add "when it goes wrong" sections: common errors, how to recognise them, how to recover; occasionally include a deliberately broken starting state.
- Provide minimal hints and let learners explore; offer deeper reference via links.
- Cut preamble, motivational filler, repeated summaries.

## Pitfalls / common misapplications
- "Minimal" read as "thin": learners still need accurate verification checkpoints.
- Dropping prerequisites a novice truly lacks (expertise-dependent; novices need more guidance).
- Letting error-exploration run without a recovery path.

## Sources (title, authors, year, URL)
- Minimalism (J. Carroll), instructionaldesign.org: https://www.instructionaldesign.org/theories/minimalism/
- Minimalism (technical communication), Wikipedia: https://en.wikipedia.org/wiki/Minimalism_(technical_communication)
- Overview of minimalist instruction (Penn State): https://pure.psu.edu/en/publications/overview-of-minimalist-instruction/
(Search-result level only; primary books not opened. I could not verify the "anchor tool in task" principle named in the brief.)
