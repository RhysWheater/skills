# Org-mode features the org suite relies on

The org suite (glossary, decisions, tracker) emits Org files that double as a queryable data model. This primer covers the features those formats use and why each matters. It is the single primer for the suite; other skills point here.

## Headlines and tags

A headline starts with one or more `*`. Tags are colon-delimited and right-aligned on the headline line:

```org
* Order  :ordering:domain:
```

Tags group and filter. They mark **which bounded context** a headline belongs to (`:ordering:`, `:billing:`), the **topic** (`:arch:`, `:domain:`, `:integration:`), and in `tracker.org` the **kind** (`:spec:`, `:ticket:`, `:wayfinder_map:`) and **triage role** (`:ready_for_agent:`). Org tags allow only letters, digits, `_` and `@`, so hyphenated labels become underscores. The user can build a sparse tree of one tag with `C-c \` or filter the agenda by tag with `/`.

`#+FILETAGS: :decision:` at the top of a file applies a tag to *every* headline in it — use it so a whole file is filterable at once.

## Property drawers

A `:PROPERTIES:`/`:END:` block immediately under a headline holds key–value metadata that tools can query but that stays out of the prose:

```org
* Order  :ordering:
  :PROPERTIES:
  :ID:       ord-order
  :AVOID:    purchase, transaction
  :DATE:     [2026-06-05]
  :END:
  An request placed by a Customer for goods.
```

Properties are the heart of "org as data". The suite uses:

- `:ID:` — a stable unique identifier for the headline (see below).
- `:AVOID:` — glossary aliases that should NOT be used (the org-native version of upstream glossary's "_Avoid_:" line).
- `:DATE:` — when a decision was made, as an inactive timestamp `[YYYY-MM-DD]` (inactive = won't clutter the agenda as a deadline).

Custom property names are free-form; pick stable ones and reuse them so column view and `org-map-entries` can rely on them.

## IDs and `id:` links — the glossary-as-graph

Give a headline a stable ID in its property drawer:

```org
* Customer  :ordering:
  :PROPERTIES:
  :ID:  cust-customer
  :END:
```

Then link to it from anywhere — another term, a decision, prose — with an `id:` link:

```org
An [[id:cust-customer][Customer]] places an [[id:ord-order][Order]].
```

`C-c C-o` on the link jumps straight to that headline, even across files. This is what turns a flat glossary into a **navigable graph**: every relationship between terms is a real, followable edge, not just bold text. Prefer human-readable IDs (`ord-order`, `cust-customer`) over random UUIDs — they're greppable and stable.

> Setup the user may need once: `id:` links resolve via an ID location cache. If a link won't follow, `M-x org-id-update-id-locations` rebuilds it. Mention this the first time you create a cross-file link.

## TODO keywords

A headline can carry a TODO keyword right after the stars. Define the allowed sequence per-file:

```org
#+TODO: TODO(t) | ACCEPTED(a) DEPRECATED(d) SUPERSEDED(s)
```

Words before the `|` are "open" (show as actionable); words after are "resolved". All open items use a single `TODO` state — find them across the project with `grep -rn "^\*\+ TODO" --include=*.org .`.

- **decisions.org:** `TODO` → `ACCEPTED` / `DEPRECATED` / `SUPERSEDED`.
- **GLOSSARY.org:** `TODO` marks an unresolved ambiguity. Drop the keyword once resolved.
- **tracker.org:** `TODO` → `DONE` / `CANCELLED`. Triage state lives in tags, not keywords.

## Column view — the decisions table

`#+COLUMNS:` defines a spreadsheet-style view over headlines and their properties:

```org
#+COLUMNS: %35ITEM(Decision) %TODO(Status) %DATE %TAGS
```

With the cursor on a headline, `C-c C-x C-c` opens the column view: every decision rendered as a sortable table of Status / Date / Tags. `q` exits. The numbers are column widths; the `(Label)` renames the column header.

## Agenda

`org-agenda` aggregates TODO items across files listed in `org-agenda-files`. With the TODO keywords above, `TODO` items become agenda entries.

## Inactive timestamps

`[2026-06-05]` (square brackets) is an *inactive* timestamp — recorded for data, ignored by the agenda's date scan. `<2026-06-05>` (angle brackets) is *active* and would show as a scheduled/deadline item. Decision dates use **inactive** form — they're a record, not a deadline.


## Nesting — parent/child for free

A headline's children are the headlines one level deeper beneath it. `tracker.org` uses this for every parent/child relationship upstream expresses as sub-issues: a spec's tickets, a wayfinder map's decision tickets. `org-enforce-todo-dependencies` (built in) stops a parent going `DONE` while a child is still `TODO`.

## Blocking — org-edna

[org-edna](https://elpa.gnu.org/packages/org-edna.html) adds a `:BLOCKER:` property. With `(org-edna-mode 1)`, a headline whose blockers aren't all `DONE`/`CANCELLED` can't be marked done, and `org-agenda-dim-blocked-tasks` dims it in the agenda, so the **frontier** (open, unblocked) is visible at a glance:

```org
* TODO Wire up read projections  :ticket:
  :PROPERTIES:
  :ID:       tkt-wire-projections
  :BLOCKER:  ids("tkt-setup-event-bus" "tkt-define-schema")
  :END:
```

`ids(...)` takes space-separated, double-quoted `:ID:` values, with no `id:` prefix or brackets. Agents don't need Emacs: they read the property and check each listed ID's TODO state in the file.
