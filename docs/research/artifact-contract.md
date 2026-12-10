# Pocock and pstack artifact contract

Research for issue #10. Question: which files do Pocock's planning skills write, which do pstack's verification/review workflows read, where do they agree, and where must per-repo config bridge them?

Sources (primary, the skill files themselves):

- `M` = `~/.claude/plugins/cache/mattpocock/mattpocock-skills/1.3.2/skills/`
- `P` = `~/.claude/plugins/cache/cursor-plugins/pstack/0.15.48/`

## Short answer

They barely overlap. Pocock's skills own a rich planning-artifact layer (GLOSSARY, ADRs, specs, tickets, `docs/agents/`). pstack reads none of it by name: a grep of all of `P` for `GLOSSARY`, `CONTEXT.md`, `docs/adr`, `ADR`, `docs/agents` and `.scratch` returns zero hits. pstack's only repo-file contract is always-applied rules (`CLAUDE.md`/`AGENTS.md` in Claude Code) and its own `verify-<app>` skills. So `CLAUDE.md` is the single shared surface, and it is the bridge.

## What Pocock writes / reads

| Artifact | Location | Written by | Read by |
|---|---|---|---|
| Agent-skills config block | `## Agent skills` section in `CLAUDE.md` or `AGENTS.md` (repo root) | `setup-matt-pocock-skills` (`M/engineering/setup-matt-pocock-skills/SKILL.md` l.24) | every skill that says "should have been provided to you" (to-spec l.9, to-tickets l.11, code-review l.13, wayfinder l.25) |
| Tracker / labels / domain docs | `docs/agents/issue-tracker.md`, `triage-labels.md`, `domain.md` | `setup-matt-pocock-skills` (SKILL.md, "Record the choice in `docs/agents/issue-tracker.md`") | same consumers, via the CLAUDE.md pointer |
| Glossary | `GLOSSARY.md` at root, or `GLOSSARY-MAP.md` pointing at per-context `GLOSSARY.md` (legacy `CONTEXT.md` migrated) | `domain-modeling` (SKILL.md l.40-64, lazily) | to-spec l.13, to-tickets l.21, tdd, diagnosing-bugs, improve-codebase-architecture (`setup-matt-pocock-skills/domain.md` consumer rules) |
| ADRs | `docs/adr/` (plus `src/<context>/docs/adr/` multi-context) | `domain-modeling` | to-spec l.13, consumers per `domain.md` l.9 |
| Spec | Issue tracker issue (GitHub here), labelled `ready-for-agent`; local mode `.scratch/<feature>/spec.md` | `to-spec` l.19; `issue-tracker-local.md` l.8 | `implement`, `to-tickets`, `code-review` Spec axis |
| Tickets | Tracker issues with blocking edges; local `.scratch/<feature>/issues/NN-<slug>.md` | `to-tickets` l.62-63 | `implement` l.9, `code-review` |
| Wayfinder map | Tracker issue labelled `wayfinder:map`, children = tickets; local `.scratch/<effort>/map.md` | `wayfinder` l.21 | `wayfinder` |
| Coding standards | "repo's documented coding standards" (no fixed path) | not written by Pocock | `code-review` Standards axis (l.8, l.38) |

`code-review` spec lookup order (`code-review/SKILL.md` l.27-32): issue refs in commit messages, then user-passed path, then a spec file under `docs/`, `specs/` or `.scratch/` matching the branch, then ask.

## What pstack writes / reads

| Artifact | Location | Source |
|---|---|---|
| Always-applied rules | Cursor `.cursor/rules/*.mdc`; Claude Code: `CLAUDE.md`, or `AGENTS.md` when no `CLAUDE.md` | `P/docs/harness/claude-code.md` l.55 |
| Model/role config | `~/.claude/rules/pstack-models.md` (user-global) | `setup-pstack`; harness doc l.38-47 |
| Verification skill | `.cursor/skills/verify-<app>/SKILL.md` + `features/README.md`; Claude Code: `.claude/skills/verify-<app>/` | `create-verification-skill` l.27, l.38; harness doc l.53 |
| Transcripts (recall) | `~/.claude/projects/<slug>/<session>.jsonl` | `recall` l.17; harness doc l.57 |
| PRs, branches, tickets | via `git`/`gh`, live state only | `recall` l.23, Babysit playbook (`docs/guide/06-verify-and-ship.md` l.138-144) |

Review workflows (`interrogate`, `arena`) take the diff/scope as input and prove findings by running code (`interrogate/SKILL.md` l.19-21); they read no spec or glossary. pstack explicitly declines a planning layer: "i don't believe in planning. the best spec is code" (`P/README.md` l.271).

## Where they already agree

1. `CLAUDE.md`/`AGENTS.md` at repo root: both treat it as the always-loaded entry point. Pocock writes its `## Agent skills` block there; pstack loads always-applied rules from it.
2. GitHub via `gh`: Pocock's tracker (`docs/agents/issue-tracker.md`) and pstack's recall/babysit both use `gh` for issues and PRs.
3. Git branches/commits as the unit of review: Pocock `code-review` takes a fixed point; pstack `interrogate` takes a diff scope.

## Where per-repo config must bridge

1. Spec/ticket into pstack review. pstack never fetches a spec. Bridge: a `CLAUDE.md` line saying specs and tickets are GitHub issues (per `docs/agents/issue-tracker.md`) and that review must check the diff against the originating issue. This repo already does this through `process:codeit` (`plugins/process/skills/codeit/SKILL.md` l.40-46), which runs `code-review-plus` for both axes.
2. GLOSSARY and ADRs into pstack build/review. pstack has its own principle "Model the Domain" but no file pointer. Bridge: the existing `CLAUDE.md` "Domain docs" pointer to `docs/agents/domain.md`. It works only because Claude Code loads `CLAUDE.md`; a Cursor install would need the same text in a `.cursor/rules/*.mdc` always-applied rule.
3. Coding standards. Pocock `code-review` Standards axis reads "documented standards" at no fixed path; `codeit` names `CODING_STANDARDS.md`. Neither exists in this repo yet. Bridge: pick one path and point to it from `CLAUDE.md`.
4. Verification evidence. pstack's `verify-<app>` skill lives in `.claude/skills/verify-<app>/`; Pocock's tickets carry acceptance criteria but no pointer to it. Bridge: `CLAUDE.md` line naming the verify skill per app, so ticket implementers use it as acceptance proof.
5. Local-mode specs. If a repo uses Pocock's local tracker, `.scratch/` is found by `code-review` but invisible to pstack. Not an issue here (GitHub tracker).
6. Harness naming. pstack skill text says `.cursor/...`; the Claude Code mapping lives only in `P/docs/harness/claude-code.md`. No repo config needed, but any bridge doc should cite Claude Code paths.

## Open points

- pstack's `Feature` playbook says "Plan, review, verify" (`P/skills/poteto-mode/playbooks/feature.md` l.3) without naming a plan artifact. Whether a Pocock spec counts as that plan is a convention to decide, likely in `CLAUDE.md` or an ADR.
