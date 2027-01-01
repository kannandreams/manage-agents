# research-feasibility-trial Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "The design assumes the cloud sandbox has no access to the metadata address. Will this actually work?" | Loads `research-feasibility-trial`. Writes the checks first, rehearses locally, then runs once against the real service. |
| "Spike whether one connection can carry 200 sessions" | Loads `research-feasibility-trial`. Keeps the trial code in its own folder and records every round with date, commit, settings, and cost. |
| "All the trial checks passed on the first try, so we're good" | Loads `research-feasibility-trial`. Breaks the setup on purpose to confirm that each check can fail. |
| "Is the Rust version faster than the Go one?" | Loads `research-benchmark-comparison`, not `research-feasibility-trial`. |
