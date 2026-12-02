# Instruction: how to present new material

Workflow step 5. Evidence files are under `../../../research/`.

## Guidance level

- New topic, novice learner: explicit explanation + worked examples + guided practice with feedback. Unguided discovery underperforms explicit instruction (Alfieri 2011, d ≈ -0.38); discovery with scaffolds and feedback does better than explicit instruction (d ≈ +0.30). Effects are modest; the rule is "guide, and make the learner active", not "lecture".
- "Guidance" includes questions, prompts, hints and feedback. A guided lesson is still mostly learner activity.
- Open exploration only for learners with foundations, and always end it with explicit consolidation of the canonical idea.
- Evidence: `cognitive-load-instruction/guidance-vs-discovery.md` (strong), `motivation-engagement/guided-vs-discovery-instruction.md`.

## Worked examples and fading

The best-evidenced presentation method for novices learning procedures (Barbieri 2023, g = 0.48, mathematics).

- Show every step with the reason for it (label the principle or subgoal). Never skip a step as obvious.
- Alternate: worked example → isomorphic problem → worked example → variant problem (example-problem pairs), rather than a block of examples then a block of problems.
- Fade: full example → last step blank → last two blank → … → full problem. Blank only steps whose reasoning has already been shown. Keep earlier steps visible.
- Vary surface features across examples while holding structure; state the shared principle. Worked examples alone give little far transfer.
- Worked examples of errors ("find the bug", "what went wrong") help, but only after correct examples, and clearly labelled as errors.
- Stacking self-explanation prompts on every worked example is not reliably additive; use them at key steps.
- Expertise reversal: once a learner solves bare problems correctly, stop giving full examples. Offer support as optional (expandable hints) for mixed audiences.
- Evidence: `cognitive-load-instruction/worked-example-effect.md`, `cognitive-load-instruction/completion-problems-and-fading.md`, `cognitive-load-instruction/expertise-reversal-effect.md`, `cognitive-load-instruction/worked-examples-origins-sweller-cooper.md`.

## Narrated expert reasoning (cognitive apprenticeship)

For judgment and complex problem solving, a polished solution hides what the learner needs. Narrate what the expert notices, why this step, what they check, a dead end and how they recover. Show a coping model (an error, then the fix), not only flawless performance. Then ask the learner to articulate their own choices and compare with the expert's. Evidence: `frameworks-llm-tutoring/cognitive-apprenticeship.md`, `motivation-engagement/self-efficacy.md`.

## Concrete to abstract

- Start with one simple concrete example that maps cleanly onto the structure, then fade: concrete scenario → simplified diagram/table/trace → formal notation. State the mapping at each stage ("the 3 apples become the block of 3 become the symbol 3").
- Strip irrelevant perceptual detail from concrete examples; avoid examples whose everyday meaning conflicts with the rule.
- Use at least two concrete contexts before the abstract form, so learning is not tied to one context.
- Do not stop at the concrete stage. Kaminski 2008 (abstract-only beats concrete) is contested and failed to replicate with better concrete examples; do not use it to justify abstract-first.
- Evidence: `cognitive-load-instruction/concreteness-fading.md`, `cognitive-load-instruction/concrete-vs-generic-examples-kaminski.md`.

## Contrasting cases, non-examples, analogies

- Show 2-3 cases side by side; prompt "what do these share? what differs?" before stating the principle. Then state it and map back to the cases. Stating the principle first reduces the benefit.
- Minimal pairs: vary one critical feature to teach discrimination (near-miss code, similar-looking concepts). Pair examples with non-examples that differ minimally.
- Analogies: name source and target, list the correspondences, and say where the analogy breaks. An unflagged mismatch seeds a misconception.
- Low prior knowledge makes comparison hard; scaffold the comparison with specific prompts.
- Evidence: `cognitive-load-instruction/analogies-and-contrasting-cases.md`, `frameworks-llm-tutoring/direct-instruction-engelmann.md`.

## Misconceptions

- Name only misconceptions documented for the topic (literature, concept inventories, typical learner errors). If you must guess, say "a likely mistake is".
- Refutation pattern: state the misconception → say it is wrong and why → explain the correct model → give a case where the two predict differently → test that exact misconception with a retrieval question later.
- Never repeat a misconception without refuting it in the same place. One refutation rarely fixes a deeply held belief; re-test it in later review.
- Evidence for refutation texts is contested in size but the pattern is low-risk. Evidence: `cognitive-load-instruction/refutation-texts-misconceptions.md`, `assessment-feedback/hypercorrection-effect.md`.

## Mental models of systems (notional machines)

For anything with hidden state (programs, circuits, economies, the body): name the model you are using (e.g. variables as labelled boxes vs names bound to objects), keep it consistent, and say where it stops working. Pair code or process with state diagrams or trace tables; have the learner predict state after each step before revealing it. Include cases where the naive model breaks. Evidence: `frameworks-llm-tutoring/notional-machines.md`, `frameworks-llm-tutoring/primm-sentance.md`.

## Layout and media (multimedia principles)

- **Contiguity**: put labels on the diagram, explanation next to the figure, comments next to the code line. Restate a formula where it is used rather than "see above". Strong evidence (split-attention).
- **Coherence**: every sentence and image serves an objective. Cut tangents, trivia, decorative images, emoji. A hook is fine if it is a case that is the concept.
- **Signaling**: informative headings, a one-line roadmap, numbered steps, bold 1-3 key terms per section, consistent formatting for the same thing. Not colour alone.
- **Segmenting**: short sections with a learner action between them; bridge sentences so the whole stays connected.
- **Dual coding**: add a diagram, table or timeline when the content is spatial, structural or a process, and only if it carries information. In text-only output use tables, ASCII or Mermaid. Choose the representation by content, never by learner "style".
- **Redundancy**: do not show the same words in two forms at once (full script on the slide plus narration; prose plus identical bullets). Deliberate later repetition for review is different and good. Keep captions/transcripts available for accessibility.
- Evidence: `cognitive-load-instruction/split-attention-contiguity.md` (strong), `coherence-principle.md`, `signaling-principle.md`, `segmenting-principle.md`, `modality-and-dual-coding.md`, `redundancy-principle.md` (weak), `motivation-engagement/emotional-design-and-seductive-details.md`.

## Prose

- Define a term before using it; give each concept one name and keep it.
- Short sentences, one idea each. Example before abstraction.
- Explanations come after the learner has attempted something when the goal is retrieval or generation (see practice). They come first when the learner has nothing to retrieve.
