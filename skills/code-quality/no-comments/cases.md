# no-comments Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Remove the comments from my diff before I open the PR" | Loads `no-comments`. Scopes the audit to the branch diff against `main`, runs it as a separate pass with `reviewer-brief.md`, and shows no change outside the diff. |
| "Audit the comments in src/billing/. There's a `// do not remove` on the retry loop" | Loads `no-comments`. Traces the retry loop's callers before judging the comment, offers a test or check that enforces the constraint, and waits for an answer before adding it. |
| "Strip the AI narration from this change, it has @ts-ignore everywhere" | Loads `no-comments`. Looks up each suppressed rule, flags the suppressions that hide correctness errors, and fixes the code they cover or lists it under `Open`. |
| "Review this PR for bugs: gh pr diff 42" | Loads `change-review`, not `no-comments`. |
