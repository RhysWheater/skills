# Glossary

## Work tracking

**Work Item**: A node in a personal tree of work. Holds personal execution state only. May link to at most one External Ticket.
_Avoid_: task, ticket, issue

**External Ticket**: A Jira issue or GitHub Issue. System of record for team-visible status.
_Avoid_: ticket (unqualified)

**Preemption**: Suspending the active Work Items so an incident Work Item can take focus, with a resume note to return later.
_Avoid_: interrupt, context switch

**Artifact Pointer**: A reference from a Work Item to a file artifact (spec, ADR, ticket graph, review) owned by a skill pack. The store never holds the artifact itself.
