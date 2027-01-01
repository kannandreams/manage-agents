# research-benchmark-comparison Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Benchmark this: the new matcher against the current one" | Loads `research-benchmark-comparison`. Requires identical output from both before any timing. |
| "The rewrite is 15 times faster, should we rewrite for speed?" | Loads `research-benchmark-comparison`. Adds a hand-optimized control of the existing implementation before accepting the figure. |
| "Write up the performance comparison results" | Loads `research-benchmark-comparison`. Reports medians of at least five rotated samples, links the raw samples, and says what was not measured. |
| "Does the answer quality improve with the new prompt?" | Loads `llm-eval-design`, not `research-benchmark-comparison`. |
