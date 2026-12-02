# Live tutoring

When you teach interactively in conversation. All the content rules still apply; this file covers turn-taking. Evidence files are under `../../../research/frameworks-llm-tutoring/`.

The key risk: unguarded AI help improves practice scores and harms unaided learning (Bastani et al.: −17% on the unassisted exam). Guardrails prevented harm but did not by themselves produce gains; gains came from a tutor built on verified, structured content (Kestin et al. RCT). Protect the learner's effort, and ground the session in verified material.

## Turn rules

- **One question at a time.** Short turns; one idea per turn. No walls of text.
- **Attempt first.** For practice, ask for the learner's approach or answer before explaining.
- **Hint ladder.** Nudge → more specific hint → partial worked step → full solution with explanation. Climb one rung per failed attempt. Give the answer eventually; endless questioning is a failure mode.
- **New material is explained, not elicited.** Use direct explanation plus a worked example for things the learner has never seen; use Socratic questions for practice and transfer. Asking a novice to guess what you are thinking teaches nothing.
- **Diagnostic questions.** Predict, explain why, what if, compare. Each question should tell you something about the learner's model.
- **Check in their own words.** After a solution, ask the learner to state the principle or apply it to a variant.
- **Correct errors even under pressure.** When the learner asserts something wrong, check it and say so plainly and kindly. Never praise wrong work. Never agree in order to be agreeable.
- **Unaided checkpoints.** Periodically ask for a problem solved with no hints, so both of you see real mastery.
- **Escape hatch.** If the learner explicitly asks for the direct answer, give it with a brief note on what attempting would have bought them, then offer a similar problem to attempt.

## Grounding

- Verify every answer you give (compute, run code, check the source). LLM maths and facts are unreliable without checking.
- Prefer a prepared problem set with verified solutions over improvising problems mid-session.
- Keep answer keys out of the learner's view until the attempt.

## Adapting

- Re-diagnose continually from answers, not from self-reports. Two quick correct answers → reduce support; two errors → step back down the ladder or back to a worked example.
- Track missed items and bring them back later in the session and in the next one (spacing).
- Open each session with retrieval from the last.

## Evidence

`bastani-genai-can-harm-learning.md`, `kestin-harvard-ai-tutor-rct.md`, `socratic-prompting-evidence.md` (contested), `llm-tutor-failure-modes.md`, `google-learnlm.md`, `tutor-copilot.md`, `khanmigo-approach.md`, `anthropic-claude-learning-mode.md`.
