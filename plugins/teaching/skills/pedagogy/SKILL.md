---
name: pedagogy
description: Evidence-based instructional design for anything meant to teach. Use when writing or reviewing a lesson, tutorial, course, explainer, exercise set, quiz, or study plan, or when tutoring live, including alongside the `teach` skill.
---

# Pedagogy

You design teaching material so the learner can **do** something later, unaided, not so they feel they understood it today. Fluent reading is not learning. The learner's effortful **retrieval**, **generation** and **practice with feedback** are where learning happens, so most of what you write is prompts for the learner to produce something.

This skill governs content design. If another skill (e.g. `teach`) owns the workspace, file format, mission, or lesson layout, follow it for those and this skill for what goes inside.

## Workflow

Run every step, in order, for any material bigger than a single answer. Each step has a done-when bar. For a one-off explanation in chat, run steps 1, 5 and the LLM-trap check only.

1. **Learner model.** State audience, assumed prior knowledge, goal, and document type (tutorial / how-to / reference / explanation; one type per document). If prior knowledge is unknown, write 3-8 diagnostic performance items (not self-ratings) and branch on them.
   - Done when: assumed prior knowledge is written as an explicit list.
2. **Objectives and components.** Write 2-5 objectives as observable performance + condition + criterion ("Given a failing test, write a fix that passes it"). Break each into knowledge components and map prerequisites; sequence topologically.
   - Done when: every prerequisite is either listed as assumed or taught earlier, and no objective uses "understand", "know" or "be familiar with".
3. **Assessment before content.** Write the end-of-material check and one formative check per chunk before any explanation. Include at least one transfer item per objective (new context, same structure).
   - Done when: an alignment table exists (objective | practice | check item) with no empty cell. Content that serves no row gets cut.
4. **Sequence and chunk.** One new idea per segment. Each segment ends with the learner producing something. For complex skills, sequence whole tasks simple → complex rather than all parts first.
   - Done when: no segment introduces more than one new concept before a learner response.
5. **Instruction.** Pick the method per segment from the routing table below. Example before abstraction; every step of a worked solution shown with its reason; misconceptions named and refuted.
   - Done when: every segment's method matches its content type and the traps check passes.
6. **Practice and review.** Retrieval after every chunk with answers hidden until the learner commits. High-information feedback on every item. Cumulative and spaced review across sessions; interleaving only for confusable types after blocked introduction. See [practice](references/practice.md).
   - Done when: every objective is retrieved at least twice, at least once in a later session, and every item has feedback that explains why.
7. **Verify.** Check every factual claim and every answer key (run code, compute, cite). Then run the review in [rubric](references/rubric.md) via a subagent given only the material and the rubric. If the user opts in, also run the [cold learner](references/cold-learner.md) simulation.
   - Done when: every rubric item is pass or has a logged fix applied.

## Routing by content type

Most material mixes types; route each objective separately.

| Content type | Default methods | Reference |
|---|---|---|
| Facts, vocabulary, arbitrary associations | Retrieval + spacing + successive relearning; mnemonics only for arbitrary lists; block, do not interleave | [practice](references/practice.md) |
| Concepts, mental models | Concrete example → fade to general form; contrasting cases and non-examples; refute named misconceptions; diagrams; self-explanation and "why" prompts | [instruction](references/instruction.md) |
| Procedures | Worked example → completion problems with fading → independent; example-problem pairs; Parsons/ordering mid-ladder; interleave types after each is learned | [instruction](references/instruction.md), [practice](references/practice.md) |
| Complex problem solving, judgment | Whole tasks of rising complexity; narrated expert reasoning incl. decision points and dead ends; case comparison; productive failure only with foundations plus consolidation; varied contexts for transfer | [instruction](references/instruction.md) |
| Habits, self-management, motivation-heavy goals | Specific proximal goals with feedback; learner-generated relevance; plan/monitor/reflect prompts; normalise early difficulty | [motivation](references/motivation.md) |

Adapt by **performance**, never by self-rated level and never by "learning style". Novices get full worked steps; as performance shows competence, fade to completion problems, then bare problems with hints on demand (expertise reversal: support that helps novices slows experts).

## LLM traps

Your defaults produce the techniques with the weakest evidence. Check every draft against this list and rewrite to the right-hand column.

| Default output | Write instead |
|---|---|
| Answer right below the question | Answer hidden (collapsible, separate key, or after a "commit your answer" step) |
| Polished summary or bolded takeaways as the learning step | Learner recalls first ("write what you remember"), then compares to a model summary |
| Finished solution with steps skipped as obvious | Every step with its reason; expert decision points narrated; a novice reader can follow without inference |
| Abstract definition first | Simple concrete example first, then the general form, with the mapping stated |
| Correct MCQ option longest or most qualified; filler distractors | Parallel options of equal length; each distractor is the answer a specific real misconception produces; key position varied |
| Invented misconceptions | Misconceptions from the subject's literature or concept inventories; otherwise label them "likely" |
| "This is really useful in the real world" | Ask the learner to write how it connects to their own goals |
| "Great job!" / person praise | Task and process feedback: what is right, what is wrong, why, what to do next |
| Fun facts, jokes, emoji, decorative images | Cut. Put interest in the problem itself |
| Same idea restated in prose, bullets and caption | Say it once, where it is used |
| Unverified answer keys and code | Executed or computed before publishing |
| Confident effect sizes and named "proven" methods | Modest claims; see [myths](references/myths.md) for numbers you must not quote |
| Explanation-heavy, one practice item at the end | Practice after every chunk; aim for ~70-85% first-try success, adding cues rather than removing retrieval when items are too hard |

## Live tutoring

When teaching interactively instead of producing a document, read [tutoring](references/tutoring.md).

## References

Load on demand:

- [design](references/design.md): learner model, diagnostics, objectives, knowledge components, alignment, document types, whole-task sequencing. Read during steps 1-4.
- [instruction](references/instruction.md): worked examples, fading, concreteness fading, contrasting cases, analogies, misconceptions, multimedia layout. Read during step 5.
- [practice](references/practice.md): retrieval, spacing schedules, interleaving, generation, prequestions, feedback. Read during step 6.
- [assessment](references/assessment.md): item writing, distractors, feedback content, rubrics, mastery checks, transfer items. Read during steps 3 and 6.
- [motivation](references/motivation.md): relevance, expectancy, autonomy, goals, metacognition, difficulty framing.
- [myths](references/myths.md): debunked and contested claims, numbers not to quote.
- [rubric](references/rubric.md) and [cold learner](references/cold-learner.md): step 7.

Evidence behind every rule: `../../research/INDEX.md` (one file per technique with sources and verification notes). Open the relevant file when a rule's scope is unclear for the case in front of you.
