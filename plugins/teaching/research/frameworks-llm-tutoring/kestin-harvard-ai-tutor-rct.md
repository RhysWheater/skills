---
technique: Kestin et al. - Harvard physics AI tutor RCT (well-designed AI tutor vs active learning)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
A carefully engineered AI tutor (pedagogy in the system prompt, pre-written solutions, sequenced steps) produced larger learning gains in less time than in-class active learning for two physics lessons.

## Evidence (what supports it, conditions)
- Kestin, Miller, Klales, Milbourne, Ponti 2025, Scientific Reports (DOI 10.1038/s41598-025-97652-6); crossover RCT, 194 students, Harvard PS2. Opened PMC article.
- Post-test medians 4.5 (AI) vs 3.5 (in-class) vs pre 2.75; regression effect 0.63 SD (authors: underestimate due to ceiling), quantile 0.73-1.3 SD; AI group median time 49 min vs 60; higher engagement (4.1 vs 3.6) and motivation (3.4 vs 3.1); time on task not correlated with post-test.
- Design: prompts to encourage active engagement, manage cognitive load, growth mindset; platform walks multi-part problems step by step (prompt alone failed to keep order); prompts include detailed step-by-step solutions since GPT-4 accuracy isn't trusted; question-specific prompts by instructors; instructional videos.
- Limits (authors): narrow context (2 lessons, one course, one university), ceiling effects, not shown for complex synthesis, depends on pre-written answers, short-term only, self-reported perceptions, several months to develop; authors designed both conditions. Pre-registered? not verified.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Supply verified worked solutions (or have a verification step) per exercise and have the tutor/lesson refer to them; do not trust unaided LLM math.
- Chunk multi-part problems and gate progression part by part, in code not just prompt.
- Keep responses short; ask learner to attempt before feedback; give targeted feedback; encourage growth-mindset framing.
- Pair with pre-class instructional content (video/reading) then use AI for practice.

## Pitfalls / common misapplications
- Generalising from "bespoke tutor with engineered content" to "any chatbot" (see bastani-genai-can-harm-learning).
- Ignoring that authors also designed the comparison lessons.

## Sources (title, authors, year, URL)
- AI tutoring outperforms in-class active learning: an RCT introducing a novel research-based design in an authentic educational setting, Kestin et al., 2025 (opened): https://pmc.ncbi.nlm.nih.gov/articles/PMC12179260/
- Harvard Gazette coverage: https://news.harvard.edu/gazette/story/2024/09/professor-tailored-ai-tutor-to-physics-course-engagement-doubled/
- Hechinger Report: https://hechingerreport.org/proof-points-ai-tutor-harvard-physics/
