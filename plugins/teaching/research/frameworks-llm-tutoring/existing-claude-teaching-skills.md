---
technique: Existing community Claude skills / prompts for teaching (prior art survey)
theme: frameworks-llm-tutoring
evidence: n/a
---
## Claim
Several public SKILL.md tutors exist; they converge on: Socratic/guided questioning, one concept at a time until mastery, mental-model transfer, learner profile/knowledge map persistence, and spaced-repetition-style review. None verified for learning outcomes.

## Evidence (what supports it, conditions)
- From search-result excerpts only (aggregator sites skills.sh, claudeskills.info, ecosyste.ms; repos not opened; star counts unverified):
  - citypaul/dotfiles "teach-me": tutor grounded in "evidence-based learning science".
  - sanyuan0704/sanyuan-skills "sigma": one concept at a time until mastery; says "DO NOT explain the concept" at introduction stage.
  - Nitzan94/claude-code-skills "skill-tutor": "transfer mental models, not steps"; keeps learner profile and knowledge map locally.
  - JEFF7712/claude-tutor: blends 10 teaching modes incl. Socratic.
  - mattpocock/skills "teach": SKILL.md plus MISSION.md (why learner cares) and RESOURCES.md.
  - Terryc21/tutorial-creator, others.
- Notable gap: tutors-for-interaction dominate; few skills for generating lesson materials/quizzes grounded in the literature -> opportunity for `pedagogy` skill.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Borrow structures: persisted learner profile + MISSION/goal file; mode selection; mastery gating; resources list.
- Make the `pedagogy` skill produce artifacts (lesson, exercises, quiz, answer key, review schedule) with explicit objective -> practice -> feedback -> spaced review links.
- Read the actual repos before borrowing text.

## Pitfalls / common misapplications
- Copying "don't explain" rules without evidence (conflicts with worked-example research for novices).
- Treating star counts as quality.

## Sources (title, authors, year, URL)
- teach-me skill (citypaul): https://www.skills.sh/citypaul/dotfiles/teach-me
- skill-tutor (Nitzan94): https://claude-plugins.dev/skills/@Nitzan94/claude-code-skills/skill-tutor
- sigma (sanyuan0704): https://claudeskills.info/skills/sanyuan0704/sanyuan-skills/sigma/
- claude-tutor (JEFF7712): https://awesome.ecosyste.ms/projects/github.com%2Fjeff7712%2Fclaude-tutor
- teach (mattpocock): https://vibehackers.io/claude-code/skills/teach-mattpocock
- Anthropic published system prompts (release notes): https://platform.claude.com/docs/en/release-notes/system-prompts.md
