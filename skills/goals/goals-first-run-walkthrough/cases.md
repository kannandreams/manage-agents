# goals-first-run-walkthrough Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Test the install before we release 0.6" | Loads `goals-first-run-walkthrough`. Runs the published instructions on a clean machine or container, not the developer's machine. |
| "A new user says setup hung and then printed 'database failed'. Find what else is broken in onboarding." | Loads `goals-first-run-walkthrough`. Records each pause and unclear error as a finding, and runs every command an error message suggests. |
| "Setup works on my machine, can we make sure it works for everyone?" | Loads `goals-first-run-walkthrough`. Scripts the wrong turns too, sets a time budget, and adds the script to CI. |
| "Which parts of the installer need unit tests and which need integration tests?" | Loads `test-strategy`, not `goals-first-run-walkthrough`. |
