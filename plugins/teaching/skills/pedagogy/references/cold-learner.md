# Cold-learner simulation

Optional part of workflow step 7, run only when the user opts in (it is costly). It finds the expert blind spot: steps, terms and leaps an author cannot see because they already know the material.

## Dispatch

Spawn a fresh subagent. Give it only the learner persona and the material, never the objectives' intended answers, the author's notes, or this skill. Brief:

> You are a learner with exactly this background: <persona: prior knowledge list from step 1, goal, nothing more>. You do not know anything beyond it, and you must not use outside knowledge to fill gaps. Work through the material below in order, as a real learner would. For every exercise, write your genuine attempt before reading any answer. Report:
>
> 1. Every place you got lost, with the exact sentence, and what you didn't know.
> 2. Every term used before it was explained.
> 3. Every exercise: your attempt, whether it was right after checking, and if wrong, what in the material misled you or was missing.
> 4. Every place an answer was visible before you had attempted it.
> 5. Where you lost motivation or could not see why something mattered.
> 6. After finishing, without looking back: write down what you can now do and explain the main ideas from memory.

## Using the report

- Treat each "lost" point and each wrong attempt caused by the material as a defect: add the missing step, define the term, add an example, or fix the exercise.
- Compare item 6 with the objectives. An objective the simulated learner cannot perform from memory is not yet taught.
- A simulated learner is not a real one: it may be too capable or too literal. Treat its report as defects to check, not as evidence that the material works. Real learner data beats it.
