---
technique: Spaced (distributed) practice
theme: memory-retrieval
evidence: strong
---
## Claim
Spreading study/practice of the same material over time yields better long-term retention than massing it, for equal total study time. Gap should scale with desired retention interval.

## Evidence (key studies/meta-analyses with effect sizes if known, + conditions where it works/fails)
- Cepeda et al. 2006 (Psych Bulletin 132:354-380): 839 assessments, 317 experiments, 184 articles (verbal recall tasks; abstract-level); spacing advantage robust; optimal gap rises with retention interval. Mostly short-delay lab studies (Pashler/Rohrer/Cepeda 2006: very few tested beyond 1 week).
- Cepeda et al. 2008 (Psych Science 19(11), "temporal ridgeline"; >1,350 people, gaps 0 to 3.5 months, test delays up to 1 year; full text read): optimal gap grows with test delay but the optimal gap/delay RATIO FALLS: about 20-40% of a 1-week delay down to about 5-10% of a 1-year delay (interpolated recall optima ~3, 8, 12, 27 days for 7, 35, 70, 350-day delays = 43%, 23%, 17%, 8%). CORRECTION: earlier draft said "~20% at 1-year"; that is wrong. Function rises steeply then declines gradually: too-short gaps cost far more than too-long. Optimal vs zero-day gap: +64% recall (d = 1.1). The "10-20% rule" is a rough middle only.
- Classroom meta-analysis (Mawson & Kang 2025, Behav Sci; 22 reports, 31 effects, N > 3,000): distributed > massed d = 0.54 (CI .31-.77); larger with longer retention intervals, higher education level, fewer re-exposures; moderator analysis limited.
- Pashler 2007 IES guide (full text read): Rec. 1, evidence Moderate (three classroom experiments); expose to key concepts on at least two occasions separated by several weeks to several months; interval "not less than about 5 percent" of the retention interval; overshooting costs much less than undershooting ("be sure to have enough spacing; rarely worry about too much"). Recommends re-exposure after weeks to months.
- Carpenter, Pan & Butler 2022 (text read): middle-school math, 4 problems/day on 3 days spaced a week apart vs all 12 same day, ~2x score on 4-week test, d = 0.61; undergraduate physics homework spread across 3 weekly assignments d = 0.40 and 0.91 (first/second half of course); elementary lessons spaced over 4 days beat massed (d = 0.38 to 1.41); benefits for retention AND transfer. ("Classroom gaps of 1-7 days effective" is only loosely supported: examples use 1 day to 1 week gaps.) No universal ideal schedule; long gaps hurt if material not yet well learned (forgetting between sessions) - ensure sufficient initial practice.
- Dunlosky 2013: high utility. Donoghue & Hattie 2021 rank it top: distributed practice d = 0.85 (verified, full text; 150 cases; mostly surface/short-delay outcomes; they cite ~300 spaced-vs-massed studies averaging 0.60 across four earlier meta-analyses).
- Contested bits: expanding vs equal intervals (no consistent advantage claimed in sources I read; not verified here); spacing can hurt immediate test performance and feels harder.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Structure any multi-lesson sequence with built-in review: each lesson opens with questions from lessons N-1, N-3, N-7 etc. (spiral curriculum).
- Distribute practice problems on a topic across several assignments rather than one block (e.g., 3 problems now, 3 next session, 3 a week later).
- Suggest a review schedule keyed to the goal: exam in 4 weeks -> reviews ~ every few days to a week; retention of a year -> gaps of weeks to months.
- Generate a "review calendar" or flashcard schedule in the output; label which items are due.
- Make sure first-pass learning reaches decent accuracy before long gaps.

## Pitfalls / common misapplications
- Spaced "exposure" without retrieval is weaker than spaced retrieval (combine; see successive relearning).
- Too-long gaps before material is learned; no cue/hint available.
- Massed blocks inside a single document (chapter-style) and calling it spiral review.
- Learners (and sometimes tutors) misjudge spacing as worse because immediate performance is lower.

## Sources (title, authors, year, URL)
- Distributed practice in verbal recall tasks: A review and quantitative synthesis, Cepeda, Pashler, Vul, Wixted, Rohrer, 2006, https://pubmed.ncbi.nlm.nih.gov/16719566/
- Spacing effects in learning: A temporal ridgeline of optimal retention, Cepeda, Vul, Rohrer, Wixted, Pashler, 2008, Psych Science 19(11), https://www.yorku.ca/ncepeda/publications/CVRWP2008.pdf (see also https://www.yorku.ca/ncepeda/publications/CCRWMP2009.html for 2009 follow-up)
- The Distributed Practice Effect on Classroom Learning: A Meta-Analytic Review of Applied Research, Mawson & Kang, 2025, https://pmc.ncbi.nlm.nih.gov/articles/PMC12189222/
- A Meta-Analysis of Ten Learning Techniques, Donoghue & Hattie, 2021, https://www.frontiersin.org/articles/10.3389/feduc.2021.581216/full
- CMU Eberly Center, Spaced practice, https://www.cmu.edu/teaching/resources/instructionalstrategies/activelearningstrategies/spacedopractice/index.html
- Organizing Instruction and Study..., Pashler et al., 2007, https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/20072004.pdf
- The science of effective learning with spacing and retrieval practice, Carpenter, Pan, Butler, 2022, https://www.nature.com/articles/s44159-022-00089-1
- Dunlosky et al. 2013, https://www.psychologicalscience.org/journals/pspi/1529100612453266/

## Verification
- Cepeda 2008 optimal gap: corrected ("~20% of delay at 1-year" -> 5-10% of 1-year delay; 20-40% of 1-week delay), full text (yorku.ca PDF). Practical change: gap proportion shrinks as retention interval grows; do not use a flat 20%.
- Cepeda 2006: secondary-only (PubMed abstract counts via search; full text not read). Numbers 839/317/184.
- Pashler 2007 IES (moderate; >= ~5% of retention interval; overshoot cheaper than undershoot): verified, full text.
- Carpenter, Pan & Butler 2022 d = 0.61 (math), d = 0.40/0.91 (physics): verified, preprint text. "1-7 day classroom gaps": loosely supported only.
- Donoghue & Hattie d = 0.85: verified, full text (Table 1). Added Mawson & Kang 2025 classroom d = 0.54: verified (PMC abstract).
- Expanding vs equal intervals: not verified, left as unverified.
- Evidence tag unchanged: strong (lab) / moderate for classroom prescriptions.
