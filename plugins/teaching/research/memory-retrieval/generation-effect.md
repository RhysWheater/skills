---
technique: Generation effect
theme: memory-retrieval
evidence: strong
---
## Claim
Information a learner generates (completes, produces from a cue/rule) is remembered better than the same information simply read.

## Evidence (key studies/meta-analyses with effect sizes if known, + conditions where it works/fails)
- Slamecka & Graf 1978 (JEP:HLM 4(6); abstract/text read): five experiments, generate > read across cued/uncued recognition, free and cued recall, confidence ratings; persisted across rules, timing, designs. Specificity: under recognition the benefit was specific to the generated response items, not under cued recall. (File's earlier claim "no recognition advantage in rhyme-rule condition" not re-checked; abstract says generate > read for recognition measures.)
- Bertsch, Pesta, Wiscott, McDaniel 2007 meta-analysis (86 studies, 445 effect sizes, 17,711 subjects; full text read): overall d = .40 (mean advantage ~9%, "almost half an SD"). Moderators: test type recognition .46 / cued recall .55 / free recall .32; incidental learning .65 vs intentional .32; within-subject .50 vs between-subject .28; random list .55 vs blocked .32; stimulus: numbers .87, words .41, nonwords .05; retention interval trend larger when longer (immediate .41, 1 min-1 day .41, > 1 day .64); generating whole target .55 vs part .32; generation task difficulty (easy .41, moderate .37, hard .46) did NOT predict benefit. ANAGRAMS gave a small NEGATIVE effect (-.05; 18 studies): read beat generate. Overwhelmingly young adults (427 of 445 effects), lab word-level materials.
- McCurdy et al. 2020 meta-analysis (126 articles, 310 experiments, 1,653 estimates; abstract-level only): tested seven theories; generation constraint significantly moderates effect size (direction not verified); some theories supported, others not.
- Mostly lab word-level materials; classroom generalization partial. Generation is entangled with retrieval practice and pretesting (generate-then-check).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Replace passive statements with completion prompts: partial worked examples, fill-in the missing step/term, "predict what happens next", "give your own example".
- Use cloze/stem prompts that require producing the key word rather than choosing it.
- Ask learners to generate examples, analogies, questions, and summaries before showing the model ones.
- Constrain generation so success is likely (give the first letter, a cue, a rule); then give feedback.

## Pitfalls / common misapplications
- Unconstrained generation with no feedback -> errors get stored.
- Generating trivial items (rhyme-like superficial rules) gives weaker/no recognition benefit.
- Confusing generation with discovery learning without guidance (different, less supported claim).

## Sources (title, authors, year, URL)
- The generation effect: A meta-analytic review, Bertsch et al., 2007, https://pubmed.ncbi.nlm.nih.gov/17645161/ (full text: https://mcdaniel97.github.io/Publications/Bertsch%20et%20al.%202007.pdf)
- Generation effect: meta-analysis of theories, McCurdy et al., 2020, Psychonomic Bull & Review, https://link.springer.com/10.3758/s13423-020-01762-3
- The generation effect: Delineation of a phenomenon, Slamecka & Graf, 1978, https://andymatuschak.org/prompts/Slamecka1978.pdf

## Verification
- Bertsch 2007 d = .40, 86 studies, 445 effects: verified (full text); upgraded from "secondary description". Moderator values added (verified).
- "Difficulty did not predict benefit": verified (easy .41/moderate .37/hard .46; authors caution confounds with sample size and task type).
- Anagram negative effect: new finding, verified. Practical: do not make learners "generate" by unscrambling; use meaningful cue-constrained generation.
- McCurdy 2020: secondary-only (abstract via search; Springer blocked). Direction of constraint moderator unknown.
- Slamecka & Graf 1978: verified at abstract level (PDF text); rhyme-rule recognition detail not checked.
- Evidence tag: strong -> strong for the lab phenomenon, but note classroom generalization unsupported by these sources (kept "strong").
