---
technique: Knowledge components & learning curves (CMU KLI framework)
theme: assessment-feedback
evidence: moderate
---
## Claim
Decompose a domain into knowledge components (KCs), each an acquired unit of cognitive function inferable from performance on related tasks; model learning with learning curves to validate the decomposition and tune instruction/practice.

## Evidence (key studies/meta-analyses with effect sizes if known, + conditions where it works/fails)
- Koedinger, Corbett & Perfetti (2012), Cognitive Science: Knowledge-Learning-Instruction framework; three learning-event classes (memory/fluency, induction/refinement, understanding/sense-making) with matched instruction.
- Good KC model => smooth, monotonic decreasing error/time learning curves; poor ones show flat/irregular curves. Used in Cognitive Tutors/ITS and EDM (e.g., EDM 2016 critique using physics KCs).
- Evidence mostly from tutoring-system data; strong for math/language skills, harder for broad conceptual domains.
- Knowledge-type matters: fluency tasks need practice, sense-making needs explanation.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Before writing: list fine-grained KCs (e.g., "isolate variable via subtraction", "identify sign of exponent").
- Tag each practice item with the KCs it exercises; ensure each KC gets multiple opportunities, varied contexts, and feedback; avoid items that blend many untagged KCs for beginners.
- Choose instruction by KC type (worked examples/fluency drill/explanation).
- Track errors per KC, re-practice weak ones (spaced).

## Pitfalls / common misapplications
- KCs too coarse ("algebra") or too many.
- Counting repetitions rather than opportunities with feedback.
- Assuming KC list is correct without data.

## Sources
- The KLI framework (Koedinger, Corbett, Perfetti 2012) — https://home.cs.colorado.edu/~mozer/Teaching/syllabi/TopicsInCognitiveScienceFall2011/KLI-paper-v5.00.pdf
- CMU KiltHub record — https://kilthub.cmu.edu/articles/journal_contribution/The_knowledge-learning-instruction_framework_bridging_the_science-practice_chasm_to_enhance_robust_student_learning_/6470522
- EDM 2016 paper on KC models — https://www.educationaldatamining.org/EDM2016/proceedings/paper_127.pdf
