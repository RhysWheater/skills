#!/usr/bin/env bash
# Inject a reminder to load teaching:pedagogy whenever a `teach` skill starts.
# PostToolUse(Skill): fires when teach loads via the Skill tool.
# UserPromptSubmit: fires when the user types /teach (or /<plugin>:teach).
# Silent (no tokens) for everything else.

input=$(cat)
event=$(jq -r '.hook_event_name // empty' <<<"$input")

case "$event" in
  PostToolUse)
    jq -e '.tool_input.skill // "" | test("(^|:)teach$")' <<<"$input" >/dev/null || exit 0 ;;
  UserPromptSubmit)
    jq -e '.prompt // "" | test("^\\s*/([A-Za-z0-9_-]+:)?teach(\\s|$)")' <<<"$input" >/dev/null || exit 0 ;;
  *) exit 0 ;;
esac

jq -n --arg e "$event" '{hookSpecificOutput: {hookEventName: $e,
  additionalContext: "teach skill active. Invoke the teaching:pedagogy skill now (if not already loaded) and apply it to all lesson content; teach owns workspace/format, pedagogy owns what goes inside."}}'
