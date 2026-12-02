---
technique: Teaching Tech Together (Greg Wilson) lesson-design guidance
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
Practitioner synthesis of learning science for teaching programming/tech: build learners' mental models; use formative assessment; reduce cognitive load; order practice read -> modify -> write; backward lesson design; mix exercise types; live code with prediction.

## Evidence (what supports it, conditions)
- Book (CRC 2019, free online CC-BY) synthesizes cognitive-science literature (cognitive load, retrieval, spacing, interleaving, dual coding) and the Software Carpentry experience. Chapter summaries opened (author's blog). It is a synthesis, not primary research; claims inherit evidence of cited work.
- Key points from the chapter summaries: novices "don't know what they're missing"; experts' dense knowledge makes it hard to explain; Parsons problems, faded examples, labelled subgoals reduce load; six strategies (spaced, retrieval, interleaving, elaboration, concrete examples, dual coding); purely self-paced video courses with auto-graded exercises tend to underperform; trade-off: highly reusable materials are less effective for any specific group.
- I could not confirm from results whether the book discusses faded examples explicitly beyond that summary mention.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Start with learner persona + target mental model (concept map) -> summative assessment -> ordered formative checks -> instruction bridging them.
- Chunk to roughly working-memory-sized segments; one new idea per chunk; pair visuals+words non-redundantly.
- Exercise mix: write from scratch, modify existing code, trace execution/variable values, label/match, Parsons problems, faded examples. Never start from a blank page.
- Explicitly teach debugging, reading error messages, tracing, and common patterns; state that computers execute without understanding.
- Predict-then-run prompts in code examples; treat mistakes as normal and show diagnosis.
- State objectives with verifiable criteria.

## Pitfalls / common misapplications
- Treating every claim as proven (e.g. 7±2 limit is simplified).
- Auto-generated quizzes that are only recall.
- Over-reuse of generic materials without audience tailoring.

## Sources (title, authors, year, URL)
- Teaching Tech Together chapter summaries, Greg Wilson, 2019 (opened): https://third-bit.com/2019/06/24/t3-summaries/
- Teaching Tech Together (book site): https://third-bit.com/2018/07/15/teaching-tech-together/
- Summary of Teaching Tech Together, CodeRefinery: https://coderefinery.github.io/manuals/teaching-tech-together
