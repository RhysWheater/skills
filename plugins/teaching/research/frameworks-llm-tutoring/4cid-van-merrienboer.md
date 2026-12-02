---
technique: 4C/ID (Four-Component Instructional Design)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Complex-skill training should have four components: (1) learning tasks - whole, authentic tasks sequenced simple -> complex with decreasing support; (2) supportive information - theory/mental models/cognitive strategies for non-routine aspects; (3) procedural (just-in-time) information - step-by-step how-to for routine aspects, presented when needed and faded; (4) part-task practice - drill for routine skills needing automaticity, embedded within whole-task context.

## Evidence (what supports it, conditions)
- Primary: van Merriënboer, Clark & de Croock 2002 "Blueprints for complex learning" ETR&D 50:39-61 (seen in search; full text not opened).
- Grounded in cognitive load theory; component-level supports (worked examples, fading support, JIT info) have strong independent evidence. Whole-model validations exist but I did not verify them here.
- Best fit: complex, multi-step skills (programming, clinical, engineering); overkill for simple facts.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Build a course as a sequence of whole tasks in "task classes" of rising complexity; for each class, start with worked example/completion problem, then partial, then full task (fading support).
- Separate content: put conceptual models/heuristics ("why/when") in supportive info before/alongside tasks; put exact procedures/syntax/checklists as JIT callouts at the point of need, removed in later tasks.
- Add part-task practice (short drills, spaced) ONLY for sub-skills that must be automatic (e.g., syntax, formulas) and only after learners saw them in a whole task.
- Vary surface features across tasks within a class to support transfer.

## Pitfalls / common misapplications
- Teaching all components in isolation first (part-whole bottom-up) - the opposite of the model.
- Leaving procedural hints in place forever (no fading).
- Drill with no whole-task context.
- Using it for tiny lessons where overhead outweighs benefit.

## Sources (title, authors, year, URL)
- Blueprints for complex learning: The 4C/ID model, van Merriënboer, Clark, de Croock, 2002: https://link.springer.com/doi/10.1007/BF02504993
- 4C/ID, EduTechWiki: https://edutechwiki.unige.ch/en/4C-ID
- Four Component Instructional Design (4C/ID), MIT Open Learning: https://openlearning.mit.edu/mit-faculty/research-based-learning-findings/four-component-instructional-design-4cid
