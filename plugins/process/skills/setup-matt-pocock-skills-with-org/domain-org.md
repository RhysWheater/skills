# Domain Docs (Org)

How the engineering skills should consume this repo's domain documentation. It lives in Org-mode files, not markdown. Wherever a skill says `GLOSSARY.md`, `GLOSSARY-MAP.md` or ADRs / `docs/adr/`, read the Org equivalents below.

| Skill says                | This repo uses                                           |
| ------------------------- | -------------------------------------------------------- |
| `GLOSSARY.md`             | `GLOSSARY.org` (one headline per term)                   |
| `GLOSSARY-MAP.md`         | `GLOSSARY-MAP.org`                                       |
| ADR / `docs/adr/NNNN-*.md` | a headline in `decisions.org`, identified by `:ID:` `dec-<slug>` |
| `/domain-modeling`        | `/process:domain-modeling-with-org`                      |

## Before exploring, read these

- **`GLOSSARY.org`** at the repo root, or
- **`GLOSSARY-MAP.org`** at the root if it exists: it links one `GLOSSARY.org` per context. Read each one relevant to the topic.
- **`decisions.org`**: read the `ACCEPTED` decisions touching the area you're working in. In multi-context repos, also check `src/<context>/decisions.org`.

If these don't exist, **proceed silently**. `/process:domain-modeling-with-org` (reached via `/process:grill-with-org`) creates them lazily.

## File structure

{{LAYOUT}}

## Use the glossary's vocabulary

When your output names a domain concept (ticket title, refactor proposal, hypothesis, test name), use the headline term from `GLOSSARY.org`. Don't use anything listed in a term's `:AVOID:` property. In Org output, link it: `[[id:<term-id>][Term]]`.

A needed concept missing from the glossary means either you're inventing language (reconsider) or there's a real gap (note it for `/process:domain-modeling-with-org`).

## Flag decision conflicts

If your output contradicts an `ACCEPTED` decision, surface it explicitly rather than silently overriding:

> _Contradicts [[id:dec-event-sourced-write-model][Event-source the write model]], but worth reopening because…_
