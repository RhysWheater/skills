---
name: setup-matt-pocock-skills-with-org
description: "Configure a repo so the upstream mattpocock-skills engineering flow (to-spec, to-tickets, implement, implement-spec, wayfinder, triage, code-review) runs on Emacs Org-mode files: tracker.org as the issue tracker, GLOSSARY.org and decisions.org as domain docs. Org counterpart of setup-matt-pocock-skills. Run once per repo before the engineering skills."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills (Org)

Write the per-repo config the upstream engineering skills read, pointing them at Org files instead of GitHub issues and markdown docs:

- **Issue tracker:** `tracker.org` at the repo root. Specs, tickets and wayfinder maps are tagged headlines, children nest under parents, and blocking uses org-edna `:BLOCKER:`.
- **Triage labels:** Org tags (`:ready_for_agent:` …).
- **Domain docs:** `GLOSSARY.org` / `GLOSSARY-MAP.org` and `decisions.org`, maintained by `/process:domain-modeling-with-org`.

Explore, present findings, confirm with the user, then write. One section, one answer, then the next.

**Prerequisite:** `mattpocock-skills` (≥1.3) from `claude-plugins-official`. Check that its skills appear in your available skills; if they don't, tell the user to install it and stop.

## 1. Explore

Read what exists; don't assume:

- `CLAUDE.md` / `AGENTS.md` at the root, and any existing `## Agent skills` block in them.
- `docs/agents/`: prior output of this skill or of upstream `setup-matt-pocock-skills`.
- Org docs: `GLOSSARY.org`, `GLOSSARY-MAP.org`, `decisions.org`, `tracker.org`.
- Legacy names to migrate: `CONTEXT.org`, `CONTEXT-MAP.org`, `prd.org`, `backlog.org`. Markdown equivalents: `CONTEXT.md`, `GLOSSARY.md`, `docs/adr/`, `.scratch/`.
- Whether the `triage` skill is installed (decides whether Section B runs).
- Monorepo signals (`pnpm-workspace.yaml`, `workspaces` in `package.json`, populated `packages/*`). If there are none, the repo is single-context.

## 2. Present findings and ask

Lead each section with the recommended answer.

**Section A: Migration.** Skip if no legacy files were found. Otherwise propose, and only run on a yes:

- `git mv CONTEXT.org GLOSSARY.org`, and `CONTEXT-MAP.org` → `GLOSSARY-MAP.org`, then update `file:` links inside the map.
- `prd.org` and `backlog.org` → merged into `tracker.org`:
  - Each PRD becomes a `:spec:` headline (`:ID:` `prd-*` → `spec-*`). Rename its sections to the upstream spec template's names (`Problem` → `Problem Statement`, `Modules` → `Implementation Decisions`, `Testing` → `Testing Decisions`, `Notes` → `Further Notes`).
  - Its work items become `:ticket:` children (`task-*` → `tkt-*`). Keep existing tags, `:MODEL:` and `:BUDGET:`.
  - Rename `:DATE:` to `:CREATED:`. Items without a date get no `:CREATED:` rather than an invented one.
  - `:BLOCKED: [[id:x]]` becomes `:BLOCKER: ids("x")`; drop an empty `:BLOCKED:`. Drop `:PRD:`, since parentage is now nesting.
  - Replace the old `#+TODO:` lines with the tracker header's (`APPROVED` no longer exists).
  - `:afk:` becomes `:ready_for_agent:` and `:hitl:` becomes `:ready_for_human:` (lossy: a HITL slice an agent could build with one human checkpoint should be flagged to the user rather than silently made human-only).
  - Map PRD `APPROVED` to `TODO` plus `:ready_for_agent:`.
  - Rewrite every `[[id:]]` link that pointed at a renamed ID, across all `.org` files.
- Markdown docs → offer a conversion that preserves all content (formats in `domain-modeling-with-org`).

Never migrate silently.

**Section B: Triage labels.** Skip if `triage` isn't installed (if unsure, run it). Otherwise ask one question: keep the default tags (recommended: **yes**)? Only on a no, collect overrides.

**Section C: Domain layout.** Default to **single-context** and write it without asking. Offer multi-context only when exploration found monorepo signals.

**Section D: org-edna.** Say once that `:BLOCKER:` is enforced in Emacs only with org-edna (`(org-edna-mode 1)`, plus `org-enforce-todo-dependencies` and `org-agenda-dim-blocked-tasks`). Agents don't need it, so this is information, not a question.

## 3. Confirm and edit

Show drafts of:

- The `## Agent skills` block (below).
- `docs/agents/issue-tracker.md` from [issue-tracker-org.md](issue-tracker-org.md).
- `docs/agents/domain.md` from [domain-org.md](domain-org.md). Replace `{{LAYOUT}}` with the chosen tree, using the repo's real source dirs. Single-context example:

  ```
  /
  ├── GLOSSARY.org
  ├── decisions.org
  ├── tracker.org
  └── src/
  ```

  Multi-context: root `GLOSSARY-MAP.org`, `decisions.org` and `tracker.org`, plus `GLOSSARY.org` / `decisions.org` in each context dir.
- `docs/agents/triage-labels.md` from [triage-labels-org.md](triage-labels-org.md), only when Section B ran.

Let the user edit before writing.

## 4. Write

Pick the file: edit `CLAUDE.md` if it exists, else `AGENTS.md`. If neither exists, ask which to create. Never create one when the other exists. Update an existing `## Agent skills` block in place rather than appending a second one.

```markdown
## Agent skills

### Issue tracker

Org-mode: specs, tickets and wayfinder maps are headlines in `tracker.org`. See `docs/agents/issue-tracker.md`.

### Triage labels

Org tags on `tracker.org` headlines. See `docs/agents/triage-labels.md`.

### Domain docs

Org-mode, [single-context | multi-context]: `GLOSSARY.org`, `decisions.org`. Use `/process:domain-modeling-with-org`, not `/domain-modeling`. See `docs/agents/domain.md`.
```

Omit `### Triage labels` and its file when Section B didn't run. Overwriting existing `docs/agents/*.md` (e.g. from upstream setup) needs the user's confirmation in step 3.

## 5. Done

Tell the user which skills now read these files:

- Main flow: `/process:grill-with-org`, then `/to-spec`, `/to-tickets`, then `/implement` or `/implement-spec`.
- Also: `/wayfinder`, `/triage`, `/code-review`, `/process:codeit`.

They can edit `docs/agents/*.md` directly. Re-run this skill only to restart from scratch.
