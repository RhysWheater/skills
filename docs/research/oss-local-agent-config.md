# Local-only agent config in OSS repos

Research for #12. Question: which mechanisms let you give Claude Code (and AGENTS.md readers such as Codex) per-repo instructions and skill config without changing tracked files? Where could Pocock skills' `docs/agents/` config live locally?

Sources fetched 2026-12-10:

- [CC-mem] https://code.claude.com/docs/en/memory
- [CC-set] https://code.claude.com/docs/en/settings
- [CC-skills] https://code.claude.com/docs/en/skills
- [Codex] https://learn.chatgpt.com/docs/agent-configuration/agents-md (redirect target of developers.openai.com/codex/guides/agents-md)
- [git] https://git-scm.com/docs/gitignore
- [Pocock] mattpocock-skills 1.3.2, `docs/engineering/setup-matt-pocock-skills.md` and `skills/engineering/setup-matt-pocock-skills/SKILL.md` (local plugin cache)

## Summary

1. Claude Code has three good local-only routes:
   1. `CLAUDE.local.md` at the repo root, hidden with `.git/info/exclude`.
   2. A home-directory file imported with `@~/...`, or a rule in `~/.claude/rules/`.
   3. `.claude/settings.local.json` for settings. Claude Code adds it to global git excludes on first write.
2. Watch the catch: a `CLAUDE.local.md` stops Claude Code reading the repo's `AGENTS.md`. The fix is a user-level setting.
3. Codex reads `AGENTS.override.md` (per directory) and `~/.codex/AGENTS(.override).md`. Claude Code does **not** read `AGENTS.override.md` or `AGENTS.local.md`.
4. Pocock skills have no user-level config mode. They read `docs/agents/*.md` in the repo. Locally, use either untracked `docs/agents/` files excluded through `.git/info/exclude`, or an `## Agent skills` block in `CLAUDE.local.md` that points at files under `~`.

## Claude Code

### CLAUDE.local.md

1. "For private per-project preferences that shouldn't be checked into version control, create a `CLAUDE.local.md` at the project root. It loads alongside `CLAUDE.md` ... Add `CLAUDE.local.md` to your `.gitignore`." [CC-mem]
2. Load order: it is loaded from the cwd and the directories above it. "Within each directory, `CLAUDE.local.md` is appended after `CLAUDE.md`." [CC-mem]
3. Worktrees: "a gitignored `CLAUDE.local.md` only exists in the worktree where you created it. To share personal instructions across worktrees, import a file from your home directory instead", e.g. `@~/.claude/my-project-instructions.md`. [CC-mem]
4. External imports in project-level files trigger a one-time approval dialog per project. User-scope files (`~/.claude/CLAUDE.md`, `~/.claude/rules/`) load their imports without the dialog, except in Cowork. [CC-mem]
5. AGENTS.md interaction: a `CLAUDE.local.md` counts as a CLAUDE.md. In an AGENTS.md-only repo, adding one "stops Claude from reading `AGENTS.md` for you". Fix: set `instructionFiles` to `claude-md-and-agents-md`. Do this in `/config`, or in `~/.claude/settings.json` under `pluginConfigs."cc-plugin-agents-md@builtin".options`. Project and local settings files ignore this key. [CC-mem]

### .git/info/exclude (git, not Claude)

1. "Patterns which are specific to a particular repository but which do not need to be shared ... (e.g., auxiliary files ... specific to one user's workflow) should go into the `$GIT_COMMON_DIR/info/exclude` file." [git]
2. The file sits in `$GIT_COMMON_DIR`, so it covers every worktree of the clone. The page implies this but does not state it outright. [git]
3. Use it instead of editing `.gitignore` (a tracked file) to hide `CLAUDE.local.md`, `docs/agents/`, etc.

### User-level rules (~/.claude/rules/)

1. "Personal rules in `~/.claude/rules/` apply to every project on your machine." They load before project rules. Neither set overrides the other. [CC-mem]
2. `paths:` frontmatter works for user rules too. Patterns are relative to "the session's primary working directory" (not a specific repo). [CC-mem]
3. So user rules cannot target one repo by path. A `paths` glob like `src/**` matches in every repo with that layout. For per-repo text, a home-dir file imported from `CLAUDE.local.md` is the cleaner route. This is an inference from the docs above.
4. Symlinked `.claude/rules/` files that point outside the project need the external-import approval. Only rules without `paths` load from them. [CC-mem]

### .claude/settings.local.json

1. Scope "Project local: you, in this one project only." It overrides `.claude/settings.json`. [CC-set]
2. "The first time Claude Code writes the file in a git repository that doesn't already ignore it, it adds `**/.claude/settings.local.json` to your global git excludes file." A hand-made file must be ignored manually. [CC-set]
3. In a git repo it lives at the repo root. In a worktree, Claude Code uses the main checkout's file. [CC-set]
4. Good place for `claudeMdExcludes`, e.g. to drop a repo's CLAUDE.md or rules. "Add it to `.claude/settings.local.json` so the exclusion stays local." [CC-mem]
5. Settings only. It cannot hold instructions.

### Other

1. `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1 claude --add-dir <dir>` loads that dir's `CLAUDE.md`, `CLAUDE.local.md`, and non-`paths` rules. [CC-mem] `--add-dir` also loads that dir's `.claude/skills/`. [CC-skills]
2. Skills: personal `~/.claude/skills/` (every project), project `.claude/skills/` (commit or gitignore), plugin. No per-repo local-only skill location is documented. [CC-skills] Untracked `.claude/skills/` plus `.git/info/exclude` works by inference.
3. Not read by Claude Code: "`AGENTS.local.md`, `AGENTS.override.md`, or anything under a `.agents/` directory." [CC-mem]

## Codex (AGENTS.md)

1. Global level: `~/.codex` (or `$CODEX_HOME`). It checks `AGENTS.override.md` then `AGENTS.md` and uses "only the first non-empty file at this level". [Codex]
2. Project level: Codex walks from the project root (usually the git root) down to cwd. In each dir it takes `AGENTS.override.md`, else `AGENTS.md`, else `project_doc_fallback_filenames`. It includes "at most one file per directory". Files are concatenated from the root down. [Codex]
3. Override **replaces** the same directory's `AGENTS.md` but stacks with other directories. [Codex]
4. Cap: `project_doc_max_bytes`, default 32 KiB. [Codex]
5. Local-only use: an untracked root `AGENTS.override.md` replaces the tracked root `AGENTS.md`. To keep the shared content, copy it in or restate it. The docs do not say whether ignored files are skipped. Test before relying on it. `~/.codex/AGENTS.md` is global, not per-repo. [Codex]

## Pocock skills docs/agents config

1. Setup writes `docs/agents/issue-tracker.md`, `domain.md`, `triage-labels.md` and adds an `## Agent skills` block to `CLAUDE.md` (else `AGENTS.md`). [Pocock]
2. "Can I keep the config in `~/.claude` instead of committing it to every repo? Not today ... Every repo carries its own `docs/agents/`." [Pocock]
3. Local options (inference: the skills follow prose pointers, so any loaded file can carry the block):
   1. **Untracked in place:** keep `docs/agents/` in the clone and add `docs/agents/` to `.git/info/exclude`. Put the `## Agent skills` block in `CLAUDE.local.md` (also excluded). Skills find the paths they expect. This is the lowest-friction option. It is per clone: worktrees need the files copied, and `info/exclude` is shared.
   2. **Home dir:** store the files in `~/.claude/repo-config/<repo>/agents/*.md`. Write `CLAUDE.local.md` with `@~/.claude/repo-config/<repo>/CLAUDE.md`, whose `## Agent skills` block points at those absolute paths. This survives worktrees (one approval dialog). Skills that hard-code `docs/agents/` may still look there first.
   3. For AGENTS.md-only repos, set `instructionFiles: claude-md-and-agents-md` in user settings (see above) so `CLAUDE.local.md` does not hide the repo's `AGENTS.md`.
   4. Codex: no `CLAUDE.local.md` equivalent that merges. An untracked `AGENTS.override.md` must restate the repo's AGENTS.md plus the block.

## Open / unverified

1. Whether Codex skips git-ignored `AGENTS.override.md`. The docs are silent.
2. Whether Pocock skills always read the `## Agent skills` pointers or sometimes hard-code `docs/agents/`. Check each SKILL.md.
