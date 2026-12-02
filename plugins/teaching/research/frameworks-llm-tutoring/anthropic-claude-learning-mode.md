---
technique: Anthropic Claude Learning mode / Claude for Education
theme: frameworks-llm-tutoring
evidence: weak
---
## Claim
Learning mode guides students' reasoning rather than handing over answers: Socratic questions ("How would you approach this problem?", "What evidence supports your conclusion?"), emphasis on underlying principles, and templates for study guides/outlines. Later offered as a "Learning" style in Claude.ai; Claude Code has learning modes that leave #TODO sections for the user.

## Evidence (what supports it, conditions)
- Anthropic announcement (opened): behaviours as above; no limitations stated, no efficacy data on that page.
- Engadget/others (search): extended to all users as a style; Claude Code learning modes. Exact prompt text not found published; unverified claims in an artifact copy should not be relied on. Whether Learning style text appears in Anthropic's published system-prompt release notes is unknown.
- No independent outcome trial found.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Offer a mode switch in the skill: "guided" (questions, hints, student produces) vs "direct" (explanation) - respect user's explicit request for direct answers.
- Have the model ask for the learner's approach first, then give the smallest next hint, then check understanding in own words.
- Insert "you write this part" gaps (TODO-style) in code lessons.
- Always surface the underlying principle after a solution.

## Pitfalls / common misapplications
- Endless questioning frustrates learners who need an explanation; add escape hatches.
- Assuming the mode is validated by Anthropic data.

## Sources (title, authors, year, URL)
- Introducing Claude for Education, Anthropic, 2025 (opened): https://www.anthropic.com/news/introducing-claude-for-education
- Anthropic brings Claude's learning mode to regular users and devs, Engadget: https://www.engadget.com/ai/anthropic-brings-claudes-learning-mode-to-regular-users-and-devs-170018471/
- Claude's new learning modes, Tom's Guide: https://www.tomsguide.com/ai/claudes-new-learning-modes-take-on-chatgpts-study-mode-heres-what-they-do
