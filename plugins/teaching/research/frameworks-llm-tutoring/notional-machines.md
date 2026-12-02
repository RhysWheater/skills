---
technique: Notional machines (explicit mental model of the computer)
theme: frameworks-llm-tutoring
evidence: moderate
---
## Claim
A notional machine is an idealized abstraction of the computer/language runtime used to explain program execution. Making it an explicit learning objective, and teaching/visualising it, addresses a major source of novice misconceptions.

## Evidence (what supports it, conditions)
- Sorva 2013, ACM TOCE: review of programming misconceptions, mental-model theory and constructivism; concludes notional machines are a major challenge and should be an explicit learning objective (abstract-level only; not opened).
- Fincher et al. ITiCSE-WGR 2020 "Notional Machines in Computing Education: The Education of Attention": definitional characteristics + systematic literature review.
- Students may hold several, possibly contradictory models. Evidence is largely conceptual/qualitative review; intervention effect sizes not established in what I saw.

## How to apply when generating teaching materials (concrete, actionable, for an LLM producing lessons/exercises/quizzes)
- Choose and name the notional machine for the lesson (e.g. variables-as-labelled-boxes vs name-binding to objects; call stack; heap). State it explicitly, keep it consistent.
- Provide memory/state diagrams and trace tables alongside code; ask learners to predict state after each line.
- Write quiz distractors that encode known misconceptions (e.g. assignment copying vs aliasing) so wrong answers diagnose model faults.
- Include code where naive model breaks (aliasing, mutation, scope) and explain what the model says.

## Pitfalls / common misapplications
- Mixing analogies inconsistently (box model then reference model without saying).
- Explaining syntax only, never execution semantics.
- Over-simplified model that fails later without flagging its limits.

## Sources (title, authors, year, URL)
- Notional Machines in Computing Education: The Education of Attention, Fincher et al., 2020: https://luce.si.usi.ch/publications/2020-06-01-notional-machines.html
- Fincher et al. 2020 PDF (Aalto): https://acris.aalto.fi/ws/portalfiles/portal/76828957/SCI_Hellas_Notional_Machines_in_Computing_Education_The_Education_of_Attention.pdf
- Sorva, Notional machines and introductory programming education, ACM TOCE 2013: https://api.crossref.org/works/10.1145%2F2483710.2483713 (metadata link; abstract-level only)
