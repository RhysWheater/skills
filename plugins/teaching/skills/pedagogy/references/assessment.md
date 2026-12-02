# Assessment and feedback

Workflow steps 3 and 6. Evidence files are under `../../../research/`.

## Formative checks

- 1-3 low-stakes questions after every chunk, with answer + explanation, plus routing: "If you missed this, review X".
- Diagnostic over scoring: items should reveal which misconception the learner holds, not just whether they are right. One item is not a diagnosis; use several per misconception.
- A check whose result changes nothing is not formative. Every check leads to a retry, a review pointer, or a branch.
- Effect size: realistic estimates are small to moderate (~0.2-0.3, Kingston & Nash); do not quote Black & Wiliam's 0.4-0.7 as settled.
- Evidence: `assessment-feedback/formative-assessment.md`.

## Feedback content

Feedback averages d = 0.48 (Wisniewski 2020) but varies enormously and is negative in over a third of cases (Kluger & DeNisi: 38% of effects negative). What separates them is information.

Every feedback item:

1. Correct answer.
2. Why it is correct (the principle).
3. What the learner's specific error suggests (which misconception or slip produced that option), and why each wrong option is wrong.
4. How to check or what to do next time.

- High-information feedback (d ≈ 0.99, few studies) beats corrective-only (0.46), which beats reward/praise/punishment (0.24).
- About the task and the process, never the person. "This step drops a sign; check signs when you move terms", not "you're bad at algebra". No comparisons with others. No praise as a substitute for information.
- Brief for learners who already know the method; fuller for novices. Long feedback can overload novices.
- Feedback that just hands over the answer to an open problem can reduce transfer; point at the error type and let the learner fix it, then show the answer.
- Evidence: `assessment-feedback/feedback-meta-analysis-wisniewski.md` (strong), `assessment-feedback/feedback-interventions-kluger-denisi.md`, `assessment-feedback/feedback-levels-hattie-timperley.md`.

## Feedback timing

Contested; no timing is universally best. Rules that hold either way:

- Learner commits to an answer first, then sees feedback. Never feedback before the attempt.
- Immediate, step-level feedback during worked examples and early practice and on low-confidence or difficult items. End-of-quiz feedback is fine for routine retention items.
- Delayed feedback must actually be delivered.
- Re-test missed items later.
- Evidence: `assessment-feedback/feedback-timing.md`, `memory-retrieval/feedback-timing.md`.

## Confidence and hypercorrection

High-confidence errors, once corrected, are corrected more durably than low-confidence ones. Ask "how sure are you?" before revealing; give extra emphasis to corrections of confident errors; re-test them later because they can return. Design items around documented misconceptions to surface confident errors. Confidence ratings as a calibration fix are cheap but unproven; treat them as a prompt, not a cure. Evidence: `assessment-feedback/hypercorrection-effect.md`, `motivation-engagement/calibration-illusion-of-competence.md`.

## Multiple-choice items

- Stem is a complete question; the learner could answer it with options covered.
- One clearly best answer. Options parallel in grammar, length and specificity. Vary the key position across items.
- Default to 3 options (1 key + 2 distractors); add a 4th only for a real, common misconception. Drop any distractor no one would choose.
- Every distractor is the answer a specific misconception or error produces (sign error, unit confusion, aliasing vs copying). Source them from the subject's literature, concept inventories, or real learner answers; LLM-invented implausible distractors make the item trivial.
- Answer key states, per option, which misconception it signals and the remedy.
- Avoid: "all/none of the above", "both A and B", NOT/EXCEPT stems (bold if unavoidable), absolutes (always/never) only in distractors, the longest option being correct, cues between items.
- Test application and reasoning, not trivia or wording from the lesson.
- False statements in true/false or MCQ lures can be remembered as true; always correct them with feedback.
- Where a published concept inventory exists, model items on its style (conceptual, no calculation); never reproduce secure items.
- Evidence: `assessment-feedback/multiple-choice-item-writing-haladyna.md`, `assessment-feedback/mc-number-of-options.md`, `assessment-feedback/misconception-based-distractors.md`, `assessment-feedback/concept-inventories.md`, `memory-retrieval/question-format-and-lures.md`.

## Transfer items

- Same structure, new surface (near transfer); new context where the learner must recognise that the method applies (far transfer). Label them.
- Teach and test conditions of applicability ("when would you use this?"), not only the how.
- Prompt "where else would this apply?".
- Do not claim general skills (critical thinking, problem solving) transfer without domain content.
- Evidence: `assessment-feedback/transfer-of-learning.md`.

## Rubrics for open work

- Analytic rubric: 3-5 criteria derived from the objectives, 3-4 levels, descriptors that say what the work looks like at each level (not "good"/"poor").
- A short example per level if possible.
- Have the learner score their own draft against the rubric before submitting or before seeing feedback.
- Evidence: `assessment-feedback/rubrics.md`.

## Mastery gating

- Units with a mastery criterion (e.g. N correct in a row, or ≥ 80% on unit items), parallel alternate check items, and corrective paths that explain differently rather than repeat the same explanation. Enrichment for fast learners.
- Gate with an override, never a lock.
- Realistic effect ≈ 0.5 in older reviews; do not cite Bloom's "2 sigma".
- Evidence: `assessment-feedback/mastery-learning.md`, `assessment-feedback/bloom-two-sigma-critique.md`.

## Authentic tasks

Realistic scenarios, real data, a role and an audience, with judgment and justification required. Pair with a rubric and quick knowledge checks. For novices, scaffold or simplify; an ill-structured authentic task overloads them. A story wrapper around a trivial question is decoration, not authenticity. Evidence: `assessment-feedback/authentic-assessment.md` (weak).
