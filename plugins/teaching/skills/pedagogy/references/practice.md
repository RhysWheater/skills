# Practice and review: making learning durable

Workflow step 6. Evidence files are under `../../../research/`.

Learners and authors both mistake in-session fluency (high retrieval strength) for durable learning (storage strength). Practice that feels harder (retrieving, spacing, mixing) usually produces more lasting learning; massed rereading feels better and works worse. Judge material by delayed, unaided performance, never by how smooth it felt. Evidence: `memory-retrieval/storage-vs-retrieval-strength.md`, `motivation-engagement/calibration-illusion-of-competence.md`, `memory-retrieval/desirable-difficulties.md`.

## Retrieval practice

The best-evidenced technique for retention (Rowland 2014 g = 0.50; Yang 2021 classroom g ≈ 0.50, 222 studies).

- After every chunk, a closed-book prompt before any re-explanation: "Write what you remember about X", cued recall, short answer, or MCQ.
- **Feedback roughly doubles the effect** (Rowland: g = 0.73 with feedback, 0.39 without). Every retrieval item gets an answer plus explanation after the attempt.
- Format: in classrooms MCQ and recall quizzes work about equally (Yang 2021: g 0.518 vs 0.520) when feedback is given. Prefer recall when the learner is likely to succeed; use MCQ when recall success would be low; match the format to how the knowledge will be used.
- Aim for most attempts to succeed (~70-85%). If items are too hard, add a cue (first letter, hint, partial answer) rather than dropping retrieval. Repeated failure without feedback teaches nothing.
- Low stakes. Retrieval is a learning event, not a grade.
- Retrieval of facts does not by itself produce far transfer; include separate application items in new contexts.
- Evidence: `memory-retrieval/retrieval-practice-testing-effect.md` (strong), `assessment-feedback/retrieval-practice-mc-feedback.md`.

## Hiding answers

Retrieval only happens if the answer is not visible. In documents: collapsible `<details>` blocks, a separate answer key at the end, or "commit your answer, then scroll". In live tutoring: wait for the learner's answer. Never put the answer on the same screen as the question.

## Spacing

Strong evidence (Cepeda 2006/2008; Donoghue & Hattie 2021 d = 0.85; classroom d ≈ 0.54).

- Distribute practice of each topic across sessions instead of one block: 3 problems now, 3 next session, 3 a week later, rather than 9 now.
- Gap depends on how long the learner must remember. The optimal gap is a shrinking fraction of the retention interval: roughly 20-40% of the interval for a 1-week horizon, roughly 5-10% for a 1-year horizon (Cepeda 2008). Gaps that are too short cost much more than gaps that are too long.
- Heuristic schedule when nothing else is known: first review within ~1 day, then expanding gaps (a few days → a week → a few weeks). Treat specific schedules (e.g. "day 1, 3, 7, 21") as heuristics, not findings.
- Every lesson opens with retrieval from earlier lessons (N-1, N-3, N-7 …), not only the current topic.
- Reach decent first-pass accuracy before long gaps; spaced practice of something never learned fails.
- Spaced retrieval beats spaced re-reading. Produce a review schedule or due-date-tagged item bank as part of the output.
- Do not quote forgetting-curve percentages as facts; say forgetting is fastest soon after learning.
- Evidence: `memory-retrieval/spaced-practice.md` (strong), `memory-retrieval/forgetting-curve.md`.

## Successive relearning

Combine retrieval and spacing: an item bank where each item is retrieved to one correct answer per session, across several sessions; retire an item after N successful sessions; recycle misses sooner (d ≈ 0.63). Drilling to criterion inside one session only is overlearning and gives diminishing returns: cap same-session repetition after 1-2 correct recalls and move the rest to later sessions. Evidence: `memory-retrieval/successive-relearning.md`, `memory-retrieval/overlearning.md`.

## Interleaving

Moderate evidence (Brunmair & Richter 2019 g = 0.42), highly material-dependent.

- Use for **confusable** categories or problem types that call for different methods (similar formulas, diagnoses, grammar rules, design patterns, art styles).
- Introduce each type blocked first; only then mix. Do not announce the type in mixed sets; ask the learner to name the type/method before solving.
- Do not interleave word lists or vocabulary (blocking was better, g = -0.39) or expository text; use plain spaced retrieval there.
- Learners will rate interleaving as worse while performing better; tell them why it feels harder.
- Evidence: `memory-retrieval/interleaving.md`.

## Generation

- Replace passive statements with prompts that make the learner produce the key item: fill the missing step, predict what happens next, give your own example, write the summary before seeing ours (Bertsch 2007 d ≈ 0.40; larger at delays over a day).
- Constrain generation so success is likely (cue, rule, first letter), then give feedback.
- Generate whole targets; avoid anagram or unscrambling tasks, which showed no benefit.
- Generation is not unguided discovery; it is producing a constrained answer, then checking it.
- Evidence: `memory-retrieval/generation-effect.md` (strong).

## Elaboration and self-explanation

- "Why is this true?" / "Why X rather than Y?" after key facts, with a written learner answer before the model explanation. Works when learners have some background; for novices, give partial reasons or use worked examples first.
- In worked examples, "explain why this step follows" at key steps (not every step), with sentence starters for novices ("This works because…"). Provide a model explanation after the attempt.
- Prefer deep questions (why, how, what if, compare) over who/what/when.
- Evidence: `memory-retrieval/elaborative-interrogation.md`, `memory-retrieval/self-explanation.md`.

## Prequestions

- Open a lesson with 3-5 questions the lesson will answer; ask the learner to guess (guessing g = 0.65 vs reading the questions 0.22). Teach, then re-ask the same questions with feedback.
- Effects are specific to the pre-asked items (general effect ≈ 0). Make them the most important items; they complement, never replace, post-lesson retrieval. Weaker for conceptual targets than factual.
- Evidence: `memory-retrieval/pretesting-prequestions.md`.

## Exercise ladder for procedures and code

Between "worked example" and "write it yourself", use intermediate forms:

1. Predict: show 3-10 lines; learner predicts output or state before running (commit first).
2. Trace: fill a trace table or state diagram.
3. Parsons: reorder 5-12 shuffled correct blocks; add 1-2 plausible distractor blocks for intermediates. Needs a checker or a unique valid order. Works for proofs, algorithms, recipes too.
4. Modify: change existing working code/solution so it does something new.
5. Make: build from a scaffold, then from blank.

Also teach debugging and error recovery explicitly: "when it goes wrong" sections, deliberately broken starting states, reading the error message. Evidence: `frameworks-llm-tutoring/primm-sentance.md`, `frameworks-llm-tutoring/parsons-problems.md`, `frameworks-llm-tutoring/teaching-tech-together.md`, `frameworks-llm-tutoring/minimalist-instruction-carroll.md`.

## Productive failure

For learners with foundations, on concepts with learnable structure: pose a rich problem before instruction, let them try several approaches, then teach the canonical method by contrasting it with their attempts, then practise. The consolidation phase is mandatory; without it, it is unguided discovery. Not for complete novices. Evidence: `cognitive-load-instruction/productive-failure.md`, `motivation-engagement/productive-struggle-productive-failure.md`.

## Mnemonics

Only for arbitrary lists and pairings with no meaningful structure (cranial nerves, vocabulary). Encourage learner-made images. Always pair with retrieval and spacing. For anything with structure, teach the structure. Evidence: `memory-retrieval/mnemonics-loci-keyword.md`.

## Study-plan advice

When producing a study plan: reviews on different days with sleep between; retrieval rather than rereading; a "recap from last time" block; a review calendar. Keep sleep claims modest. Evidence: `memory-retrieval/sleep-consolidation.md`.
