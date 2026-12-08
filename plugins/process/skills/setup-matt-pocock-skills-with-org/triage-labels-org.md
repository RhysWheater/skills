# Triage Labels (Org tags)

The skills speak in terms of five canonical triage roles. In `tracker.org` each role is an **Org tag** on the item's headline. Org tags can't contain `-`, so hyphens become `_`.

| Label in mattpocock/skills | Tag in tracker.org    | Meaning                                  |
| -------------------------- | --------------------- | ---------------------------------------- |
| `needs-triage`             | `:needs_triage:`      | Maintainer needs to evaluate this issue  |
| `needs-info`               | `:needs_info:`        | Waiting on reporter for more information |
| `ready-for-agent`          | `:ready_for_agent:`   | Fully specified, ready for an AFK agent  |
| `ready-for-human`          | `:ready_for_human:`   | Requires human implementation            |
| `wontfix`                  | `:wontfix:`           | Will not be actioned                     |

When a skill mentions a role (e.g. "apply the `ready-for-agent` label"), add the corresponding tag. An item carries at most one triage tag; replace the old one when the role changes. `wontfix` items are also set to `CANCELLED`.

Edit the "Tag in tracker.org" column to change the vocabulary.
