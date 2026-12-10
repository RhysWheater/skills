# teaching

Claude Code plugin with one skill, `pedagogy`: evidence-based instructional design for anything meant to teach (lessons, tutorials, courses, quizzes, study plans, live tutoring). It fills the learning-science gap in existing `teach` skills and is designed to run alongside them: `teach` owns the workspace and format, `pedagogy` owns what goes inside.

## Layout

- `skills/pedagogy/SKILL.md`: 7-step design workflow, routing by content type, LLM-default traps.
- `skills/pedagogy/references/`: design, instruction, practice, assessment, motivation, myths, tutoring, review rubric, cold-learner simulation. Loaded on demand.
- `hooks/`: when any `teach` skill starts (Skill tool or typed `/teach`), injects a reminder to load `pedagogy`. Silent otherwise. Needs `jq`.
- `research/`: the evidence base. One file per technique (~117), tagged strong / moderate / weak / contested / debunked. Start at `research/INDEX.md`. Files marked ✓ had key claims checked against primary text.

## Install

```
/plugin marketplace add RhysWheater/workbench
/plugin install teaching@rhys-workbench
```

## Caveats

Most research files were compiled from search-result summaries; only the ✓ files had their key numbers checked against primary sources. Paywalled and bot-blocked sources (PubMed, Springer, SAGE) limited verification.
