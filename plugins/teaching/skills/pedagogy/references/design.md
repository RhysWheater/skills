# Design: learner, objectives, alignment, sequence

Workflow steps 1-4. Evidence: `../../../research/` (file names given per section).

## Learner model

- Write the assumed prior knowledge as a list. An LLM writes like an expert and silently skips steps a novice needs (expert blind spot); the list is how you catch it. Ask of every paragraph: what would a novice not know here?
- Diagnose by performance. Self-rated expertise is unreliable. A diagnostic is 3-8 short no-stakes items spanning the topic's levels, including items that probe known misconceptions, plus an "I don't know" option to cut guessing. Add 2-3 context questions (goal, deadline, prior exposure).
- Use the result to pick a start point, compress known units, and flag gaps. Tell the learner what you inferred and let them override; never lock placement.
- Evidence: `cognitive-load-instruction/expert-blind-spot-curse-of-knowledge.md`, `motivation-engagement/diagnostic-onboarding-assessment.md`, `cognitive-load-instruction/expertise-reversal-effect.md`.

## Document type

Classify the artifact before writing (Diátaxis). One type per document; link to the others.

- **Tutorial**: learner is studying by doing. Concrete steps, visible result each step, minimal choices, no digressions. Every step tested to work.
- **How-to**: learner is working and already competent. Goal-titled, branches allowed.
- **Reference**: structured like the thing described, exhaustive, no teaching narrative.
- **Explanation**: background, trade-offs, alternatives.

Diátaxis says nothing about retrieval, feedback or spacing. A tutorial still needs the practice layer from this skill. Evidence: `frameworks-llm-tutoring/diataxis.md`, `frameworks-llm-tutoring/minimalist-instruction-carroll.md`.

## Objectives

- 2-5 per lesson, learner-facing ("By the end you can ..."), each = observable verb + content + condition/criterion.
- Classify an objective by what the learner must actually do given what was taught, not by its verb. An "apply" item identical to a worked example is recall.
- Bloom levels are descriptive tags, not a required teaching order, and not a ranking of worth. Build foundations (facts, procedures) that higher tasks draw on.
- For new complex material frame goals as learning goals ("try two strategies and compare") rather than score targets; break large goals into proximal subgoals with feedback at each.
- Close the lesson by revisiting the objectives as a self-check.
- Evidence: `assessment-feedback/learning-objectives.md`, `assessment-feedback/blooms-taxonomy-revised.md` (contested), `motivation-engagement/goal-setting.md` (strong).

## Knowledge components and prerequisites

- List fine-grained knowledge components (KCs) under each objective ("isolate a variable by subtraction", not "algebra").
- Recursively list prerequisites of each KC; sequence topologically. Each prerequisite is either assumed (and listed in the learner model) or taught earlier.
- Tag every practice item with the KCs it exercises. Each KC needs several practice opportunities, in varied contexts, with feedback. For beginners, avoid items that mix many untagged KCs.
- Evidence: `assessment-feedback/knowledge-components-learning-curves.md`, `cognitive-load-instruction/sequencing-chunking-prerequisites.md`.

## Alignment (backward design)

Order of writing: objectives → end-of-material check → formative checks per chunk → instruction.

Produce the table:

| Objective | Practice activity | Check item(s) | Transfer item |
|---|---|---|---|

- The activity must make the learner do what the objective says. If the objective says "design" or "justify", practice designing and justifying; recall MCQs alone cannot assess it.
- Practice tasks take the same form as the final check.
- Every section of the material serves a row. Cut content that serves none; this is the main defence against padding.
- Assessments sample transferable understanding (new cases), not the lesson's wording.
- Backward design and constructive alignment are design principles with weak direct evidence; their value here is forcing alignment, which the feedback and retrieval evidence depends on.
- Evidence: `assessment-feedback/backward-design-ubd.md`, `assessment-feedback/constructive-alignment.md`.

## Chunking and sequence

- One new idea per segment, then a learner response. Group 3-5 new items per chunk at most.
- Pre-train key terms in a short section before a dense segment.
- Give a short big-picture orientation first (what the parts are and how they relate) so chunks do not fragment the whole; keep it brief and higher-level than the lesson.
- When many elements interact (high element interactivity), teach isolated parts first, then integrate; otherwise prefer simple whole tasks that grow.
- Spiral: revisit earlier KCs in later practice.
- Evidence: `cognitive-load-instruction/cognitive-load-theory.md`, `cognitive-load-instruction/segmenting-principle.md`, `cognitive-load-instruction/advance-organizers.md` (weak).

## Whole-task sequencing for complex skills (4C/ID, Merrill)

For skills that integrate many parts (debugging, writing, diagnosis, design):

- Build task classes of rising complexity. Within each class: worked example → completion problem → full task, so support fades within the class and restarts at the next.
- Supportive information (mental models, heuristics, the "why") comes before or alongside tasks. Procedural information (exact syntax, checklists) appears just in time at the point of need, then is removed in later tasks.
- Part-task drill only for sub-skills that must become automatic, and only after the learner has seen them inside a whole task.
- Cycle per task (Merrill): activate prior knowledge → demonstrate with narrated reasoning → learner applies with feedback → learner integrates (explains, adapts to a new context). End on the learner creating or adapting something.
- Vary surface features across tasks in a class.
- Evidence: `frameworks-llm-tutoring/4cid-van-merrienboer.md`, `frameworks-llm-tutoring/merrill-first-principles.md`, `frameworks-llm-tutoring/cognitive-apprenticeship.md`.

## Lesson skeleton

A default when nothing else dictates structure (Rosenshine; Gagné's events 3, 6, 7 are the evidenced core):

1. Retrieval of prior material (2-4 items; on the first lesson, prequestions on this one).
2. Objectives.
3. Per chunk, repeating: small step of new content → worked example → guided practice with questions → feedback.
4. Independent practice.
5. Cumulative review items from earlier lessons; a schedule for later review.

Evidence: `frameworks-llm-tutoring/rosenshine-principles-of-instruction.md`, `frameworks-llm-tutoring/gagne-nine-events.md` (weak as a whole sequence).
