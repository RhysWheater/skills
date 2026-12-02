---
technique: Diátaxis documentation framework
theme: frameworks-llm-tutoring
evidence: weak
---
## Claim
Documentation serves four distinct user needs and should be written as four distinct types: tutorials (learning-oriented lessons, learn by doing), how-to guides (task-oriented, for competent users), reference (information-oriented, neutral facts), explanation (understanding-oriented, why/context). Two axes: action vs cognition; study (acquisition) vs work (application). "Crossing or blurring the boundaries ... is at the heart of a vast number of problems in documentation."

## Evidence (what supports it, conditions)
- Primary (opened): diataxis.fr start-here. It is a practitioner framework (Daniele Procida); adopted by Canonical, Gatsby etc. No controlled outcome studies found. Tag "weak" (useful design heuristic, not empirically validated).
- Page says tutorials must give a practical experience the learner can make sense of, compensate for the absent instructor, and keep explanation minimal (link out). Writers anxious that learners should "know" things overload tutorials with distracting explanation.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Before writing, classify the requested artifact: is the reader studying (tutorial/explanation) or working (how-to/reference)? Produce ONE type per document; link to others.
- Tutorial: concrete steps with visible results at each step, minimal choices, no digressions, tells learner what they will see; success guaranteed by tested steps.
- How-to: goal-titled, assumes competence, branching/conditionals OK.
- Reference: structured like the thing described, exhaustive, no teaching narrative.
- Explanation: background, trade-offs, history, alternatives.
- Pair tutorials with a separate explanation page rather than inline lectures.

## Pitfalls / common misapplications
- Tutorials that explain everything (cognitive overload) or that are really how-tos with unneeded choices.
- Mixing reference tables into narrative lessons.
- Treating it as a complete pedagogy: it says nothing about retrieval practice, feedback or spacing.

## Sources (title, authors, year, URL)
- Start here - Diátaxis in five minutes (opened): https://diataxis.fr/start-here/
- Diátaxis, a new foundation for Canonical documentation: https://canonical.com/blog/diataxis-a-new-foundation-for-canonical-documentation
- Diátaxis, Software Sustainability Institute handbook: https://www.software.ac.uk/handbook/diataxis-systematic-framework-technical-documentation-authoring
