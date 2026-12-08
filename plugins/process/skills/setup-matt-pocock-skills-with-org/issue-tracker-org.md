# Issue tracker: Org-mode (`tracker.org`)

Specs, tickets and wayfinder maps for this repo live as headlines in one Org file, `tracker.org`, at the repo root. Org is used as a data model: headlines carry `:ID:`s, property drawers, tags and TODO state. Nesting expresses parent/child; org-edna `:BLOCKER:` expresses blocking.

Org features used here are explained in the `domain-modeling-with-org` skill's `ORG-PRIMER.md`.

## File header

Create `tracker.org` lazily with this header when first publishing:

```org
# Specs, tickets and wayfinder maps, one per headline. Children nest under their parent.
#+TITLE: Tracker
#+CATEGORY: tracker
#+TODO: TODO(t) | DONE(d) CANCELLED(c)
#+COLUMNS: %45ITEM(Item) %TODO(Status) %TAGS %BLOCKER(Blocked by) %MODEL %BUDGET
#+STARTUP: overview
```

## Conventions

- **Identity:** every item has a stable, human-readable `:ID:`: `spec-<slug>`, `tkt-<slug>`, `map-<slug>`, `wf-<slug>`. Refer to items by headline title in anything the human reads; the ID rides inside an `[[id:<id>][Title]]` link.
- **Kind tag:** `:spec:`, `:ticket:`, `:wayfinder_map:`, or `:wayfinder_<type>:` (`research`/`prototype`/`grilling`/`task`) on wayfinder tickets.
- **Triage role tags:** per `triage-labels.md` (e.g. `:ready_for_agent:`). Org tags can't contain `-`; hyphens become `_`.
- **Context tags:** optional; required in multi-context repos (`:ordering:`). Allowed on any item, including wayfinder maps and tickets.
- **Lifecycle:** `TODO` → `DONE` / `CANCELLED`. Triage state is tags, never TODO keywords.
- **Dates:** `:CREATED: [YYYY-MM-DD]` inactive timestamp. Closing sets `CLOSED: [YYYY-MM-DD]` on the line after the headline.
- **Glossary terms:** link as `[[id:<term-id>][Term]]` when the term exists in `GLOSSARY.org`. Decisions link as `[[id:dec-<slug>]]`.
- **Claim:** set `:ASSIGNEE:` to the driving dev (`git config user.name`) before any work, on any ticket. No `:ASSIGNEE:` = unclaimed.
- **Comments / conversation history:** a `** Comments` child headline; append entries as `- [YYYY-MM-DD] <text>`.
- **Markdown bodies from skill templates:** render into Org, don't paste markdown. `## Heading` → a child headline one level deeper; `- [ ]` checklists stay as-is (valid Org); `**bold**` → `*bold*`; `` `code` `` → `~code~`.

## A spec

A top-level headline. Template sections become child headlines.

```org
* TODO Order pipeline  :spec:ready_for_agent:
  :PROPERTIES:
  :ID:       spec-order-pipeline
  :CREATED:  [2026-12-08]
  :END:
** Problem Statement
** Solution
** User Stories
   1. As a [[id:cust-customer][Customer]], I want to place an [[id:ord-order][Order]], so that I can buy goods.
** Implementation Decisions
   - [[id:dec-event-sourced-write-model][Event-source the write model]]
** Testing Decisions
** Out of Scope
** Further Notes
```

## A ticket

A child of its spec (or top-level if there is no parent), tagged `:ticket:`. Spec sections and tickets are sibling headlines; the `:ticket:` tag and `TODO` keyword tell them apart. Choose all ticket `:ID:`s up front, write tickets in dependency order (blockers first), and fill in `:BLOCKER:` as you go.

```org
** TODO Wire up read projections  :ticket:ready_for_agent:
   :PROPERTIES:
   :ID:       tkt-wire-projections
   :BLOCKER:  ids("tkt-setup-event-bus")
   :CREATED:  [2026-12-08]
   :MODEL:    sonnet
   :BUDGET:   55k
   :END:
   *What to build:* the end-to-end behaviour this ticket makes work, from the user's perspective.
   - [ ] Acceptance criterion 1
   - [ ] Acceptance criterion 2
```

- `:BLOCKER:` omitted (or empty) = "None (can start immediately)". Multiple blockers: `ids("tkt-a" "tkt-b")`.
- `:MODEL:` / `:BUDGET:` are optional, for AFK tickets: the cheapest model tier that can do it reliably, and a hard token ceiling as a Fibonacci bucket (`8k 13k 21k 34k 55k 89k 144k 233k`). A ticket needing more than `233k` should be split.

## When a skill says "publish to the issue tracker"

Append the item to `tracker.org` (creating it with the header if needed): a spec as a top-level headline, its tickets as its children. Apply the tags the skill asks for. Adding tickets under a spec is not "modifying the parent issue"; changing the spec's body, tags or state is.

## When a skill says "fetch the relevant ticket"

Find the headline by `:ID:`, title, or the reference the user gives, and read its subtree (body, children, `** Comments`). State its title before starting.

## Blocking and the frontier

- A ticket is **unblocked** when every ID in its `:BLOCKER: ids(...)` is `DONE` or `CANCELLED`.
- The **frontier** is every `TODO` headline tagged `:ticket:` that is unblocked and unclaimed. An AFK agent takes only frontier tickets tagged `:ready_for_agent:`; `:ready_for_human:` ones are for the human. Compute it by reading `tracker.org`; don't shell out to Emacs.
- A parent can't be `DONE` while children are `TODO` (`org-enforce-todo-dependencies`).

## Closing work

Set the headline to `DONE`, add `CLOSED: [YYYY-MM-DD]`, tick satisfied checklist items. Close a spec only when every child is closed. Never edit or close a parent that a skill says not to touch.

## Wayfinding operations

Used by `/wayfinder`.

- **Map:** a top-level headline tagged `:wayfinder_map:`, `:ID:` `map-<slug>`. Its body holds the map's sections as child headlines (`** Destination`, `** Notes`, `** Decisions so far`, `** Not yet specified`, `** Out of scope`).
- **Child ticket:** a child headline of the map, `TODO`, tagged `:wayfinder_<type>:`, `:ID:` `wf-<slug>`, the question in its body. Never carries a triage tag. Sibling of the map's section headlines; the `TODO` keyword plus `:wayfinder_<type>:` tag tell them apart. Choose IDs up front, then add `:BLOCKER:`s (org-edna doesn't need the target to exist yet).
- **Blocking:** `:BLOCKER: ids(...)` as above.
- **Frontier:** the map's `TODO` children tagged `:wayfinder_<type>:` that are unblocked and have no `:ASSIGNEE:`. Pick the first in file order.
- **Claim:** set `:ASSIGNEE:` (`git config user.name`) and write the file **before** any work, so a concurrent session re-reading it skips the ticket.
- **Resolve:** the "resolution comment" is a `*** Resolution` child headline holding the answer (not a `** Comments` entry). Add it, set the ticket `DONE` with `CLOSED: [YYYY-MM-DD]`, then append a context pointer under the map's `** Decisions so far` as a list item: `- <one-line gist>: [[id:wf-<slug>][Title]]`.
- **Out of scope:** set the ticket `CANCELLED` and list it under `** Out of scope`.
