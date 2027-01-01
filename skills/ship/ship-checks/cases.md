# ship-checks Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Is this ready to ship?" | Loads `ship-checks`. Picks the checks that apply, with a reason for each, and reports passed, failed, or not run. |
| "What should we check before release 0.7 goes out to the registry?" | Loads `ship-checks`. Routes to `ship-release-publishing` and the first-run walkthrough, and runs them against the built package. |
| "I didn't have time for the install test, just mark the checklist done" | Loads `ship-checks`. Reports the install test as not run and marks it as blocking until the owner waives it. |
| "Cut the 0.7 release" | Loads `release-management`, not `ship-checks`. |
