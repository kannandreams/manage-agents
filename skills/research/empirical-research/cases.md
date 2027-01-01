# empirical-research Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Someone suggested we move sessions to serverless sandboxes. Would this work?" | Loads `empirical-research`. Names the riskiest assumption and routes to `research-feasibility-trial` with pass and fail checks written first. |
| "Research this idea: rewrite the matcher in another language for speed" | Loads `empirical-research`. Checks the idea against the project's principles and goals, then routes to `research-benchmark-comparison`. |
| "Is it worth adding a plugin adapter for a third-party catalogue?" | Loads `empirical-research`. Searches for existing work first and reports a go, change, or stop verdict with what was not tested. |
| "Should the agent check its own budget or should the gateway do it?" | Loads `design-principles`, not `empirical-research`. |
