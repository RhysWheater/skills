---
name: codeit
description: "Build from Matt Pocock's planning artifacts (glossary, ADRs/decisions, spec, tickets with blocking edges; markdown or Org) when another skill, such as /poteto-mode, drives the implementation. Load before turning a spec or tickets into code, naming things in a repo with a GLOSSARY.md or GLOSSARY.org, or working a ticket graph."
---

# Codeit

Reference for consuming Matt Pocock's planning artifacts during a build. Matt's skills (`/grill-with-docs`, `/to-spec`, `/to-tickets`) produced the plan. Another skill (e.g. `/poteto-mode`) owns the implementation method. This skill says how to respect the plan; it prescribes no build method.

## Subagents

Put this skill's absolute path in every subagent brief, after any line the driving skill requires first (e.g. poteto's `Read <path>/worker.md before anything else.`). Subagents start with fresh contexts and see nothing else from here.

## Read first

- `docs/agents/*.md`: tracker, labels, domain-doc layout, set by `/setup-matt-pocock-skills` or `/process:setup-matt-pocock-skills-with-org`. They say where tickets, the glossary and decisions live and in what format (markdown or Org). Follow them over anything assumed here.
- The glossary and decision records `domain.md` points at.
- `CODING_STANDARDS.md` (and `CONTRIBUTING.md`) if present: follow them while building, not just at review.
- The spec: build against it.
- The ticket(s): the unit of work.

Missing `docs/agents/`: tell the user to run `/setup-matt-pocock-skills` (markdown/GitHub) or `/process:setup-matt-pocock-skills-with-org` (Org).

## Tickets

- A ticket is self-contained: what to build plus acceptance criteria. Its acceptance criteria are the completion bar; prove each one.
- Locate tickets, their blocking edges, and the frontier exactly as the tracker doc describes.
- Work the **frontier**: tickets whose blockers are all done. Parallelise only across the frontier, one agent per ticket.
- On finish, close the ticket the way the tracker doc says: tick criteria, mark done.

## Glossary

- Use glossary terms exactly, in code, names, commits, and reports. Stretching a term muddies the domain.
- A needed concept missing from the glossary → add it with the domain-modeling skill `domain.md` names.
  - Only the orchestrator (main chat) edits the glossary. Subagents report the missing term and continue.
  - Surface every glossary change in the final report.

## Decisions and spec

A ticket or code that conflicts with a recorded decision (ADR) or the spec means the design needs revisiting and a new decision. Stop that ticket, report the conflict, and wait. Do not deviate or work around it.

The same holds for a fact you find in the environment that contradicts the spec or one of its assumptions: a gate that does not gate, a value the system rejects, live state that differs from what the spec describes. Report it as a question with the evidence; a silent workaround hides a broken assumption from the person who made it.

## Review

Run `/process:code-review-plus` once over the branch. It covers both axes, Standards (the repo's `CODING_STANDARDS.md` etc.) and Spec (ticket and spec), plus a non-Claude Bedrock seat. Where a documented repo standard conflicts with the driving skill's principles, the repo standard wins. The driving skill's verification and proof passes cover correctness; do not double-review that.

## Upstream skills

`/to-spec`, `/to-tickets`, `/implement`, `/implement-spec` are user-typed only. Name them to the user; never call them. The build step here replaces `/implement` and `/implement-spec`.
