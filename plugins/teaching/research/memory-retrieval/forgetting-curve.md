---
technique: Forgetting curve
theme: memory-retrieval
evidence: strong
---
## Claim
Memory for newly learned material declines rapidly at first then more slowly (approximately power-law); review/retrieval resets and flattens the curve. (Phenomenon is robust; exact shape/parameters vary with material, learning depth, and prior knowledge.)

## Evidence (key studies/meta-analyses with effect sizes if known, + conditions where it works/fails)
- Ebbinghaus 1885 (nonsense syllables, savings method).
- Murre & Dros 2015 (PLoS ONE 10(7):e0120644; full text read) replication, one subject, 70 hours of learning: savings (Table 3, subject Dros) 0.472 at 20 min, 0.373 at 1 h, 0.276 at 9 h, 0.317 at 1 day, 0.230 at 2 d, 0.168 at 6 d, 0.041 at 31 d. Ebbinghaus's own 1885 savings were higher: 0.582, 0.442, 0.358, 0.337, 0.278, 0.254, 0.211. Authors conclude curve replicated, "not completely smooth", with an upward jump from the 24 h point (sleep suggested in the literature); power-type functions fit well; the 31-day value is anomalously low (authors speculate: massed early learning, subject differences). NOTE: savings = fraction of original learning time saved on relearning, NOT percent recalled.
- Caveats: N = 1, nonsense syllables, confounds (list number/interference). Meaningful, well-integrated material forgets slower; "20% after a day" memes are not directly supported.
- Applied implication supported by spacing literature: reviews timed before the material is lost produce more durable memory.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Assume substantial loss within days: schedule first review within ~1 day, then expand gaps (days -> weeks).
- Add a "recap from last time" retrieval block at the start of each session.
- Do not quote specific forgetting percentages as facts; say "forgetting is fastest soon after learning."
- Make materials meaningful/connected (examples, structure) since meaningful material decays slower.

## Pitfalls / common misapplications
- Quoting Ebbinghaus numbers as universal.
- Using the curve to justify cramming-review loops without retrieval.
- Ignoring that overlearned/connected knowledge forgets more slowly.

## Sources (title, authors, year, URL)
- Replication and Analysis of Ebbinghaus' Forgetting Curve, Murre & Dros, 2015, https://pmc.ncbi.nlm.nih.gov/articles/PMC4492928 (doi 10.1371/journal.pone.0120644)

## Verification
- Murre & Dros savings values (7 time points): verified, full text (plos PDF). 0.47/0.37/0.28/0.32/0.23/0.17/0.04 are correct roundings; added Ebbinghaus comparison and the savings-vs-recall caveat.
- "Paper notes table inconsistencies": partly verified (Note 1 on short intervals; Ebbinghaus's 15 vs 20 min); not exhaustively checked.
- "Power-law shape", "sleep-related bump": verified as author statements; sleep attribution is hedged in paper.
- Ebbinghaus 1885 original: secondary-only (via Murre & Dros). Spacing-literature implication: from other files, not re-verified here.
- Evidence tag: strong -> moderate suggested? Kept "strong" for the phenomenon (decline then slowing; replicated), but the specific curve shape/parameters rest on N = 1 data. Treat exact numbers as illustrative only.
