---
name: code-review-plus
description: "Run upstream /code-review (Standards + Spec axes, Claude sub-agents), then add a non-Claude reviewer seat: GLM on Amazon Bedrock via a read-only opencode agent, reviewing both axes independently. Use when the user wants a review with a non-Claude second opinion, a Bedrock review, or when /process:codeit's Review step runs."
---

# Code review plus

Upstream `/code-review` plus one non-Claude seat. The seat gives you a reviewer whose blind spots differ from Claude's. It never replaces the upstream review.

## Config

- Model: `amazon-bedrock/global.zai.glm-5.4`. This line is the source of truth; `~/.claude/rules/pstack-models.md` mirrors it.
  - Global inference profile: requests may be routed outside the EU. The user accepted this on 2026-12-09.
  - To swap models, edit this line. `opencode models | grep amazon-bedrock` lists IDs.
- AWS: profile `dev`, region `eu-west-2`, set in `~/.config/opencode/opencode.json`.
- Agent: `reviewer` in that same file. It can read, grep and glob; every other action is denied, as are reads of secret-like files (`.env*`, `*settings.local.json`, `*credentials*`, `*.pem`, `*.key`). Check it with `opencode debug agents`.
  - Never pass `--auto`. Never give it an `ask` permission: a headless run would hang on the prompt.
- opencode is installed via nvm, so it's only on PATH in a login shell. Call it via `bash -lc`.

## Process

### 1. Upstream review

Run `/mattpocock-skills:code-review` against the user's fixed point, following it in full. Keep these from its run:
- the fixed point and commit list
- the spec source, or a note that none exists
- the standards-source files
- its two reports

### 2. Approval

Ask the user to approve the Bedrock call for this run. There is no standing approval. In the same question, ask them to refresh their creds (`! aws sso login --profile dev`).

Verify with `aws sts get-caller-identity --profile dev`. If they decline, skip to step 5 and note that the seat was skipped.

### 3. Stage inputs

```bash
d=/tmp/review-$(git rev-parse --short HEAD); mkdir -p "$d"
git diff <fixed-point>...HEAD > "$d/diff.patch"
git log <fixed-point>..HEAD --oneline > "$d/commits.txt"
```

Spec:
- A tracker issue: fetch it the way the tracker doc says (e.g. `gh issue view <n> > "$d/spec.md"`).
- A repo file: pass its path.
- No spec: omit the Spec part of the brief.

Write the brief to `$d/brief.md`, filling in the `<…>` placeholders:

```
You are reviewing a diff in the repo at <repo root> (your working directory). You may read, grep and glob anything in the repo to understand context. The diff and commit list are attached. Review two axes separately.

## Standards
Standards sources: <paths from step 1>. Read them.
Also apply this smell baseline. A documented repo standard always overrides it. Smells are always judgement calls, never hard violations:
<the smell baseline, pasted verbatim from upstream code-review step 3>
Report (a) every place the diff violates a documented standard, citing the file and the rule; (b) any baseline smell, naming it and quoting the hunk; (c) code larger than its job: hand-rolled logic where a direct vendor CLI or library call would do, a generic tool for a one-off change, inputs or modes the spec never asked for. Name the smaller alternative. Mark each finding hard or judgement. Skip anything tooling enforces.

## Spec
Spec: <path>. Report (a) requirements missing or partial; (b) behaviour not asked for (scope creep); (c) requirements implemented wrongly. Quote the spec line for each.

Output markdown with exactly two headings, "### Standards" and "### Spec". Cite file:line. Under 600 words. No preamble.
```

### 4. Run the seat

Run in the foreground from the repo root, with a 10-minute timeout:

```bash
bash -lc 'cd <repo root> && opencode run --standalone --archived \
  --agent reviewer -m amazon-bedrock/global.zai.glm-5.4 \
  -f "$d/diff.patch" -f "$d/commits.txt" [-f "$d/spec.md"] \
  "$(cat "$d/brief.md")"' > "$d/glm.md" 2> "$d/glm.err"
```

- `--standalone` makes opencode read the config fresh. The background service caches it.
- `ExpiredToken` in `glm.err`: stop, ask for a cred refresh, rerun.
- Any other failure: report it, show the tail of `glm.err`, and continue without the seat.

### 5. Report

Present, in order:
- `## Standards` and `## Spec`: upstream's reports, unchanged.
- `## GLM (Bedrock)`: the contents of `glm.md`, with its two subsections.

Don't merge or rerank across seats; that's the same rule upstream applies across axes. Close with one line per seat: its finding count, its worst issue, and any finding where GLM and Claude disagree.
