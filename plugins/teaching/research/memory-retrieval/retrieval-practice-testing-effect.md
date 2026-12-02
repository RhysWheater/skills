---
technique: Retrieval practice (testing effect)
theme: memory-retrieval
evidence: strong
---
## Claim
Actively recalling material from memory (practice tests, flashcards, free recall) yields more durable learning than re-reading/restudying the same material, even when recall is imperfect.

## Evidence (key studies/meta-analyses with effect sizes if known, + conditions where it works/fails)
- Rowland 2014 meta-analysis (61 studies): overall g = 0.50 (CI .42-.58). Moderators (read from full text):
  - Feedback: g = 0.73 with feedback vs 0.39 without (no-feedback still reliable).
  - Initial test type: cued recall 0.61, free recall 0.29, recognition 0.29 in full set; in high-exposure subset recall ~0.72-0.81 vs recognition 0.36 (recall > recognition).
  - Retention interval >= 1 day: g = 0.69 vs 0.41 for < 1 day (benefit grows with delay).
  - Initial/final format match not required (both matching and mismatching formats work); Rowland found no significant match moderator, but Yang 2021 (classroom) found matched formats larger (0.531 vs 0.399).
  - Full-set cued (0.61) > free (0.29) is confounded: cued recall studies used feedback 44% vs 11% and had higher initial accuracy (65% vs 59%); in the high-exposure set cued 0.72 ~ free 0.81 > recognition 0.36.
  - Counts: k = 159 effect sizes from 61 studies; lab, mostly college samples; classroom studies excluded. Between-subjects 0.69 vs within-subject 0.43.
- Yang et al. 2021 classroom meta-analysis (222 studies, 48,478 students): g = 0.499 overall (read from full text). Moderators: vs restudy g = 0.330 (vs no/filler activity 0.610); feedback 0.537 vs no feedback 0.374; format-consistent quiz/exam 0.531 vs inconsistent 0.399; benefits UNTESTED material too but smaller (0.321 vs 0.512 tested). Recognition (MC) = recall in the classroom: g 0.518 vs 0.520 (with feedback only: recognition 0.607 vs recall 0.541, ns). More quiz repetitions = larger gains. By level: elementary 0.328, middle 0.597, high school 0.655, university 0.486.
- Carpenter, Pan & Butler 2022 review (text read): "Hedges' g = 0.50 to 0.63 for memory retention" with "comparable effect sizes for transfer"; far transfer findings mixed; one session can help for months, repeated sessions for years.
- Dunlosky 2013: rated high utility (with distributed practice). Donoghue & Hattie 2021 (242 studies, 1,619 effects, N = 169,179): practice testing d = 0.74 (2nd of 10; distributed practice 0.85 is top); caution: mostly surface/factual outcomes (surface d = 0.60 vs deep d = 0.26), near transfer 0.61 vs far 0.39, effects much greater for lower than higher ability students.
- IES practice guide (Pashler 2007): quizzes to re-expose students = Strong evidence (5b); pre-questions = Low (see pretesting file).
- Fails/weaker when: recognition-only format, no feedback with low initial accuracy, far-transfer targets (limited benefit), multiple-choice lures without feedback (see question-format file).

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- After each chunk of instruction, add a "close the book" recall prompt (free recall: "write everything you remember about X") before any re-explanation.
- Short-answer / cued-recall is the safer default in lab evidence (Rowland high-exposure set; Kang 2007 with feedback), BUT classroom meta-analysis (Yang 2021) finds MC quizzes work as well as recall quizzes (g ~0.52 each). So: MCQ is fine for classroom quizzing when feedback is given; prefer recall when initial success is likely, and match quiz format to the eventual exam format.
- Always include an answer key / model answer after the attempt (feedback roughly doubles the effect size in Rowland).
- Make questions low-stakes, formative; put retrieval ahead of restudy in every lesson ("attempt, then check").
- Mix in retrieval of earlier lessons' content (cumulative quizzes), not just the current topic.
- Aim for initial success ~70-80%+: if a prompt is too hard for novices, add a cue/hint rather than dropping retrieval.
- Include application/transfer questions (new example) separately; don't assume fact recall transfers far.

## Pitfalls / common misapplications
- Treating quizzes only as assessment, not as a learning event.
- Recognition-only quizzes; no feedback; one-shot testing with no repetition.
- Expecting retrieval of facts to produce far transfer or deep understanding by itself.
- Effect sizes mostly from factual/verbal material; generalization to complex skills is weaker.

## Sources (title, authors, year, URL)
- The Effect of Testing Versus Restudy on Retention: A Meta-Analytic Review of the Testing Effect, Rowland, 2014, https://doi.org/10.1037/a0037559 (also https://pubmed.ncbi.nlm.nih.gov/25150680/)
- Testing (Quizzing) Boosts Classroom Learning: A Systematic and Meta-Analytic Review, Yang, Luo, Vadillo, Yu, Shanks, 2021, https://doi.org/10.1037/bul0000309 (full text copy: https://gwern.net/docs/spacedrepetition/2021-yang.pdf)
- The science of effective learning with spacing and retrieval practice, Carpenter, Pan, Butler, 2022, https://www.nature.com/articles/s44159-022-00089-1 (preprint text read: https://sc-pan.github.io/pdf/NRP_2022.pdf)
- Improving Students' Learning With Effective Learning Techniques, Dunlosky et al., 2013, https://www.psychologicalscience.org/journals/pspi/1529100612453266/
- A Meta-Analysis of Ten Learning Techniques, Donoghue & Hattie, 2021, https://www.frontiersin.org/articles/10.3389/feduc.2021.581216/text
- Organizing Instruction and Study to Improve Student Learning, Pashler et al., IES, 2007, https://ies.ed.gov/ncee/WWC/Docs/PracticeGuide/20072004.pdf

## Verification
- Rowland 2014 g = 0.50 (CI .42-.58), feedback 0.73 vs 0.39, cued 0.61/free 0.29/recog 0.29, high-exposure 0.72/0.81/0.36, RI >= 1 day 0.69 vs < 1 day 0.41: verified (full text, Psych Bull author copy via EPFL courseware PDF). Added: confound note, k = 159 from 61 studies.
- Yang 2021 g = 0.499, 222 studies, 48,478 students: verified (full text, gwern.net/docs/spacedrepetition/2021-yang.pdf). Corrected: file previously said "~0.50 from secondary source"; now exact, with moderators. Important change: recognition = recall in classrooms.
- Carpenter, Pan & Butler 2022 g = 0.50-0.63 retention, comparable transfer: verified (preprint text, sc-pan.github.io/pdf/NRP_2022.pdf). "One session helps months, repeated sessions years" and "far transfer mixed" not re-checked line by line (text states far-transfer mixed).
- Donoghue & Hattie 2021: corrected/expanded (practice testing d = 0.74, distributed 0.85; surface 0.60 vs deep 0.26; lower-ability effects larger) - verified (full text, frontiersin PDF).
- IES Pashler 2007: verified (full text, ies.ed.gov PDF): Rec 5 quizzes = Strong (nine experiments; "correct-answer feedback should be provided"; fill-in/short-answer favoured); pre-questions = Low.
- Dunlosky 2013 "high utility": verified via Donoghue & Hattie Table 1 (Dunlosky classification High for practice testing and distributed practice); Dunlosky PDF itself not fetched (SAGE blocked).
- Evidence tag unchanged: strong.
