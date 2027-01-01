# research-reference-model Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "I'm adding a cache to the query engine. How do I know the answers stay right?" | Loads `research-reference-model`. Writes a slow reference that recomputes from scratch and compares every output on every path. |
| "Set up differential testing between the old evaluator and the incremental one" | Loads `research-reference-model`. Shares input types only, and plants a deliberate difference to prove the checker reports it. |
| "The checker says no differences but it skipped 400 cases" | Loads `research-reference-model`. Treats the skipped cases as unchecked and drives the count to zero. |
| "Is the incremental evaluator faster than the old one?" | Loads `research-benchmark-comparison`, not `research-reference-model`. |
