---
technique: Khanmigo prompt-engineering approach (Khan Academy)
theme: frameworks-llm-tutoring
evidence: weak
---
## Claim
Khanmigo is built by prompting GPT-4 to behave like a Socratic tutor: ask what the student already knows, give hints/next step rather than the answer, meet the student at their "Goldilocks" edge, give immediate feedback, prompt self-explanation; design prompts via a 7-step process with testing on diverse personas and repeated evaluation.

## Evidence (what supports it, conditions)
- Khan Academy's own blogs (opened): 7 steps = understand ideal tutor-student relationship; consult learning science; integrate Khan content library; craft interaction via prompt engineering; test with diverse personas; prioritise safety; iterate on user feedback.
- Lessons (search snippets from Khan blogs): long multi-part prompts were partially ignored, so they split into separate focused prompts; same prompt gives different outputs so they run each prompt repeatedly in evals; users asked for "economy of language" and no repeated quiz questions.
- Self-reported; no independent learning-outcome RCT found for Khanmigo in this search. The page does not discuss math errors.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Prompt a tutor-style output with: persona/tone; "never give the final answer; ask for the student's next step; offer a hint at escalating specificity"; brevity rule.
- Prefer several narrow prompts/passes (explain, generate practice, check) over one huge prompt.
- Ground in vetted content (library of problems/solutions) rather than free generation.
- Evaluate by running many samples and personas (off-topic, frustrated, gaming) not once.

## Pitfalls / common misapplications
- Trusting the model's own math without verified solutions.
- Long system prompts that dilute instruction-following.
- Treating vendor claims as effectiveness evidence.

## Sources (title, authors, year, URL)
- Khan Academy's 7-Step Approach to Prompt Engineering for Khanmigo (opened): https://blog.khanacademy.org/khan-academys-7-step-approach-to-prompt-engineering-for-khanmigo
- How We Built AI Tutoring Tools, Khan Academy: https://blog.khanacademy.org/how-we-built-ai-tutoring-tools
- Prompt Engineering a Lesson Plan, Khan Academy: https://blog.khanacademy.org/?p=14782
