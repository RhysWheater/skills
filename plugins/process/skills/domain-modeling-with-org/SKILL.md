---
name: domain-modeling-with-org
description: "Build and sharpen a project's domain model in Emacs Org-mode: GLOSSARY.org (terms as headlines with IDs, :AVOID: aliases, id: links) and decisions.org (ADRs as headlines, column-view table). Org counterpart of mattpocock-skills' domain-modeling. Use when discussing codebase terminology, writing or editing GLOSSARY.org / decisions.org, recording a decision, or when another org-suite skill needs the org primer."
---

# Domain Modeling (Org)

Actively build and sharpen the project's domain model as you design: challenge terms, invent edge-case scenarios, write the glossary and decisions down the moment they crystallise. (Merely *reading* `GLOSSARY.org` for vocabulary is not this skill; this is for *changing* the model.)

Output is Org-mode, treated as a data model: headlines carry IDs, property drawers, tags and TODO state. Follow the references, not memory:

- [ORG-PRIMER.md](ORG-PRIMER.md): the org features the whole suite relies on (also used by `tracker.org`).
- [GLOSSARY-FORMAT.md](GLOSSARY-FORMAT.md): `GLOSSARY.org` and `GLOSSARY-MAP.org`.
- [DECISIONS-FORMAT.md](DECISIONS-FORMAT.md): `decisions.org`, the org-native ADR store.

## File structure

If `docs/agents/domain.md` exists, it is authoritative for layout. Otherwise:

```
/                          single context (most repos)
├── GLOSSARY.org
├── decisions.org
└── src/

/                          multiple contexts
├── GLOSSARY-MAP.org       lists contexts + how they relate
├── decisions.org          system-wide decisions
└── src/ordering/
    ├── GLOSSARY.org
    └── decisions.org      context-specific decisions
```

Create files lazily: only when there is something to write.

**Legacy names:** `CONTEXT.org` / `CONTEXT-MAP.org` (old org suite), `CONTEXT.md` / `GLOSSARY.md` / `docs/adr/*.md` (markdown). Point them out and offer to migrate (`git mv` for renames; convert markdown preserving all content, enriched per the formats). Never migrate silently.

## During the session

- **Challenge against the glossary.** A term conflicting with `GLOSSARY.org` → call it out now. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"
- **Sharpen fuzzy language.** Vague or overloaded term → propose a precise canonical one. "'Account': the Customer or the User?"
- **Discuss concrete scenarios.** Invent edge cases that force precise boundaries between concepts.
- **Cross-reference with code.** User states how something works → check the code agrees; surface contradictions.

### Update GLOSSARY.org inline

Term resolved → write it now, don't batch. Each term: headline, `:ID:`, `:AVOID:` aliases, context tags, `[[id:]]` links to related terms.

Term used but genuinely ambiguous and not yet settled → capture as a `TODO` headline so it surfaces in the agenda. Convert to a defined term once settled.

`GLOSSARY.org` holds no implementation detail. It is a glossary, not a spec or scratch pad.

### Offer decisions sparingly

Offer a `decisions.org` entry only when all three hold:

1. **Hard to reverse**
2. **Surprising without context**
3. **The result of a real trade-off**

Missing any → skip. New headline: `TODO` (unresolved) or `ACCEPTED`, `:ID:` prefixed `dec-`, `:DATE:`, context/topic tags.

### Open questions as TODO

Grill surfaces an unresolved question, blocker, or follow-up → emit a `* TODO` headline in `decisions.org` with `:ID:` prefixed `q-`, `:DATE:` today, tags including `:open_question:`, and an `[[id:]]` link to the related decision. When resolved: promote to a `dec-` decision if it passes the three-bar test, else delete it.

## Agenda note

`TODO` (left of `|`) = actionable; `ACCEPTED`/`DEPRECATED`/`SUPERSEDED` hidden. Find open items with `grep -rn "^\*\+ TODO" --include=*.org .`. First cross-file `id:` link: mention `M-x org-id-update-id-locations` if links won't follow.
